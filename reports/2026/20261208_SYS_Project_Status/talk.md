---
title: SYS Project Status
author: A. Krimm, S. Lebedev, Ralph J. Steinhagen
numbering: none
---

# Project Status:<br>Travel Reports, GR4 on GPUs & Digital Twins, and SIS Seminar {#title master=title}

1. Travel reports
   - iRIS – CERN Onboarding Meeting
   - European GNU Radio Days, Rennes, France
2. Announcement: SIS Seminar in Q1 2028
3. GR4 SYCL/WebGPU Integration & Digital Twin Studies (WIP): `fair::beam`

:::place
cern:   0.850 0.350 0.1100 0.2
grdays: 0.720 0.600 0.2500 0.4
:::

:::cern {fit}
![the CERN logo](figures/cern-logo-white.svg)
:::

:::grdays {fit}
![European GNU Radio Days 2026, Rennes, France, 16–18 November 2026](media/gnuradiodays-2026-banner-cutout.webp)
:::

:::authors {size=140%}
[**A. Krimm, S. Lebedev,**]{colour=#ffff00} [**Ralph J. Steinhagen**]{underline colour=#ffff00}
:::

:::event {size=140%}
[*SYS Internal Meeting*]{colour=#ffff00}

[*December 8th, 2026*]{colour=#ffff00 size=70%}
:::


# **Travel Reports: iRIS – CERN Onboarding Meeting**<br>iRIS Start of the Action and Onboarding, CERN, 3–4 November 2026 {#iris}

:::place
text: 0.036 0.140 0.600 0.385
lifecycle: 0.1 0.530 0.474 0.455
osl: 0.7875 0.024 0.1875 0.078
aerial: 0.6506 0.139 0.3138 0.4178
people: 0.6506 0.570 0.3138 0.3133
:::

:::text {size=85%}
**Onboarding** ([indico.cern.ch/event/1716099](https://indico.cern.ch/event/1716099/))

- Governance, Financial and Legal Frameworks
- WP2 *GreenBeam*: GREMLIN & AI for accelerator design and operation
- WP3 *Smart Cycle*: Classification of Excarvation Material
- **WP4, OpenSkyLab -- Visit:** excavated molasse turned into functional soils
- WP5 *Sustainability, impact & exploitation*

**Met iRIS & CERN BI/RF/PC/... colleagues**

- GREMLIN co-use and development: EMI/EMC aspects
- Talent Acquisition & GNU Radio 4.0 Usage@CERN
:::

:::osl {fit}
![OpenSkyLab](media/openskylab-logo.png)
:::

:::aerial {fit}
![the OpenSkyLab field observatory from above: the test plots and the planted strips](media/openskylab-aerial.webp)
:::

:::lifecycle {fit}
![iRIS over the life-cycle of a facility, from design through implementation and operation and upgrade to decommissioning: energy-, climate- and resource-efficient accelerators, gravitational-wave observatories and research infrastructures at large; sustainable construction and the recovery of construction and demolition materials; waste reduction and materials reuse; the greening of campuses, brownfields, degraded and sealed soils; life-cycle assessment, socio-economic impact evaluation and eco-design. For research infrastructures, accelerator facilities, campuses, public and industrial sites, companies, planners, policymakers and citizens](media/iris-lifecycle.webp)
:::

:::people {fit}
![the OpenSkyLab visit: soil sampling between the test plots](media/openskylab-visit.webp)
:::

# {#keynote-title master=keynote-title}

:::place
ttl: 0.0357 0.0300 0.6700 0.1500
sub: 0.0357 0.1800 0.6700 0.1300
pano: 0.0200 0.3200 0.9600 0.5947
sticker: 0.5750 0.7750 0.4000 0.1111
teaser: 0.6050 0.7950 0.3500 0.0700
byline: 0.0357 0.9161 0.6000 0.0650
doi: 0.5000 0.9161 0.3500 0.0650
:::

:::layout
logo: media/gnuradiodays-2026-banner-cutout.webp
transition: fade-through
:::

:::ttl {notes=off size=533% font=handsc}
Beams, Echoes and Spectra
:::

:::sub {notes=off size=200% font=hand}
From wartime navigation and radar to particle accelerators<br>and software-defined radio
:::

:::byline {size=144% centre font=handsc}
[Ralph J. Steinhagen, GSI/FAIR, Darmstadt, Germany]{colour=#ffff00}
:::

:::doi {notes=off size=122% font=hand}
[doi:10.5281/zenodo.24263044](https://doi.org/10.5281/zenodo.24263044)
:::

:::pano {notes=off fit}
![the century as one panorama, grey turning to colour from left to right: the Laue pattern, the 1917 sound-ranging headquarters, the Armistice film, Lawrence's cyclotron, a radar operator, LEP's cavities, the Effelsberg dish, a satellite, the Whirlpool galaxy](figures/emblem-montage.webp)
:::


:::notes
- [8 s] "In Rennes, I opened the European GNU Radio Days with this keynote"
- same thread/few problems — where is it, when did it happen, is there a signal hidden in the noise — solved again and again in acoustics, radar and accelerators.
— here is the three-minute trailer.
:::

# **X-ray Diffraction · Bragg's Law**<br>1912: two reflections add when in step — path differences locate the lattice planes {#clip-01}

:::layout
source: figures/clip-01-waves.svg
advance: 19
:::

:::animate
tracks: figures/clip-01-waves.anim
:::

:::place
logo: 0.8579 0.9113 0.1203 0.0538
:::

:::logo {notes=off fit}
![the FAIR and GSI logos](effects/fair-gsi-logo.png)
:::

# **Acoustics · Find the Dragon**<br>four microphones, three time differences: the gun {#clip-02}

:::layout
source: figures/clip-02-sound-ranging.svg
transition: cut
advance: 27
:::

:::animate
tracks: figures/clip-02-sound-ranging.anim
:::

:::place
logo: 0.8579 0.9113 0.1203 0.0538
:::

:::logo {notes=off fit}
![the FAIR and GSI logos](effects/fair-gsi-logo.png)
:::

# **Accelerators · Σ/Δ Beam Position**<br>microphones → buttons: Δ/Σ locates the beam {#clip-03}

:::layout
source: figures/clip-03-bpm.svg
transition: cut
advance: 17
:::

:::animate
tracks: figures/clip-03-bpm.anim
:::

:::place
logo: 0.8579 0.9113 0.1203 0.0538
:::

:::logo {notes=off fit}
![the FAIR and GSI logos](effects/fair-gsi-logo.png)
:::

# **Accelerators · Kick or Chirp It, Hear It Ring**<br>buttons → ring pickups: the tune {#clip-05}

:::layout
source: figures/clip-05-btf.svg
transition: cut
advance: 18
:::

:::animate
tracks: figures/clip-05-btf.anim
:::

:::place
logo: 0.8579 0.9113 0.1203 0.0538
:::

:::logo {notes=off fit}
![the FAIR and GSI logos](effects/fair-gsi-logo.png)
:::

# **Radar · Pulse and Chirp Echoes**<br>pickups → antennas: the echo comes out of the noise {#clip-06}

:::layout
source: figures/clip-06-radar.svg
transition: cut
advance: 19
:::

:::animate
tracks: figures/clip-06-radar.anim
:::

:::place
logo: 0.8579 0.9113 0.1203 0.0538
:::

:::logo {notes=off fit}
![the FAIR and GSI logos](effects/fair-gsi-logo.png)
:::

# **Accelerators · Schottky Noise**<br>no transmitter: the beam's noise is the signal {#clip-07}

:::layout
source: figures/clip-07-schottky.svg
transition: cut
advance: 17
:::

:::animate
tracks: figures/clip-07-schottky.anim
:::

:::place
logo: 0.8579 0.9113 0.1203 0.0538
:::

:::logo {notes=off fit}
![the FAIR and GSI logos](effects/fair-gsi-logo.png)
:::

# **Accelerators · Stochastic Cooling**<br>listen to the noise, kick it back {#clip-08}

:::layout
source: figures/clip-08-cooling.svg
transition: cut
:::

:::animate
tracks: figures/clip-08-cooling.anim
:::

:::place
logo: 0.8579 0.9113 0.1203 0.0538
:::

:::logo {notes=off fit}
![the FAIR and GSI logos](effects/fair-gsi-logo.png)
:::

# [The Klystron Goes to War and Comes Home]{font=hand}<br>[from Hansen's cavity into radar and home to the linacs — and many more trades, both ways]{font=hand} {#keynote-loop master=keynote}

:::place
fig: 0.0357 0.1250 0.4800 0.7000
credits: 0.0357 0.8300 0.4800 0.0900
trades: 0.5300 0.1250 0.4343 0.7300
tcap: 0.5300 0.8550 0.4343 0.0650
tag: 0.5600 0.8000 0.1940 0.0400
:::

:::tag {notes=off fit in=fade after=7.5}
![the braid's solid arrow: transfer, documented](figures/crossing-transfer.svg)
:::

:::fig {notes=off fit}
![one loop of photographs, clockwise: 1937 the klystron at Stanford (Hansen's cavity, the Varians' tube) goes into radar (the people at the tubes, 1940–45), comes home to the linacs (the Stanford Mark III, 1950) and is driven beyond radar's needs (SLAC's 245 klystrons, 1966); in the centre, Berkeley 1947: surplus SCR-268 radars set the Alvarez linac's 200 MHz](figures/radar-loop.svg)
:::

:::credits {notes=off size=94% font=hand}
the klystron's loop: Stanford's linacs[^slac7731], [^slac2mile]; Berkeley's surplus SCR-268s[^slac3221] · photos[^ph-loop]
:::

:::trades {notes=off fit in=wipe from=above dur=1.5 after=6}
![what radar and the accelerators traded besides the klystron's loop: radar to accelerators — the superhet receiver in BPM and LLRF electronics (C), monopulse Σ/Δ to the 1981 BPM processors, Rad Lab pulsers to SLAC's modulators, the wartime magnetron to the S-band and medical linacs, surplus SCR-268s to the Alvarez linac, radar's spectrum analyser to the ISR's Schottky noise (C), radar receiver boards to the Tevatron BPMs; and back, in gold — Hansen's accelerator cavity to the radar oscillator (1938), Oliphant's cyclotron lab to the cavity magnetron (1940), Lawrence's cyclotroneers to the Rad Lab, linac klystrons to the BMEWS and Goldstone radars (1959), collider trackers to the Fermi gamma-ray telescope (2008), CERN pixel chips to the ISS radiation monitors (2012), White Rabbit timing to the EISCAT_3D radar (2022)](figures/radar-trades.svg)
:::

:::tcap {notes=off size=139% font=hand in=fade after=7.5}
same problem — different domains[^trades], [^back]
:::

[^slac7731]: G. Caryotakis, "The Klystron: A Microwave Source of Surprising Range and Endurance," SLAC-PUB-7731, 1998. [Online]. Available: https://www.slac.stanford.edu/pubs/slacpubs/7500/slac-pub-7731.pdf
[^slac3221]: SLAC-PUB-3221, "Elementary Principles of Linear Accelerators," 1983. [Online]. Available: https://www.slac.stanford.edu/pubs/slacpubs/3000/slac-pub-3221.pdf
[^slac2mile]: R. B. Neal (ed.), *The Stanford Two-Mile Accelerator*, ch. 1–3. New York: Benjamin, 1968. [Online]. Available: https://ahro.slac.stanford.edu/sites/default/files/2024-08/Chapters_1_3.pdf
[^back]: G. Caryotakis, SLAC-PUB-7731, 1998 (the cavity, the Mark III klystrons in BMEWS); A. E. Siegman, "Edward L. Ginzton," NAS Biographical Memoirs; W. B. Atwood et al., "The Large Area Telescope on the Fermi Gamma-ray Space Telescope," *Astrophys. J.*, vol. 697, p. 1071, 2009; L. Pinsky et al., Timepix-based radiation environment monitors on the ISS, *J. Radiat. Res.*, vol. 55, 2014; EISCAT_3D synchronisation tender, 2022 (White Rabbit, CERN WR switch v3).
[^ph-loop]: Photos, via Wikimedia Commons, public domain: "Prototype klystron cutaway," *Electronics*, vol. 13, 1940; Flt Lt Goodchild, RAF, "WAAF radar operator Denise Miley, Bawdsey, May 1945," IWM CH 15332; US Army Signal Corps, "Radar" (an SCR-268), Casablanca, 1943, NARA 531325; US Office of Naval Research, "Mark III linear electron accelerator," Stanford, early 1950s; US Department of Energy, "SLAC klystron gallery," c. 1968.
[^trades]: R. E. Shafer, "Beam position monitoring," *AIP Conf. Proc.*, vol. 249, p. 601, 1992; S. P. Jachim, R. C. Webber and R. E. Shafer, "An RF beam position measurement module for the Fermilab energy doubler," *IEEE Trans. Nucl. Sci.*, vol. NS-28, p. 2323, 1981; R. B. Neal (ed.), *The Stanford Two-Mile Accelerator*, 1968, modulator chapter, ref. 1: G. N. Glasoe and J. V. Lebacqz, *Pulse Generators*, MIT Radiation Laboratory Series, vol. 5, 1948; C. W. Miller, "An 8-MeV linear accelerator for X-ray therapy," *Proc. IEE*, vol. 101, 1954; M. Chodorow et al., *Proc. IRE*, vol. 47, p. 20, 1959; J. Borer et al., HEACC 1974; the Tevatron BPM upgrade, *JINST* 6 T11005, 2011.

:::notes
- No coincidence: klystron grew from Hansen's accelerator cavity at Stanford, went to war in radar, and came home to power the linacs.
- [the table wipes in after 6 s] The trades ran both ways: superhet, monopulse, pulsers, Schottky analysers — and back: cavities, klystrons, detectors, White Rabbit timing.
- Laser (L) on the monopulse Σ/Δ and the Schottky rows: we just saw both.
- Bridge: the tools crossed because the people crossed.
:::

# [TEMPEST became a School Experiment!!]{font=hand}<br>[European GNU Radio Days, Rennes – Lab Visit]{font=hand} {#tempest master=keynote}

:::layout
transition: crt
:::

:::place
photo: 0.0150 0.1000 0.6600 0.9450
msg: 0.6880 0.4283 0.3050 0.2200
quote: 0.6908 0.6123 0.3050 0.0800
:::

:::photo {notes=off fit}
![a counter-TEMPEST demonstration: the screen at the back shows coloured text, the monitor in front the same text reconstructed from its radiation by a four-channel N310 receiver](media/rennes-tempest-demo.jpg)
:::

:::msg {notes=off size=130% font=hand}
- graduate (!!) lab experiment:<br>once VGA → now Full-HD
- Same Analysis as Schottky Spectrum
:::

:::quote {notes=off size=130% font=hand}
[“somebody’s noise is somebody else’s signal”]{colour=#ffff00}
:::

# {#keynote-gremlin master=keynote-title-logo}

:::layout
background: wavepackets
transition: glitch
:::

:::place
eye: 0.3559 0.1900 0.2906 0.2667
name: 0.1875 0.5706 0.6250 0.1419
link: 0.1897 0.7233 0.6000 0.1200
noise: 0.1897 0.8550 0.6000 0.0700
:::

:::eye {notes=off fit}
![the iRIS eye: the iris between two blue eyelids](figures/iris-eye.svg)
:::

:::name {notes=off fit}
![GREMLiN](figures/GREMLIN_wordmark.svg)
:::

:::link {notes=off size=167% font=hand}
[[https://fair-acc.github.io/gremlin/](https://fair-acc.github.io/gremlin/)]{colour=#ffff00}<br>[[https://www.irisproject.eu/](https://www.irisproject.eu/)]{colour=#ffff00}
:::

:::noise {notes=off size=130% font=hand}
[“somebody’s noise is somebody else’s signal”]{colour=#ffff00}
:::

# [SIS Seminar Announcement: GNU Radio European Days Summary]{font=hand}<br>[save the date: Q1 2028 — date and room will follow.]{font=hand colour=#ffff00} {#sis-seminar master=keynote}

:::place
programme: 0.03 0.25 0.95 0.45
logo:      0.03 0.80 0.43 0.13
links:     0.53 0.87 0.40 0.10
grdays:    0.55 0.02 0.55 0.21
:::

:::programme {size=90%}
| | talk | speaker | time |
| :--- | :--- | :--- | :---: |
| 1 | *Beams, Echoes and Spectra* | R. J. Steinhagen | 45" + 15" |
|   | *– From Wartime Navigation and Radar to Particle Accelerators and Software-Defined Radios* (keynote, live demonstration!!) | | |
|   | *<coffee break>* | | |
| 2 | *Non-Accelerator-specific Application Co-Use of GNU Radio 4.0*: | S. Lebedev | 20" + 10" |
|   | a selection from the conference programme, impressions from talks and lab visits | | |
| 3 | *GREMLIN – Finding What Machines Don't Tell You* | R. J. Steinhagen | 10" + 10" |
|   |  | | |
| 4 | *GNU Radio 4.0 Status@GSI/FAIR & Synergies Beyond*: generic control-room application ([OpenDigitizer](https://fair-acc.github.io/opendigitizer/)) | A. Krimm | 10" + 10" |

- open to everyone, not only SIS/SYS: bring colleagues -- in a lecture hall (Live Demonstration's acoustics)
:::

:::logo {notes=off fit}
![OpenDigitizer, powered by GNU Radio 4.0](figures/opendigitizer-logo-white.svg)
:::

:::grdays {fit}
![European GNU Radio Days 2026, Rennes, France, 16–18 November 2026](media/gnuradiodays-2026-banner-cutout.webp)
:::

:::links {notes=off size=104% font=hand}
[[https://github.com/fair-acc/opendigitizer](https://github.com/fair-acc/opendigitizer)]{colour=#ffff00}<br>[[https://ralphsteinhagen.github.io/gr4-present/](https://ralphsteinhagen.github.io/gr4-present/)]{colour=#ffff00}
:::

# **Digital Twin – Context and Physics Case**<br>an online twin of the live machine, for the control room {#dt-why master=slate}

:::layout
background: orrery style=0 cx=0.79 cy=0.74 scale=0.46 tilt=0.36 bar=1
:::

:::place
left: 0.0357 0.1400 0.4600 0.7500
diagram: 0.5250 0.1300 0.4400 0.2760
disclaimer: 0.5250 0.4500 0.4400 0.1600
:::

:::left
**Why a digital twin** (SYS use-cases)

- integration and post-mortem diagnostics without beam time<br>(~40 kEUR/shift)
- explore trims too costly or too risky on the live machine;<br>train operators outside beam operation

**Physics case**

- decide before acting: “will my beam survive, or cause extra losses, if I change this parameter?”<br>— **in seconds to minutes**  not 'hours to days'
- unexpexpected losses → causes? → find a mitigation
- needs the operational accuracy<br>(machine known to 10⁻⁴ … 10⁻⁵) at [real-time]{underline} throughput
:::

:::diagram {fit}
![beam-based services: sensor data from more than 100 k diagnostics sensors reach the feedback controllers, f(input) → actuator, which send corrections to the device controllers of more than 1000 magnets and RF cavities and to the setting supply; surrogate and ‘digital twin’ virtual accelerators sit beside the feedback controllers; ns-level timing triggers all of them](media/sys-beam-based-services-slate.webp)
:::

:::disclaimer {size=70%}
**Not a replacement** for Xsuite, Elegant, MAD-X PTC,...<br>— but an [online]{underline}, [real-time]{underline} tool to train and aid operators in 
* troubleshooting, and 
* pre-diagnosing beam-physics issues, based on the machine's live settings.
:::

:::takeaway {centre}
**WIP: Work In Progress**
:::

# **fair::beam – What It Is and How It Gets Fast**<br>symplectic 6D tracking for FAIR's digital twin (C++23, SYCL/WebGPU): CPU, GPU, … all GR4-enabled {#fair-beam master=slate}

:::layout
background: orrery style=0 cx=0.70 cy=0.90 scale=0.55 tilt=0.30
:::

:::place
head1: 0.0357 0.1550 0.2938 0.0500
pic1: 0.0357 0.2306 0.2938 0.1800
body1: 0.0357 0.4551 0.2938 0.2400
head2: 0.3531 0.1550 0.2938 0.0500
pic2: 0.3531 0.1950 0.2938 0.2511
body2: 0.3531 0.4551 0.2938 0.2400
head3: 0.6705 0.1550 0.2938 0.0500
pic3: 0.6705 0.2306 0.2938 0.1800
body3: 0.6705 0.4551 0.2938 0.2400
:::

:::head1
**1. required, not highest, precision**
:::

:::pic1 {notes=off fit}
![a target: the arrow lands in the green tolerance ring, not the bull's-eye](figures/fb-target.svg)
:::

:::body1 {size=80%}
reproduce the physics to what operation needs:
* numerical error ≤ 10 % of 10⁻⁴…10⁻⁵ machine resolution, 
* checked by quality gates 
  — not a “beauty contest” for the last digit;<br>this admits cheaper element maps and 32-bit arithmetic
:::

:::head2
**2. a lean per-particle GPU kernel**
:::

:::pic2 {notes=off fit}
![one SIS18 period to scale in the MAD-X convention (dipoles red, quadrupoles blue, sextupoles yellow); its 36 quadrupoles share 3 coefficient sets; the dipole MU2 exploded: fair::beam's one exact step against uniform-3, TEAPOT-3 and Xsuite's Yoshida-6 (one of its 4 steps: 7 uneven kicks, the two flipped ones hollow with a downward arrow); inside, dashed thin elements: dipole kicks red and centred, the pole faces blue below the axis](figures/fb-lattice.svg)
:::

:::body2 {size=80%}
* compile-time specialised element maps, 
* a compacted lattice, 
* coefficients shared between equal quadrupoles, 
* no per-element runtime dispatch<br>— cheaper maps add ~2.4 ×
:::

:::head3
**3. 32-bit where it suffices**
:::

:::pic3 {notes=off fit}
![one streaming multiprocessor of the RTX 3070: 128 FP32 units, 2 FP64 units](figures/fb-sm-units.svg)
:::

:::body3 {size=80%}
* RTX 3070 runs FP64 at 1/64 of FP32 (consumer GPUs 1/16–1/64, data-centre 1/2), 
* measured FP32/FP64 ≈ 38 ×;
* FP32 deviation mode gives FP64-grade accuracy at 13 × the FP64 rate;
:::


# **Benchmark: SIS18 · injection 4.29/3.28 – Design Emittance-Cube**<br>CPU: Ryzen 9 (5900X, single core), GPU: RTX 3070 (270 W, throttled to 200 W) {#sis18-cube master=slate}

:::place
gpu: 0.0357 0.1768 0.9286 0.2938
cpu: 0.0357 0.5241 0.9286 0.2623
foot: 0.0357 0.7806 0.9286 0.0650
note: 0.0357 0.8800 0.7400 0.0700
:::

:::gpu {striped size=70%}
| code | HW | prec. | setting | p-t/s | timed N × turns | run [s] | init [s] | \|ΔQ\| 99 % | drift 90 % | growth | Brouwer 1e5 |
| :--- | :--- | :--- | :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| fair::beam | GPU | F32 | quads uniform-8, sext Yoshida-4-1 | **295 M** | 1M × 1M | 3387.9 | 6.6e-03 | [7.1e-06 √]{colour=#6fdc6f} | [4.7e-04 √]{colour=#6fdc6f} | [0.69 ×]{colour=#ff6b6b} | [2.7e-03 ×]{colour=#ff6b6b} |
| fair::beam frozen | GPU | F32 | uniform-8, sext Y4-1; frozen (probe) | 541 M | 1M × 1M | 1849.8 | — | [7.1e-06 √]{colour=#6fdc6f} | [4.7e-04 √]{colour=#6fdc6f} | [0.69 ×]{colour=#ff6b6b} | [2.7e-03 ×]{colour=#ff6b6b} |
| fair::beam dev | GPU | F32 | quads uniform-8, sext Yoshida-4-1, offsets | 101 M | 1M × 1M | 9863.2 | 2.8e-02 | [5.9e-06 √]{colour=#6fdc6f} | [2.6e-04 √]{colour=#6fdc6f} | [0.48 √]{colour=#6fdc6f} | [8.5e-04 √]{colour=#6fdc6f} |
| fair::beam | GPU | F64 | quads uniform-8, sext Yoshida-4-1 | 7.84 M | 1M × 10k | 1275.4 | 1.2e-02 | [4.5e-06 √]{colour=#6fdc6f} | [1.5e-08 √]{colour=#6fdc6f} | [-2.80 √]{colour=#6fdc6f} | [1.3e-11 √]{colour=#6fdc6f} |
| SLIPSTREAM | GPU | F32 | order-6, 4 kicks, bends 8 † | 9.02 M | 105k × 10k | 116.9 | 2.75 | [9.7e-03 ×]{colour=#ff6b6b} | [2.7e-01 ×]{colour=#ff6b6b} | [0.99 ×]{colour=#ff6b6b} | [3.2e+00 ×]{colour=#ff6b6b} |
| SLIPSTREAM | GPU | F64 | order-6, 4 kicks, bends 8 † | 437 k | 6k × 10k | 137.3 | 2.76 | [9.6e-03 ×]{colour=#ff6b6b} | [2.6e-01 ×]{colour=#ff6b6b} | [1.00 ×]{colour=#ff6b6b} | [3.3e+00 ×]{colour=#ff6b6b} |
| Xsuite | GPU | F64 | Yoshida-6-4 | 24.4 k | 1k × 10k | 409.1 | 0.52 | [3.7e-06 √]{colour=#6fdc6f} | [1.7e-08 √]{colour=#6fdc6f} | [-2.71 √]{colour=#6fdc6f} | [1.9e-11 √]{colour=#6fdc6f} |
| Elegant | GPU | F64 | order-6, 8 kicks, bends 16 ‡ | 4 k | 1k × 10k | 2498.6 | ≈ 0 § | [1.3e-04 ×]{colour=#ff6b6b} | [1.7e-08 √]{colour=#6fdc6f} | [-2.76 √]{colour=#6fdc6f} | [1.7e-11 √]{colour=#6fdc6f} |
:::

:::cpu {striped size=70%}
| code                    | HW | prec. | setting                                                         |    p-t/s | timed N × turns | run [s] | init [s] | \|ΔQ\| 99 % | drift 90 % | growth | Brouwer 1e5 |
| :--- | :--- | :--- | :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| fair::beam | CPU | F32 | quads uniform-8, sext Yoshida-4-1 | 140 k | 1.4k × 10k | 100.3 | 3.7e-03 | [7.3e-06 √]{colour=#6fdc6f} | [5.2e-04 √]{colour=#6fdc6f} | [0.63 ×]{colour=#ff6b6b} | [2.6e-03 ×]{colour=#ff6b6b} |
| fair::beam | CPU | F64 | quads uniform-8, sext Yoshida-4-1 | 109 k | 1.09k × 10k | 99.8 | 3.9e-03 | [4.5e-06 √]{colour=#6fdc6f} | [1.5e-08 √]{colour=#6fdc6f} | [-2.80 √]{colour=#6fdc6f} | [1.3e-11 √]{colour=#6fdc6f} |
| Xsuite | CPU | F64 | Yoshida-6-8 | 4 k | 39 × 10k | 97.5 | 0.24 | [7.1e-08 √]{colour=#6fdc6f} | [1.5e-08 √]{colour=#6fdc6f} | [-2.80 √]{colour=#6fdc6f} | [1.3e-11 √]{colour=#6fdc6f} |
| SLIPSTREAM | CPU | F32 | order-6, 4 kicks, bends 8 † | 5.68 k | 850 × 10k | 1497.1 | 0.15 | [9.8e-03 ×]{colour=#ff6b6b} | [2.7e-01 ×]{colour=#ff6b6b} | [0.99 ×]{colour=#ff6b6b} | [3.2e+00 ×]{colour=#ff6b6b} |
| SLIPSTREAM | CPU | F64 | order-6, 4 kicks, bends 8 † | 2.92 k | 375 × 10k | 1286.3 | 0.13 | [9.6e-03 ×]{colour=#ff6b6b} | [2.6e-01 ×]{colour=#ff6b6b} | [1.00 ×]{colour=#ff6b6b} | [3.3e+00 ×]{colour=#ff6b6b} |
| Elegant | CPU | F64 | order-6, 8 kicks, bends 16 | 2.76 k | 27 × 10k | 97.9 | 3.8e-03 | [1.3e-04 ×]{colour=#ff6b6b} | [1.6e-08 √]{colour=#6fdc6f} | [-2.74 √]{colour=#6fdc6f} | [1.7e-11 √]{colour=#6fdc6f} |
| PTC | CPU | F64 | exact, 1 step | 12.3 k | 102 × 10k | 82.9 | 9.8e-03 | [6.1e-03 ×]{colour=#ff6b6b} | [4.8e-08 √]{colour=#6fdc6f} | [-2.64 √]{colour=#6fdc6f} | [6.4e-11 √]{colour=#6fdc6f} |
:::

:::foot {size=60%}
[All codes ≥ 10 k turns; particle numbers differ per code (column ‘timed N × turns’): codes with a fixed per-turn cost (Xsuite ~14 ms per turn on the GPU) gain throughput with more particles. SLIPSTREAM's long rows include its first-call compile (understated by up to ~10 %). Re-measurement with 10 × more particles pending.]{colour=#bbbbbb}
:::

:::note {size=75%}
**cube (design): 8192 turns: n = 416; Lyapunov 1/λ ≥ 1.2e3 turns;**<br>**N_pred F32 / F64 / model ≥ 2.0 / ≥ 4.3 / ≥ 1.1 × 1e4 turns**
:::


# **Benchmark: SIS18 · injection 4.29/3.28 – nom. Injected Beam**<br>CPU: Ryzen 9 (5900X, single core), GPU: RTX 3070 (270 W, throttled to 200 W) {#sis18-beam master=slate}

:::place
gpu: 0.0357 0.1768 0.9286 0.2938
cpu: 0.0357 0.5241 0.9286 0.2623
foot: 0.0357 0.7806 0.9286 0.0650
note: 0.0357 0.8800 0.7400 0.0700
:::

:::gpu {striped size=70%}
| code | HW | prec. | setting | p-t/s | timed N × turns | run [s] | init [s] | \|ΔQ\| 99 % | drift 90 % | growth | Brouwer 1e5 |
| :--- | :--- | :--- | :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| fair::beam | GPU | F32 | quads uniform-8, sext Yoshida-4-1 | **295 M** | 1M × 1M | 3387.9 | 6.6e-03 | [3.2e-06 √]{colour=#6fdc6f} | [2.4e-04 √]{colour=#6fdc6f} | [0.54 √]{colour=#6fdc6f} | [9.4e-04 √]{colour=#6fdc6f} |
| fair::beam frozen | GPU | F32 | uniform-8, sext Y4-1; frozen (probe) | 541 M | 1M × 1M | 1849.8 | — | [3.2e-06 √]{colour=#6fdc6f} | [2.4e-04 √]{colour=#6fdc6f} | [0.54 √]{colour=#6fdc6f} | [9.4e-04 √]{colour=#6fdc6f} |
| fair::beam dev | GPU | F32 | quads uniform-8, sext Yoshida-4-1, offsets | 101 M | 1M × 1M | 9863.2 | 2.8e-02 | [2.5e-06 √]{colour=#6fdc6f} | [2.4e-04 √]{colour=#6fdc6f} | [0.46 √]{colour=#6fdc6f} | [7.5e-04 √]{colour=#6fdc6f} |
| fair::beam | GPU | F64 | quads uniform-8, sext Yoshida-4-1 | 7.84 M | 1M × 10k | 1275.4 | 1.2e-02 | [5.7e-07 √]{colour=#6fdc6f} | [6.4e-08 √]{colour=#6fdc6f} | [-2.65 √]{colour=#6fdc6f} | [8.5e-11 √]{colour=#6fdc6f} |
| SLIPSTREAM | GPU | F32 | order-6, 4 kicks, bends 8 † | 9.02 M | 105k × 10k | 116.9 | 2.75 | [5.8e-04 ×]{colour=#ff6b6b} | [6.3e-02 ×]{colour=#ff6b6b} | [1.02 ×]{colour=#ff6b6b} | [8.1e-01 ×]{colour=#ff6b6b} |
| SLIPSTREAM | GPU | F64 | order-6, 4 kicks, bends 8 † | 437 k | 6k × 10k | 137.3 | 2.76 | [5.7e-04 ×]{colour=#ff6b6b} | [5.4e-02 ×]{colour=#ff6b6b} | [1.02 ×]{colour=#ff6b6b} | [7.0e-01 ×]{colour=#ff6b6b} |
| Xsuite | GPU | F64 | Yoshida-6-4 | 24.4 k | 1k × 10k | 409.1 | 0.52 | [3.3e-06 √]{colour=#6fdc6f} | [5.8e-08 √]{colour=#6fdc6f} | [-2.72 √]{colour=#6fdc6f} | [6.5e-11 √]{colour=#6fdc6f} |
| Elegant | GPU | F64 | order-6, 8 kicks, bends 16 ‡ | 4 k | 1k × 10k | 2498.6 | ≈ 0 § | [1.5e-05 ×]{colour=#ff6b6b} | [2.6e-08 √]{colour=#6fdc6f} | [-2.58 √]{colour=#6fdc6f} | [4.1e-11 √]{colour=#6fdc6f} |
:::

:::cpu {striped size=70%}
| code                    | HW | prec. | setting                                                         |    p-t/s | timed N × turns | run [s] | init [s] | \|ΔQ\| 99 % | drift 90 % | growth | Brouwer 1e5 |
| :--- | :--- | :--- | :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| fair::beam | CPU | F32 | quads uniform-8, sext Yoshida-4-1 | 140 k | 1.4k × 10k | 100.3 | 3.7e-03 | [2.8e-06 √]{colour=#6fdc6f} | [2.4e-04 √]{colour=#6fdc6f} | [0.54 √]{colour=#6fdc6f} | [9.3e-04 √]{colour=#6fdc6f} |
| fair::beam | CPU | F64 | quads uniform-8, sext Yoshida-4-1 | 109 k | 1.09k × 10k | 99.8 | 3.9e-03 | [5.7e-07 √]{colour=#6fdc6f} | [6.4e-08 √]{colour=#6fdc6f} | [-2.65 √]{colour=#6fdc6f} | [8.5e-11 √]{colour=#6fdc6f} |
| Xsuite | CPU | F64 | Yoshida-6-8 | 4 k | 39 × 10k | 97.5 | 0.24 | [5.8e-08 √]{colour=#6fdc6f} | [5.8e-08 √]{colour=#6fdc6f} | [-2.64 √]{colour=#6fdc6f} | [7.8e-11 √]{colour=#6fdc6f} |
| SLIPSTREAM | CPU | F32 | order-6, 4 kicks, bends 8 † | 5.68 k | 850 × 10k | 1497.1 | 0.15 | [6.2e-04 ×]{colour=#ff6b6b} | [6.3e-02 ×]{colour=#ff6b6b} | [1.02 ×]{colour=#ff6b6b} | [8.1e-01 ×]{colour=#ff6b6b} |
| SLIPSTREAM | CPU | F64 | order-6, 4 kicks, bends 8 † | 2.92 k | 375 × 10k | 1286.3 | 0.13 | [5.7e-04 ×]{colour=#ff6b6b} | [5.4e-02 ×]{colour=#ff6b6b} | [1.02 ×]{colour=#ff6b6b} | [7.0e-01 ×]{colour=#ff6b6b} |
| Elegant | CPU | F64 | order-6, 8 kicks, bends 16 | 2.76 k | 27 × 10k | 97.9 | 3.8e-03 | [1.5e-05 ×]{colour=#ff6b6b} | [2.6e-08 √]{colour=#6fdc6f} | [-2.58 √]{colour=#6fdc6f} | [4.2e-11 √]{colour=#6fdc6f} |
| PTC | CPU | F64 | exact, 1 step | 12.3 k | 102 × 10k | 82.9 | 9.8e-03 | [7.6e-04 ×]{colour=#ff6b6b} | [5.5e-08 √]{colour=#6fdc6f} | [-2.74 √]{colour=#6fdc6f} | [5.8e-11 √]{colour=#6fdc6f} |
:::

:::foot {size=60%}
[All codes ≥ 10 k turns; particle numbers differ per code (column ‘timed N × turns’): codes with a fixed per-turn cost (Xsuite ~14 ms per turn on the GPU) gain throughput with more particles. SLIPSTREAM's long rows include its first-call compile (understated by up to ~10 %). Re-measurement with 10 × more particles pending.]{colour=#bbbbbb}
:::

:::note {size=75%}
**beam: 8192 turns: n = 165; Lyapunov 1/λ ≥ 1.5e3 turns;**<br>**N_pred F32 / F64 / model ≥ 2.5 / ≥ 5.5 / ≥ 1.4 × 1e4 turns**
:::


# **Thank You!**<br>Team Meeting at Mont St. Michel, near Rennes {#team master=slate}

:::place
map: 0.0400 0.1444 0.3594 0.7222
photo: 0.4181 0.1444 0.5419 0.7222
:::

:::photo {fit}
![the Beam-Based Feedback team at Mont-Saint-Michel](media/rennes-team-mont-saint-michel.jpg)
:::

:::map {notes=off fit}
![the trip on a map: Darmstadt, Rennes and Geneva, with Mont-Saint-Michel marked on the coast north of Rennes](media/travel-map-mont-saint-michel.webp)
:::
