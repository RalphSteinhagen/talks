# Adding a contribution

One directory per delivery and one row in its category's table.
`scripts/check_archive.py` enforces what it can.

## Category, date and name

- **Category.** `conferences/`: talk or poster at a conference with proceedings, with the paper (no LaTeX or figure sources); `lectures/`: lectures, courses, schools, seminars; `talks/`: workshop talks, keynotes, invited presentations; `fc2wg/`: presentations and documents of the FAIR Commissioning & Control Working Group, the meeting number in the tooltip; `reports/`: slides for internal meetings, reviews and reports; `misc/`: interfaith, outreach and odd presentations.
  If the category or an earlier licence is unclear, ask the author first.
- **Date.** The most precise date the evidence supports; `YYYY-MM` or `YYYY` when that is all that is known.
- **Name.** `<category>/YYYY-MM-DD-short-title/` (lower case, hyphens); reports by year, `reports/YYYY/YYYYMMDD_<meeting ID>_<Title_Words>/`, the day left out when unknown (`200511_MPWG_…`).
- **One entry per delivery.** A materially different repeat is its own entry; an identical one is not.

## Files

- Delivered files under their original names, byte-for-byte: no watermark, no re-export, no renaming.
- A gr4-present deck goes straight into the contribution directory, verbatim, from the talk's final revision without its repository tooling, beside its PDFs; `zenodo.yml` too when there is a record. Its `README.md` and `talk.md` are originals; our notes are `NOTES.md`.
- Files over 10 MB go to the yearly GitHub release `YYYY`, linked from the row; an entry whose files are all release assets is a row without a directory.
- Each copy is checked against the delivered file with `sha256sum`; the checksums are not committed.
- Undelivered notes, contracts and drafts stay out.

For a gr4-present deck kept in its own repository:

```bash
dest=talks/2026-11-16-short-title
mkdir -p "$dest" && git -C <talk-repo> archive <revision> | tar -x -C "$dest"
rm -rf "$dest/"{.github,.claude,scripts,viewer,.gitignore,CLAUDE.md,AGENTS.md} "$dest/"CORE_*.md
```

Pin the viewer the talk's own site uses: `viewer/<commit>/` with its `README.md` and a row in [`viewer/README.md`](viewer/README.md), and `viewer: "<commit>"` in `zenodo.yml`.

## The row

Newest first, in the category README:

```markdown
| 2010-05-04 | <abbr title="BIW'10 Santa Fe · with M. Gasior, A. Boccardi">Title</abbr> | ([slides](dir/x.odp), [pdf](dir/x.pdf), [pdf-presenter](dir/x_as_presented.pdf), [paper](dir/paper/ID.pdf), [doi](https://doi.org/10.x/y "10.x/y")) | CC-BY-NC-4.0 |
```

- **Title:** as delivered; the tooltip holds venue, co-authors and delivery notes.
- **Material:** `slides` (editable source, or for a deck the contribution directory, which opens the live slides), `slides-presenter` (the same with its animation builds), `poster`, `pdf`, `pdf-presenter`, `paper`, `video`, `extra`, `source` (the contribution's directory on GitHub: a gr4-present deck's sources, code examples), `minutes`, `notes` or `details` (its `NOTES.md`), `indico`, `edms` and `wiki` (the event, document and wiki records), and last `doi`, its tooltip the DOI itself — only one the record supports, never a sandbox DOI.
- **Licence:** SPDX identifiers; an earlier grant stays (a Zenodo CC-BY-4.0 record is `CC-BY-4.0`).

A `NOTES.md` only for events with several presentations, or for an exception the row, the delivered files and a deck's own credits cannot carry; it ends with the licence line:

```markdown
Licence: [CC-BY-NC-4.0](https://creativecommons.org/licenses/by-nc/4.0/) unless noted; third-party logos and pictures keep their owners' terms.
```

Open questions (category, date, venue, co-author) are `TODO`, never guessed.

## Check and commit

```bash
scripts/check_archive.py && scripts/build_site.sh && pre-commit run --all-files
```

One contribution per commit, `talk: <title>`, or a year at a time, `talks: <year>`; `git commit -s`.
Release assets are uploaded by the author after the push (`gh release create YYYY`, then `gh release upload YYYY <file>`).
