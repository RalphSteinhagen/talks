# CLAUDE.md (AGENTS.md) — public works archive

> For LLM coding agents. This repository is the archive of R. J. Steinhagen's public lectures, talks, seminars and reports.
> GR4's rules apply unchanged; this file adds only what differs here.

## 1 · Rules

GR4's [`CLAUDE.md`](https://github.com/fair-acc/gnuradio4/blob/main/CLAUDE.md) is authoritative: the working agreement, documentation, language, commits (`git commit -s`, no other trailer; commit, amend and push only when asked, each time) and the pre-submit checklist.
Read it first.

The local copies below are taken verbatim from GR4 `1784fae5` (2026-11-28), identical to those of OpenDigitizer and gr4-present, and are re-synced with each GR4 bump:

| File                            | Purpose                                                 |
| ------------------------------- | ------------------------------------------------------- |
| `CORE_DEVELOPMENT_GUIDELINE.md` | rationale                                               |
| `CORE_NAMING_GUIDELINE.md`      | naming                                                  |
| `CORE_AGENT_WORKFLOW.md`        | orchestration                                           |
| `CORE_REVIEW_GUIDELINE.md`      | review                                                  |
| `.claude/commands/`             | review commands and the refactor and fix-style commands |

Where these files speak of C++ modules, builds and tests, the counterparts here are the contribution READMEs, `scripts/` and the rendered site.
This file and the copies MUST NOT be changed without the author's express approval, which expires with each approved change.

## 2 · What differs here

- **A public record.** Everything here is public. A date, DOI, co-author, venue or licence that the source material does not support is a `TODO`, never invented.
  No confidential employer data and nothing beyond what was delivered or published.
- **Confidential by exception.** Technical content is public; a file that touches any of the following is imported only with the author's explicit approval for that file:
  contracts and procurement; personnel and staffing; budget and administration; third parties' confidential information; dual-use or export-controlled content (which also needs the legal department's clearance).
- **Originals are byte-for-byte.** Delivered files (PDF, ODP, gr4-present decks) are copied unchanged and checked by SHA-256; no watermark, no edit, no re-export.
  Credits and terms go into the category README's table row; a contribution's NOTES.md only for multi-presentation events and named exceptions.
- **Permissions.** Everything defaults to CC-BY-NC-4.0 (the root `LICENSE`); each category README states it once and each table row ends with its SPDX identifier.
  An existing licence or prior grant (for example CC-BY-4.0 on a Zenodo record) is kept and named as an exception, by filename, figure or slide range.
  Where the category or prior licence is unclear, the question goes to the author before any terms are assigned.
- **Third-party material** keeps its own terms; items a deck's credits mark "talk only" stay named there.
- **Language.** British English in prose (`colour`, `licence`, `organisation`); semantic line breaks.
- **Zenodo.** A publish is permanent and happens only on the author's go; tokens come from a silent prompt or repository secrets, never from a command line, a file or a chat.
  A sandbox DOI is never cited.
- **Working notes** (the import brief, `claude_wip.md`, drafts) stay untracked: never committed, and never added to `.gitignore`.

## 3 · Repository

- **Layout.** `README.md` (disclaimer, category list, licence), `conferences/`, `lectures/`, `talks/`, `fc2wg/` (the FAIR Commissioning & Control Working Group) and `misc/` (flat: `<category>/YYYY-MM-DD-short-title/`) and `reports/` (`reports/YYYY/YYYYMMDD_<meeting ID>_<Title_Words>/`), one directory per delivery and one row in its category's table, `books/` (contributions to reference books, linked, not held), `software/` (related software projects), `scripts/` (site assembly and archive checks), `viewer/` (gr4-present viewer pins).
  gr4-present decks sit verbatim in their contribution directory, beside its PDFs; formatters leave every file in a contribution but NOTES.md as it is.
- **CI.** `checks.yml` runs pre-commit and `scripts/check_archive.py`; `pages.yml` builds the site with `scripts/build_site.sh` and deploys it from `main`.

## 4 · Building and checks

```bash
pip install -r requirements.txt
scripts/check_archive.py          # disclaimer, catalogue, notices, relative links
scripts/build_site.sh             # the site into site/, decks and viewers included
python3 -m http.server -d site    # preview
pre-commit run --all-files        # whitespace, Prettier (YAML, Markdown), shellcheck, black
```

`pre-commit` and `scripts/check_archive.py` MUST pass before each commit.
