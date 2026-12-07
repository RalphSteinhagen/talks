# gr4-present viewers

Pins of the [gr4-present](https://github.com/RalphSteinhagen/gr4-present) web viewer that the live slides open in, one directory per viewer commit, so that a later gr4-present cannot change how an archived talk looks.
A deck names its viewer as `viewer: "<commit>"` in its contribution's `zenodo.yml`.

- `<commit>/VERSION` alone — the release, commit and SHA-256 of the viewer archive; `scripts/build_site.sh` fetches it from the gr4-present release at build time and refuses any other build (the full viewer, ~180 MB, exceeds GitHub's file limit);
- `<commit>/index.html`, `index.js`, … — a vendored (minimal) viewer, served as it is.

Pin tagged releases only: `latest` is rebuilt in place, so its checksum does not hold; a viewer taken from `latest` is vendored instead, as `a65dc67` is.
A pin no deck names any more is removed.

| Pin                   | Release                        | Flavour | Used by                                                                                   |
| --------------------- | ------------------------------ | ------- | ----------------------------------------------------------------------------------------- |
| [`b9e1baa`](b9e1baa/) | v0.1.2                         | full    | [Beams, Echoes and Spectra](https://doi.org/10.5281/zenodo.24263044)                      |
| [`a65dc67`](a65dc67/) | latest of 2026-11-13, vendored | minimal | [GREMLIN — Finding What Machines Don't Tell You](https://doi.org/10.5281/zenodo.24059478) |
| [`accd028`](accd028/) | v0.2.2                         | full    | [SYS Project Status, 2026-12-08](../reports/2026/20261208_SYS_Project_Status/)            |

## Licence

The gr4-present viewer: `SPDX-License-Identifier: GPL-3.0-or-later` — [GPL-3.0-or-later](../LICENSES/GPL-3.0-or-later.txt), © R. J. Steinhagen, GSI/FAIR.
The pin files (`VERSION`) and the vendored viewer are copied verbatim from the talks' repositories.
