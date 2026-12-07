# SYS Project Status, 8 December 2026

A [gr4-present](https://github.com/RalphSteinhagen/gr4-present) deck in the GSI/FAIR look of the SYS status talks,
started from the SYS starter kit (`SYS_Project_Status_starter_kit.tar.bz2`). Topics:

1. travel reports: iRIS – CERN onboarding meeting, with the OpenSkyLab visit; European GNU Radio Days, Rennes (the
   keynote as a three-minute trailer: its title, seven animations played as one film from Bragg's law on, the klystron's loop, the TEMPEST lab
   demonstration and GREMLIN)
2. announcement: SIS seminar in Q1 2028
3. digital-twin studies (WIP), on the keynote's slate from here to the end: the context and physics case, `fair::beam` on GPUs through GR4's SYCL/WebGPU
   integration (fair-acc/gnuradio4 #836, #886), and the SIS18 injection benchmark

Open items are marked `TODO` in `talk.md`; `grep -n TODO talk.md` lists them.

## Where the slides come from

| slides | source |
| --- | --- |
| `#clip-01` ... `#clip-08` | gr4-present v0.2.1, `presentations/default/talk.md` slides 26–34 (the Rennes keynote's stations) without 29 and 30 (ToF, the drift-tube linac), retitled by field (X-ray Diffraction, Acoustics, Accelerators, Radar), on the keynote's slate with the FAIR/GSI logo of the `slate` master; `#clip-01` (Bragg) hands over to `#clip-02` by a cut, `#clip-05` opens on `#clip-03`'s end state |
| `#keynote-title`, `#keynote-gremlin`, `#keynote-loop` | the Rennes keynote, RalphSteinhagen/talk-beams-echos-spectra: slides 1, 14 and 18, on its own masters and fonts |
| `#tempest`, `#team` | the Rennes photographs (`resources/`); `#tempest` (counter-TEMPEST) on the keynote's slate; `#team` with the trip's map (`resources/travel_CERN_Rennes.jpg`, Mont-Saint-Michel marked) |
| `#iris` | the Indico agenda (https://indico.cern.ch/event/1716099/), Ralph's meetings at CERN and the OpenSkyLab visit (https://openskylab.web.cern.ch/); the iRIS figure and photographs Ralph's own |
| `#sis-seminar` | the e-mail proposing the SIS seminar's kick-off; on the keynote's slate, after the Rennes part, with the OpenDigitizer logo |
| `#dt-why` | `../20250331_FAIR_SYS_AI_and_Digital_Twin/` (CERN–GSI exchange, 31 March 2025): slides 5 and 6 condensed, with the beam-based services diagram of slide 8; the physics case from the fair::beam author's `Physics_Rationale.md`, as summarised by its Claude session |
| `#fair-beam` | the fair::beam work (gr4-beam-dynamics), as summarised by its Claude session, and Ralph's three key reasons, one column each with a picture: a target (the tolerance ring, not the bull's-eye), one SIS18 period to scale (lattice via the fair::beam session) in the MAD-X layout convention (dipoles red, quadrupoles blue, sextupoles yellow), its 36 quadrupoles sharing 3 k, with the dipole MU2 exploded: fair::beam's one exact step against uniform-3, TEAPOT-3 and one step of Xsuite's Yoshida-6 (it takes 4; flipped kicks marked by arrows), the internal thin elements dashed (dipole kicks red and centred, the pole faces blue below the axis), the RTX 3070's 128 FP32 and 2 FP64 units per SM; fair-acc/gnuradio4 PRs #836 (SYCL) and #886 (WebGPU) |
| `#sis18-cube`, `#sis18-beam` | the V2 cross-code benchmark table "SIS18 · injection 4.29/3.28" (gr4-beam-dynamics `TABLE_V2G.pdf`, 7 December 2026, as Ralph supplied it: every code timed over ≥ 10 k turns), with the redefined start-up (runtime ready to the first tracked turn, 8 December 2026) and a footnote on the differing particle numbers (re-measurement with 10 × more particles pending); split into a GPU and a CPU table whose columns line up: the CPU header's cells are padded with no-break spaces where the GPU table's cells are wider |

## Files

| path | what |
| --- | --- |
| `index.yml` | the deck: entry file, masters, sizes, ink, the `hand` fonts, the steps' fade |
| `talk.md` | the slides; every level-1 heading starts one |
| `figures/master*.svg` | the masters: `default`, `takeaway` (dark-blue take-away bar), `title` (cover) |
| `figures/keynote-master-*.svg`, `effects/` | the Rennes keynote's slate masters (`keynote`, `keynote-title`, `keynote-title-logo`) and its `wavepackets` background |
| `effects/orrery.glsl`, `effects/orrery-*` | the solar-system background of `#dt-why` and `#fair-beam`: Sun, planets, ~4 000 asteroids with the Kirkwood gaps, Jupiter's Trojans, in chalk on the slate (`style=0`); its other styles (deep space, a watermark on the GSI masters, drawn from `orrery-master*.png`) are not used |
| `figures/master-slate.svg`, `figures/teaser-sticker.svg` | the `slate` master of slides 15–19: the keynote's slate and FAIR/GSI logo with the GSI masters' title, content and take-away areas (white ink); the keynote title's teaser sticker |
| `figures/clip-*.svg`, `.anim` | the keynote's animations; each is its slide's layout (`:::layout source:`), so the FAIR/GSI logo is a placed box (`effects/fair-gsi-logo.png`) where the `slate` master has it |
| `figures/cern-logo-white.svg`, `figures/opendigitizer-logo-white.svg`, other `figures/*.svg`, `*.webp` | the cover's CERN logo; the announcement's OpenDigitizer logo (white letters); the keynote slides' figures |
| `figures/fb-target.svg`, `fb-lattice.svg`, `fb-sm-units.svg` | `#fair-beam`'s three pictures, drawn for this deck (schematic) |
| `media/` | photographs and pictures, with `CREDITS.md` |
| `fonts/` | Patrick Hand and Patrick Hand SC (SIL OFL), for the clips' labels and the keynote slides |
| `resources/` | raw material (photographs as received); not used by the slides |
| `LICENSE` | CC BY-NC 4.0 legal code |

## Show and export

```bash
gr4-present --presentation=. --windowed                    # native viewer
gr4-present --presentation=. --export=slides --export-to=20261208_SYS_Project_Status_rstein.pdf
```

The deck needs gr4-present 0.2.2 or later (the cover's `[words]{underline}`; the keynote clips' `:::animate tracks:`
came in 0.2.0). In a browser: open the folder with `Ctrl+O` in the [web viewer](https://ralphsteinhagen.github.io/gr4-present/).

## Licence

Copyright 2026 Ralph J. Steinhagen. The slides' text, layout and the master drawings are licensed under the Creative
Commons Attribution-NonCommercial 4.0 International licence (`CC-BY-NC-4.0`, see `LICENSE`), except:

- the GSI, FAIR, Helmholtz, CERN, OpenSkyLab, GNU Radio Days, OpenDigitizer and GNU Radio logos, which are marks of their owners;
- the facility pictures and the flags on the cover master, taken over from the GSI/FAIR template;
- the material listed in `media/CREDITS.md`, which keeps its owners' terms -- among it some clip cameos and
  keynote photographs whose licences are still to be checked before the deck is shared outside GSI.
