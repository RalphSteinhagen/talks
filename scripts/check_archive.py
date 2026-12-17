#!/usr/bin/env python3
# SPDX-License-Identifier: LGPL-3.0-or-later WITH LGPL-3.0-linking-exception
"""Checks the archive against its rules; exits non-zero and names each violation.

- README.md: the title, then the disclaimer verbatim; it links each category README, in the order of CATEGORIES;
- each category README: the licence line verbatim, and one table, | Date | Title | Material | Licence |, newest
  first, one row per contribution; a row's relative links lead into one contribution, whose date is the row's, or it
  links release assets only (<year>/<file>, the row's year) and has no directory; a DOI is its last link,
  [doi](https://doi.org/<doi> "<doi>"), and its licence cell lists SPDX identifiers from SPDX;
- contributions: conferences/, lectures/, talks/, fc2wg/ and misc/ flat, <category>/YYYY[-MM[-DD]]-short-title/; reports/ by year,
  reports/YYYY/YYYYMM[DD]_<meeting ID>_<Title_Words>/; its notes, NOTES.md, are optional
  (multi-contribution events, exceptions) and then have a title and a licence line; every other file in it, a deck's
  README.md and talk.md included, is a delivered original;
- every other directory (the gr4-present decks, hidden tooling folders, the year folders of reports/ and the folders
  inside a contribution excepted) has a README.md with a licence section;
- every relative link in the archive's Markdown resolves (the contributions' originals and the verbatim copies excepted).
"""

import os
import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parent.parent

DISCLAIMER = "> These works are my own and do not necessarily reflect the official position of my past or present employers."

LICENCE = (
    "Licence: [CC-BY-NC-4.0](https://creativecommons.org/licenses/by-nc/4.0/) unless a row says otherwise; "
    "third-party logos and pictures keep their owners' terms."
)
README_LICENCE = LICENCE.replace("unless a row says otherwise", "unless noted")
SPDX = {"CC-BY-NC-4.0", "CC-BY-4.0"}
HEADER = ["Date", "Title", "Material", "Licence"]
RELEASES = "https://github.com/RalphSteinhagen/talks/releases/download/"


def cells_of(row: str) -> list[str]:
    """The cells of a Markdown table row; a | inside a cell is written &#124;."""
    return [cell.strip() for cell in row.strip().strip("|").split("|")]


# few per year: <category>/YYYY[-MM[-DD]]-short-title/; reports, many per year: reports/YYYY/YYYYMM[DD]_<meeting ID>_<Title_Words>/
FLAT = ("conferences", "lectures", "talks", "fc2wg", "misc")

# the home page and the site menu list the categories in this order
CATEGORIES = {
    "conferences": "Conferences",
    "lectures": "Lectures",
    "talks": "Talks",
    "fc2wg": "FC2WG",
    "reports": "Reports",
    "misc": "Misc",
}

CONTRIBUTION_NAME = re.compile(
    r"^(?P<date>\d{4}(?:-\d{2}(?:-\d{2})?)?)-[a-z0-9]+(?:-[a-z0-9]+)*$"
)
# a day not known from the source is left out: 200511_MPWG_Closed_Orbit_and_Protection
REPORT_NAME = re.compile(
    r"^(?P<year>\d{4})(?P<month>\d{2})(?P<day>\d{2})?_[A-Za-z0-9]+(?:-[A-Za-z0-9]+)*_[A-Za-z0-9.]+(?:_[A-Za-z0-9.]+)*$"
)


def contribution_date(entry: Path, in_year: bool) -> str | None:
    """The YYYY[-MM[-DD]] date a contribution's directory name gives, None if misnamed."""
    if not in_year:
        match = CONTRIBUTION_NAME.match(entry.name)
        return match["date"] if match else None
    match = REPORT_NAME.match(entry.name)
    if not match or match["year"] != entry.parent.name:
        return None
    return "-".join(part for part in match.group("year", "month", "day") if part)


DATE = re.compile(r"^\d{4}(?:-\d{2}(?:-\d{2})?)?$")
DOI_LINK = re.compile(
    r'\[doi\]\(https://doi\.org/(?P<url>10\.\d{4,}/[^)\s]+) "(?P<title>[^"]+)"\)'
)
LINK = re.compile(r"!?\[[^\]]*\]\((?P<target>[^)\s]+)(?:\s+\"[^\"]*\")?\)")
# never part of the archive; build/ and site/ also when there is no git to ask (an exported tree)
SKIPPED_TREES = ("deck", "build", "site", "node_modules", "__pycache__")
VERBATIM = {"CLAUDE.md", "AGENTS.md"}


def title_of(text: str) -> str | None:
    match = re.search(r"^# (.+)$", text, re.MULTILINE)
    return match.group(1).strip() if match else None


def contributions() -> tuple[dict[Path, str], list[str]]:
    """Contribution directory relative to ROOT → the date its name gives, and the misnamed directories."""
    found = {}
    errors = []
    for category in CATEGORIES:
        top = ROOT / category
        if category in FLAT:
            parents = [top]
        else:
            parents = []
            for year in sorted(top.glob("*")):
                if year.name == "README.md":
                    continue
                if not year.is_dir() or not re.fullmatch(r"\d{4}", year.name):
                    errors.append(
                        f"{year.relative_to(ROOT)}: {category}/ holds year directories only"
                    )
                    continue
                parents.append(year)
        for parent in parents:
            expected = (
                "YYYY[-MM[-DD]]-short-title (lower case, hyphens)"
                if parent == top
                else f"{parent.name}MM[DD]_<meeting ID>_<Title_Words> (underscores between date, ID and words)"
            )
            for entry in sorted(parent.iterdir()):
                if entry.name == "README.md":
                    continue
                date = (
                    contribution_date(entry, parent != top) if entry.is_dir() else None
                )
                if date is None:
                    errors.append(
                        f"{entry.relative_to(ROOT)}: a contribution is a directory named {expected}"
                    )
                    continue
                found[entry.relative_to(ROOT)] = date
    return found, errors


def table_rows(text: str) -> list[str] | None:
    """The rows of the page's table (headed HEADER), None if it has none."""
    lines = text.splitlines()
    start = next(
        (
            i
            for i, line in enumerate(lines)
            if line.startswith("|") and cells_of(line) == HEADER
        ),
        None,
    )
    if start is None:
        return None
    end = start
    while end < len(lines) and lines[end].startswith("|"):
        end += 1
    return lines[start + 2 : end]


def row_directory(
    category: str, date: str, material: str, entries, at: str, errors: list[str]
) -> Path | None:
    """The one contribution a row's relative links lead into; None for a row of release assets only."""
    directories, assets = set(), 0
    for match in LINK.finditer(material):
        target = match["target"]
        if target.startswith(RELEASES):
            assets += 1
            if not re.fullmatch(rf"{date[:4]}/[^/]+", target[len(RELEASES) :]):
                errors.append(
                    f"{at}: release asset {target} is not {RELEASES}{date[:4]}/<file>"
                )
        elif not re.match(r"^[a-z][a-z0-9+.-]*:", target):
            path = (ROOT / category / target).resolve()
            owner = next((d for d in entries if path.is_relative_to(ROOT / d)), None)
            if owner is None:
                errors.append(f"{at}: {target} lies in no contribution")
            directories.add(owner)
    directories.discard(None)
    if not directories and assets:
        return None
    if len(directories) != 1:
        errors.append(
            f"{at}: the links lead into {len(directories)} contributions, one expected"
        )
        return None
    return directories.pop()


def check_categories(entries: dict[Path, str]) -> list[str]:
    errors = []
    listed: dict[Path, int] = {}
    for category in CATEGORIES:
        readme = ROOT / category / "README.md"
        text = readme.read_text(encoding="utf-8") if readme.is_file() else ""
        where = f"{category}/README.md"
        if text.splitlines().count(LICENCE) != 1:
            errors.append(
                f"{where}: the licence line must appear exactly once, verbatim"
            )
        rows = table_rows(text)
        if rows is None:
            if "None yet." not in text:
                errors.append(f"{where}: no table headed | {' | '.join(HEADER)} |")
            rows = []
        previous = None
        for number, row in enumerate(rows, 1):
            at = f"{where} row {number}"
            cells = cells_of(row)
            if len(cells) != len(HEADER):
                errors.append(f"{at}: expected the cells {HEADER}")
                continue
            date, title, material, licence = cells
            if not DATE.match(date):
                errors.append(f"{at}: date {date} is not YYYY[-MM[-DD]]")
            if not title:
                errors.append(f"{at}: no title")
            if "[doi]" in material:
                doi = DOI_LINK.search(material)
                if (
                    not doi
                    or doi["url"] != doi["title"]
                    or not material.endswith(doi.group(0) + ")")
                ):
                    errors.append(
                        f'{at}: a DOI is the last link, [doi](https://doi.org/<doi> "<doi>")'
                    )
            ids = [part.strip() for part in licence.split(",")]
            if not ids or any(part not in SPDX for part in ids):
                errors.append(
                    f"{at}: licence '{licence}', expected SPDX identifiers from {sorted(SPDX)}"
                )
            key = (date + "-00-00")[
                :10
            ]  # a year-only date sorts after the dated entries of its year
            if previous is not None and key > previous:
                errors.append(f"{at}: out of order (newest first)")
            previous = key
            directory = row_directory(category, date, material, entries, at, errors)
            if directory is None:
                continue
            listed[directory] = listed.get(directory, 0) + 1
            if directory.parts[0] != category:
                errors.append(f"{at}: {directory} belongs to {directory.parts[0]}/")
            elif date != entries[directory]:
                errors.append(
                    f"{at}: date {date}, but the directory says {entries[directory]}"
                )
    for directory in entries:
        count = listed.get(directory, 0)
        if count != 1:
            errors.append(
                f"{directory.parts[0]}/README.md: lists {directory} {count} times, once expected"
            )
    return errors


def check_root() -> list[str]:
    errors = []
    text = (ROOT / "README.md").read_text(encoding="utf-8")
    lines = [line for line in text.splitlines() if line.strip()]
    if not lines or not lines[0].startswith("# "):
        errors.append("README.md: must start with its title")
    if len(lines) < 2 or lines[1] != DISCLAIMER:
        errors.append("README.md: the disclaimer must follow the title, verbatim")
    found = re.findall(r"^- \[[^\]]+\]\(([a-z0-9]+)/README\.md\)", text, re.MULTILINE)
    if [c for c in found if c in CATEGORIES] != list(CATEGORIES):
        errors.append(
            f"README.md: link the categories in this order: {list(CATEGORIES)}"
        )
    return errors


def check_contribution_notes(entries: dict[Path, str]) -> list[str]:
    errors = []
    for directory in entries:
        notes = ROOT / directory / "NOTES.md"
        if not notes.is_file():
            continue
        text = notes.read_text(encoding="utf-8")
        if not title_of(text):
            errors.append(f"{directory}/NOTES.md: no '# <title>'")
        if README_LICENCE not in text.splitlines():
            errors.append(
                f"{directory}/NOTES.md: the licence line must appear, verbatim: {README_LICENCE}"
            )
    return errors


def ignored_directories() -> set[Path]:
    """The directories git ignores — build output, local dumps such as resources/ — are not part of the archive."""
    try:
        listing = subprocess.run(
            [
                "git",
                "-C",
                str(ROOT),
                "ls-files",
                "--others",
                "--ignored",
                "--exclude-standard",
                "--directory",
                "-z",
            ],
            capture_output=True,
            check=True,
        ).stdout.decode()
    except (OSError, subprocess.CalledProcessError):
        return set()
    return {
        ROOT / entry.rstrip("/") for entry in listing.split("\0") if entry.endswith("/")
    }


def archive_directories():
    """Every directory of the archive, without hidden, skipped or git-ignored trees."""
    ignored = ignored_directories()
    for directory, subdirectories, _ in os.walk(ROOT):
        subdirectories[:] = sorted(
            name
            for name in subdirectories
            if not name.startswith(".")
            and name not in SKIPPED_TREES
            and Path(directory, name) not in ignored
        )
        yield Path(directory)


def check_directories(entries: dict[Path, str]) -> list[str]:
    errors = []
    exempt = {ROOT / directory for directory in entries} | {
        d for d in (ROOT / "reports").glob("[0-9][0-9][0-9][0-9]")
    }
    for directory in archive_directories():
        if directory in exempt or any(parent in exempt for parent in directory.parents):
            continue  # a contribution, its own folder structure, or a year folder of reports/
        relative = directory.relative_to(ROOT)
        readme = directory / "README.md"
        if not readme.is_file():
            errors.append(
                f"{relative}/: no README.md stating the terms of its contents"
            )
        elif not any(
            line.startswith("## Licence") or line.startswith("Licence:")
            for line in readme.read_text(encoding="utf-8").splitlines()
        ):
            errors.append(f"{relative / 'README.md'}: no licence section or line")
    return errors


def markdown_files(entries: dict[Path, str]):
    """The archive's own Markdown: in a contribution only its NOTES.md, the rest being delivered originals."""
    contributions = {ROOT / directory for directory in entries}
    for directory in archive_directories():
        inside = directory in contributions or any(
            parent in contributions for parent in directory.parents
        )
        for path in sorted(directory.glob("*.md")):
            relative = path.relative_to(ROOT)
            if relative.name.startswith("CORE_") or str(relative) in VERBATIM:
                continue
            if inside and not (directory in contributions and path.name == "NOTES.md"):
                continue
            yield path


def check_links(entries: dict[Path, str]) -> list[str]:
    errors = []
    for path in markdown_files(entries):
        text = re.sub(
            r"```.*?```", "", path.read_text(encoding="utf-8"), flags=re.DOTALL
        )
        text = re.sub(r"`[^`\n]*`", "", text)  # inline code: examples, not links
        for match in LINK.finditer(text):
            target = match["target"].split("#", 1)[0]
            if not target or re.match(r"^[a-z][a-z0-9+.-]*:", target, re.IGNORECASE):
                continue
            if not (path.parent / unquote(target)).exists():
                errors.append(
                    f"{path.relative_to(ROOT)}: broken relative link {match['target']}"
                )
    return errors


def main() -> int:
    entries, errors = contributions()
    errors += (
        check_categories(entries)
        + check_root()
        + check_contribution_notes(entries)
        + check_directories(entries)
        + check_links(entries)
    )
    for error in errors:
        print(f"::error::{error}")
    print(f"{len(entries)} contributions, {len(errors)} problems")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
