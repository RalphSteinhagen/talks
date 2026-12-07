#!/usr/bin/env python3
# SPDX-License-Identifier: LGPL-3.0-or-later WITH LGPL-3.0-linking-exception
"""Points the staged pages' links to delivered files at GitHub, so the site need not carry the originals.

usage: link_originals.py <stage directory> <repository URL>

In every staged Markdown page, a relative link that resolves to a file of the archive (not a page, not a directory)
becomes <repository URL>/blob/main/<path> for a PDF, which GitHub shows in the browser, and .../raw/main/<path> for any
other file, which downloads. Links to pages, to directories (a gr4-present deck's entry) and to files the stage holds
itself (the Books covers) stay as they are.
"""

import re
import sys
from pathlib import Path
from urllib.parse import quote, unquote

ROOT = Path(__file__).resolve().parent.parent
LINK = re.compile(r"(\]\()([^)\s]+)((?:\s+\"[^\"]*\")?\))")


def main() -> int:
    stage, repository = Path(sys.argv[1]).resolve(), sys.argv[2].rstrip("/")
    rewritten = 0
    for page in stage.rglob("*.md"):
        source_directory = ROOT / page.parent.relative_to(stage)

        def rewrite(match: re.Match) -> str:
            nonlocal rewritten
            target = match[2]
            if re.match(r"^[a-z][a-z0-9+.-]*:", target) or target.startswith("#"):
                return match[0]
            path_part, _, anchor = target.partition("#")
            original = (source_directory / unquote(path_part)).resolve()
            if (
                path_part.endswith(("/", ".md"))
                or not original.is_file()
                or not original.is_relative_to(ROOT)
                or (page.parent / unquote(path_part)).exists()
            ):
                return match[0]
            kind = "blob" if original.suffix.lower() == ".pdf" else "raw"
            url = f"{repository}/{kind}/main/{quote(original.relative_to(ROOT).as_posix())}"
            rewritten += 1
            return f"{match[1]}{url}{'#' + anchor if anchor else ''}{match[3]}"

        text = page.read_text(encoding="utf-8")
        new = LINK.sub(rewrite, text)
        if new != text:
            page.write_text(new, encoding="utf-8")
    print(f"{rewritten} links to originals now point to {repository}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
