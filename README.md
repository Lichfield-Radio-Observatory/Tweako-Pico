# Tweako Pico

**Muon data analysis software for the UKRAA PicoMuon and CosmicWatch cosmic-ray detectors.**

Part of the [Lichfield Radio Observatory](https://github.com/Lichfield-Radio-Observatory) software collection.
Author: Andrew Thornett · Website: [astronomy.me.uk](https://astronomy.me.uk) · Contact: **contact@astronomy.me.uk**

Current version: **V3.9 BETA (9 December 2026)** · Platform: **Windows 10 and Windows 11**

---

## ⚠️ BETA software – disclaimer

Tweako Pico is amateur-produced software and is kept permanently in beta. It comes with **no guarantees of any kind**: no guarantee that it works correctly or that its results are right, and no guarantee of security. The author accepts **no liability for any damage or loss**, however caused, from using it. **Use it at your own risk.**

Please report any problems you find to **contact@astronomy.me.uk**.

## Licence

Copyright © 2026 Andrew Thornett.

Tweako Pico is free software: you can redistribute it and/or modify it under the terms of the **GNU Affero General Public License, version 3 (AGPL-3.0)**, as published by the Free Software Foundation. It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. The full licence is in [LICENSE](LICENSE).

## What it does

Tweako Pico reads the data files of the UKRAA PicoMuon detector (SD card, Raspberry Pi and PC logger files) and, from V3.8, of the CosmicWatch Desktop Muon Detector (V3.9 adds a CosmicWatch help page and presentation slides explaining the detector and coincidence mode, which needs two detectors), and turns them into charts, statistics and reports.

| Area | Features |
| --- | --- |
| Data sets | Up to 100 data sets, each with its own time window; duplicate, rename, recolour; combine files; archives for a whole year of data |
| Statistics | Seven methods for comparing data sets (Welch t-test, exact Poisson, likelihood ratio, Mann-Whitney, Bayesian, block bootstrap, z-test) |
| Analysis | Flight phases, pressure and temperature, weather and neutron-monitor data, flight tracks and altitude, geomagnetic latitude, pulse heights, time series and FFT, data quality |
| Views | Zoom on every chart; 3D and 4D views |
| Output | Reports, posters, draft presentations and draft papers (HTML, Word, RTF, PowerPoint, PDF) |

Details are in the user manual (Word and PDF), which is in the download and also opens from the program's Help menu.

## Download and install (Windows 10 / 11)

Download this repository (green **Code** button > **Download ZIP**) and unzip it anywhere, for example into Documents.

**Standalone edition**

1. Install Python 3.8 or later from [python.org](https://www.python.org) and tick "Add Python to PATH".
2. In a Command Prompt type `pip install numpy matplotlib` (optional: `pip install pandas tkinterdnd2 pyserial`).
3. Double-click `Standalone\Run Tweako Pico.bat`.

**GNU Radio Companion editions**

1. Install GNU Radio 3.10 for Windows with radioconda.
2. Open `GRC\Tweako_Pico_V3.9.grc` in GNU Radio Companion and press Execute (F6).
3. `GRC_small_blocks\Tweako_Pico_V3.9_small_blocks.grc` is the same program split into 146 labelled blocks, for teaching.

See `README.txt` for more, including installing on a computer with no internet.

## Contents

| Folder or file | What it is |
| --- | --- |
| `Standalone` | Standalone edition (Python program and start-up batch files) |
| `GRC` | GNU Radio Companion edition (the whole program is stored inside the flowgraph) |
| `GRC_small_blocks` | GNU Radio Companion edition in 146 labelled blocks |
| `Samples` | Example archive of three flights, a presentation preset and an example talk |
| `Tweako_Pico_V3.9_Manual.docx` / `.pdf` | User manual |
| `README.txt` | Installation notes and version history |
| `LICENSE` | GNU AGPL-3.0 |

## Development history and acknowledgements

Tweako Pico was started by Andrew Thornett in November 2026 to analyse his UKRAA PicoMuon recordings. The first version was prompted by PicoMuon Explorer, a Java program by John E. G. Savage. It was written from scratch in Python: no code from PicoMuon Explorer or from any other program is included. Ideas were also taken from the UKRAA PicoMuon Raspberry Pi software, PHcz 'observatory', bivvend 'pico_muon', CosmicWatch (MIT), the QuarkNet Cosmic Ray e-Lab (Fermilab), muonic (DESY), picoCosmo (KIT) and SAPPHiRE (HiSPARC/Nikhef). Data services: Open-Meteo, NMDB and the OpenSky Network. See section 14 of the manual.
