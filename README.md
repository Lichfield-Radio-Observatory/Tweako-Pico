# Tweako Pico

**Muon data analysis software for the UKRAA PicoMuon and CosmicWatch cosmic-ray detectors.**

Part of the [Lichfield Radio Observatory](https://github.com/Lichfield-Radio-Observatory) software collection.
Author: Andrew Thornett · Website: [astronomy.me.uk](https://astronomy.me.uk) · Contact: **contact@astronomy.me.uk**

Current version: **V4.6 BETA (28 December 2026)** · Platform: **Windows 10 and Windows 11**

---

## ⚠️ BETA software – disclaimer

Tweako Pico is amateur-produced software and is kept permanently in beta. It comes with **no guarantees of any kind**: no guarantee that it works correctly or that its results are right, and no guarantee of security. The author accepts **no liability for any damage or loss**, however caused, from using it. **Use it at your own risk.**

Please report any problems you find to **contact@astronomy.me.uk**.

## If you used V3.9 or earlier: some results were wrong

Please repeat these with V4.6:

- **Attenuation length** (V3.4 to V3.9): heights in metres were taken as feet. For one flight V3.9 gave 98 g/cm² where V4.6 gives 179 ± 2.
- **Pressure effect** (barometric coefficient): minutes with no counts were left out, and the time in which the detector was busy with earlier flashes was not allowed for. For one five-day recording of a hot detector, the version before the correction (V4.1) gave +3.2 % per hPa, and V4.6 gives −0.22 ± 0.08.
- **Rates of coincidences**: they were a little too low, by about a tenth when a plate is very busy.

## New since V3.9

- **V4.6**: the graph of January 2026 (Figure 12 of the manual, also in the program) named the wrong place at its left axis. The PicoMuon was at Lichfield Radio Observatory, and the axis now says so. The curves and all results are those of V4.5.
- **V4.5**: examples, photo captions, the manual's pictures of flights and the example talk use neutral names for the flights, without days or times. All results are those of V4.4.
- **V4.4**: one sentence of the tour film reworded. All results are those of V4.3.
- **V4.3, Weather and muons** (Analyse menu): load the files of your weather station (CSV, text or Excel) or download the weather of any place, and compare it with the muon counts: size of each effect, shifts in time, how often chance would do as well. Two practice files with known effects are in `Samples`. Not yet tried: old Excel files (.xls) and the original files of a real weather station. Reports are welcome.
- **V4.2**: the time in which the detector was busy is allowed for.
- **V4.1, Make a film**: a narrated film of the program or of your recording.
- **V4.0**: corrected attenuation length and pressure fit.

## Licence

Copyright © 2026 Andrew Thornett.

Tweako Pico is free software: you can redistribute it and/or modify it under the terms of the **GNU Affero General Public License, version 3 (AGPL-3.0)**, as published by the Free Software Foundation. It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. The full licence is in [LICENSE](LICENSE).

## What it does

Tweako Pico reads the data files of the UKRAA PicoMuon detector (SD card, Raspberry Pi and PC logger files) and, from V3.8, of the CosmicWatch Desktop Muon Detector (V3.9 adds a CosmicWatch help page and presentation slides explaining the detector and coincidence mode, which needs two detectors), and turns them into charts, statistics and reports.

| Area | Features |
| --- | --- |
| Data sets | Up to 100 data sets, each with its own time window; duplicate, rename, recolour; combine files; archives for a whole year of data |
| Statistics | Seven methods for comparing data sets (Welch t-test, exact Poisson, likelihood ratio, Mann-Whitney, Bayesian, block bootstrap, z-test) |
| Analysis | Flight phases, pressure and temperature, weather files and weather downloads compared with the counts, neutron-monitor data, flight tracks and altitude, geomagnetic latitude, pulse heights, time series and FFT, data quality |
| Views | Zoom on every chart; 3D and 4D views |
| Output | Reports, posters, draft presentations and draft papers (HTML, Word, RTF, PowerPoint, PDF), narrated films (MP4) |

Details are in the user manual (Word and PDF), which is in the download and also opens from the program's Help menu.

## Download and install (Windows 10 / 11)

Download this repository (green **Code** button > **Download ZIP**) and unzip it anywhere, for example into Documents.

**Standalone edition**

1. Install Python 3.8 or later from [python.org](https://www.python.org) and tick "Add Python to PATH".
2. In a Command Prompt type `pip install numpy matplotlib` (optional: `pip install pandas tkinterdnd2 pyserial`).
3. Double-click `Standalone\Run Tweako Pico.bat`.

**GNU Radio Companion editions**

1. Install GNU Radio 3.10 for Windows with radioconda.
2. Open `GRC\Tweako_Pico_V4.6.grc` in GNU Radio Companion and press Execute (F6).
3. `GRC_small_blocks\Tweako_Pico_V4.6_small_blocks.grc` is the same program split into 165 labelled blocks, for teaching.

See `README.txt` for more, including installing on a computer with no internet.

## Contents

| Folder or file | What it is |
| --- | --- |
| `Standalone` | Standalone edition (Python program and start-up batch files) |
| `GRC` | GNU Radio Companion edition (the whole program is stored inside the flowgraph) |
| `GRC_small_blocks` | GNU Radio Companion edition in 165 labelled blocks |
| `Samples` | Example archive of three flights, two invented practice files (muons and weather), a presentation preset and an example talk |
| `Tweako_Pico_V4.6_Manual.docx` / `.pdf` | User manual |
| `README.txt` | Installation notes and version history |
| `LICENSE` | GNU AGPL-3.0 |

## Development history and acknowledgements

Tweako Pico was started by Andrew Thornett in November 2026 to analyse his UKRAA PicoMuon recordings. The first version was prompted by PicoMuon Explorer, a Java program by John E. G. Savage. It was written from scratch in Python: no code from PicoMuon Explorer or from any other program is included. Ideas were also taken from the UKRAA PicoMuon Raspberry Pi software, PHcz 'observatory', bivvend 'pico_muon', CosmicWatch (MIT), the QuarkNet Cosmic Ray e-Lab (Fermilab), muonic (DESY), picoCosmo (KIT) and SAPPHiRE (HiSPARC/Nikhef). The film maker uses NumPy, Pillow, the voices of Windows and, if installed, FFmpeg. Data services: Open-Meteo (CC BY 4.0), NMDB and the OpenSky Network. See section 14 of the manual.
