Tweako Pico V4.6 BETA  (28 December 2026)
A data workbench for muon detectors such as the CosmicWatch and the UKRAA PicoMuon
Author: Andrew Thornett
Copyright (c) 2026 Andrew Thornett.
Free software under the GNU Affero General Public License, version 3
(AGPL-3.0), with NO WARRANTY. The full licence is in LICENSE.txt.

BETA SOFTWARE - DISCLAIMER
  Tweako Pico is amateur-produced software and is kept permanently in
  beta. It comes with no guarantees of any kind: no guarantee that it
  works correctly or that its results are right, and no guarantee of
  security. The author accepts no liability for any damage or loss,
  however caused, from using it. Use it at your own risk. Please report
  any problems you find to contact@astronomy.me.uk (astronomy.me.uk).

PLATFORM
  Designed to run under Windows 10 and Windows 11.

CONTENTS
  GRC\Tweako_Pico_V4.6.grc          GNU Radio Companion edition (the whole
                                    program is stored inside the flowgraph)
  Standalone\Tweako_Pico_V4.6.py    Standalone edition
  GRC_small_blocks\Tweako_Pico_V4.6_small_blocks.grc
                                    GRC edition split into 165 labelled
                                    program blocks, for teaching
  Standalone\Run Tweako Pico.bat    double-click to start the Standalone edition
  Standalone\Make offline install archive.bat
                                    makes a ZIP with Python and every package
                                    for a computer with no internet
  Tweako_Pico_V4.6_Manual.docx      user manual (Word)
  Tweako_Pico_V4.6_Manual.pdf       user manual (PDF)
  Samples\Three flights Oct-Nov 2026.tweako   example archive (3 flights,
                                    every event stored)
  Samples\Muons Fly at Last.tppreset  the built-in "Muons Fly at Last"
                                    presentation preset as a file
  Samples\Muons fly at last - preset example 271226.pptx / .pdf
                                    a talk drafted with that preset from
                                    a copy of the three-flight archive with
                                    neutral names, made-up days and times
  Samples\Practice muons (invented).tweako and
  Samples\Practice weather (invented).csv
                                    for practice with Weather and muons
  LICENSE.txt                       GNU AGPL-3.0

STANDALONE EDITION
  1. Install Python 3.8 or later from python.org (Windows installer) and
     tick "Add Python to PATH".
  2. In a Command Prompt:   pip install numpy matplotlib
     Optional:              pip install pandas tkinterdnd2
  3. Double-click Standalone\Run Tweako Pico.bat. A start-up panel appears
     (the same as in the GRC edition): Open Tweako Pico / Open PicoMuon
     files / Open an archive / Show program folder. Data files or a .tweako
     archive dropped onto the .bat file open straight away.
  Optional: pip install pyserial   (to read the detector's USB port live)

GRC EDITION
  1. Install GNU Radio 3.10 for Windows with radioconda.
  2. Start GNU Radio Companion from the Start menu, open
     GRC\Tweako_Pico_V4.6.grc and press Execute (F6).
  3. Use the buttons: Open Tweako Pico / Open PicoMuon files /
     Open an archive / Show program and log folder. Tweako Pico opens in
     its own window; its program file and log are kept in
     %USERPROFILE%\.tweako_pico

OFFLINE INSTALLATION (no internet on the target computer)
  1. On a computer with the internet, start Tweako Pico and choose
     Tools > Make offline install archive (or double-click
     Standalone\Make offline install archive.bat). Choose the Python
     version and Windows type and click Make the archive.
  2. Copy the ZIP it makes (about 70-120 MB) to the other computer,
     unzip it and double-click "Install Tweako Pico offline.bat".
  3. Start Tweako Pico with Standalone\Start Tweako Pico (offline
     install).bat. Only the weather, neutron-monitor and flight-track
     downloads need the internet.

GRC SMALL BLOCKS EDITION (for teaching)
  Open GRC_small_blocks\Tweako_Pico_V4.6_small_blocks.grc in GNU Radio
  Companion. Every Embedded Python Block holds one numbered part of the
  program (its name and the note under it say what it does); double-click
  a block and choose Open in Editor to read the code. Start with
  b000_read_me_first. The solid lines carry the program from block to
  block to the Program assembler. Execute (F6) runs it exactly like the
  normal GRC edition.

WHAT IT DOES (details in the manual)
  * Reads UKRAA PicoMuon files (SD card, Raspberry Pi and PC loggers) and,
    from V3.8, CosmicWatch Desktop Muon Detector files.
  * Up to 100 data sets (the list grows automatically from 15 rows as
    files are opened), each with its own time window; duplicate, rename,
    recolour.
  * Summary and Distribution tabs; time window editor.
  * Combine data sets or files into one data set (gaps left out).
  * Tweako Pico archives (.tweako) for very large data such as a year of
    recordings: open as one data set or one per file; one-sheet minute
    table export with a source-file column.
  * Statistics menu: Welch t-test (default), exact Poisson test,
    likelihood-ratio test, Mann-Whitney rank test, Bayesian, block
    bootstrap, z-test - used by the Significance window, the Comparison
    table, the Analyse window and the reports.
  * Pulse-height spectra, top-vs-bottom maps, 3D and 4D views (time as the
    4th dimension), synthetic data maker.
  * Analyse: flight phases, rates and confidence, pressure and temperature,
    singles vs coincidences, flight track and altitude, showers and timing,
    ADC spectra, periodicity and stability, data quality.
  * Reports and draft papers for the SARA journal "Radio Astronomy"
    (HTML, Word, RTF); posters; draft presentations with presets (PowerPoint,
    LibreOffice / OpenOffice, PDF, web, Word / Writer / RTF handouts).

DEVELOPMENT HISTORY AND ACKNOWLEDGEMENTS
  Tweako Pico was started by Andrew Thornett in November 2026 to analyse
  his UKRAA PicoMuon recordings. The first version was prompted by
  PicoMuon Explorer, a Java program by John E. G. Savage, and set out to
  provide similar features in Python. It was written from scratch: the
  source code of PicoMuon Explorer was not opened, read or decompiled
  during development, and none of it is included. From V1.6 the program
  was redesigned independently and has gained many functions of its own.
  V2.0 adds features based on ideas from: PicoMuon Explorer (J. E. G.
  Savage); the UKRAA PicoMuon Raspberry Pi software; PHcz 'observatory';
  bivvend 'pico_muon'; CosmicWatch (MIT); QuarkNet Cosmic Ray e-Lab
  (Fermilab); muonic (DESY); picoCosmo (KIT); SAPPHiRE (HiSPARC/Nikhef).
  No code from any of them is included. Data services: Open-Meteo,
  NMDB (Oulu neutron monitor), OpenSky Network.
  The analyses follow published methods - see section 14 of the manual.

NEW IN V4.6 (details in the version history of the manual)
  The graph of January 2026 (Weather & neutron monitor, Figure 12 of the
  manual) named the wrong place at its left axis. The PicoMuon was at
  Lichfield Radio Observatory, and the axis now says so. The curves are the
  same.
  Nothing else has changed: all results are those of V4.5.

NEW IN V4.5 (details in the version history of the manual)
  Examples, photo captions, the pictures of the manual and the sample talk use
  neutral names for the flights (Flight 1 to Flight 6), without days or times.
  The sample talk was made again with this version.
  Nothing else has changed: all results are those of V4.4.

NEW IN V4.4 (details in the version history of the manual)
  One sentence of the tour film (Make a film...) is worded differently.
  Nothing else has changed: all results are those of V4.3.

NEW IN V4.3 (details in section 12s of the manual)
  Weather and muons (Analyse menu): compares the counts with the weather.
  * Load the files of a weather station, one or many: CSV, text or Excel,
    with any usual headings, dates and units. Or type a latitude and a
    longitude and press Download weather (Open-Meteo; needs the internet).
  * Pressure, temperature, humidity, dew point, wind, cloud, rain, sunlight
    and more, and from the download also the temperature 5.5 and 16 km up
    and the height of the 100 hPa level.
  * Four pictures: through time; one against the other with bands and a fit;
    shifts in time (which comes first?); everything with everything.
  * A table with the size of every effect, by itself and with the pressure
    allowed for, and how often chance would do as well.
  * The effect of the pressure, the daily rhythm and slow changes can be
    taken away. Steps of 1, 3, 6 or 12 hours or 1 day.
  * Compares the clocks: if the pressure at the detector fits the weather
    better with a shift, the window says which number to type.
  * Practice files in Samples: 60 invented days with known effects.
  * The analysis report has a table and a picture of the weather, if weather
    is loaded.
  * Weather & neutron monitor reads the same kinds of files. Slides and
    acknowledgements now name your own weather file; before, they always
    said Open-Meteo.
  * GRC small blocks edition: now 165 blocks. The new ones are 63 to 72.

NEW IN V4.2 (details in section 12r of the manual)
  Corrections to results. After each flash a plate is busy for a short time
  and cannot count. In the heat it can be busy for almost the whole minute.
  V4.0 and V4.1 called such a detector silent. That was wrong.
  * The program now works out for every minute how long the detector was free
    to count, from the detector's own totals of its dead time, and compares
    the counts with that time.
  * Pressure effect: a ground run in summer heat gave +3.22 % per hPa in V4.1,
    which is nonsense. It gives -0.22 +- 0.08 now. The page says in how many
    minutes the detector was too busy to count.
  * Coincidences are lost while either plate is busy. Their dead time and
    corrected rate used the average of the two plates before, and were too low
    (the same ground run: 13.5 a minute before, 14.9 now).
  * Attenuation length: high up the plates are busier, so the rate there was
    a little too low (Flight 1, over the Atlantic: 183 before, 179 +- 2
    g/cm2 now).
  * Time series & FFT: the dead time now shows a busy plate. Before, the
    totals of the two plates were mixed.
  * Outside pressure, neutron monitor and cabin pressure pages: rates are
    counts for each minute of free time.
  * Data quality says when a plate was too busy to count, and how warm it was.
  * Data sets with minute totals only (some archives) do not hold the dead
    time. The program then says that it cannot allow for it.
  * GRC small blocks edition: now 155 blocks. The new one is block 11.

NEW IN V4.1 (details in section 15 of the manual)
  * Make a film... (dark bar at the top of the window, or the Report menu):
    the program makes a narrated film (.mp4) of itself, of the recording that
    is selected in the list, or of both, in a length that you choose, with two
    synthesised voices. The words of the results film are written from the
    measurements each time. Nothing else has changed since V4.0.
  * The film maker needs one more package:   pip install Pillow
    (matplotlib brings it along, so most computers have it already.)
  * The films are made by LRO Film Maker V1.0 by Andrew Thornett, which is
    part of this program. It uses NumPy (BSD licence), Pillow (MIT-CMU
    licence), the voices of Windows, and FFmpeg (LGPL/GPL, ffmpeg.org) if that
    is installed. FFmpeg is not supplied.
  * GRC small blocks edition: now 154 blocks. Blocks 147 to 154 are the film
    maker.

NEW IN V4.0 (details in section 12q of the manual)
  Corrections to results. If you have used an attenuation length from V3.4 to
  V3.9, please work it out again.
  * Attenuation length: V3.4 to V3.9 worked out the air above the aircraft as
    if heights in metres were feet, so the length came out at about half its
    true value (Flight 1: 98 g/cm2 before, 183 +- 2 in V4.0;
    see also V4.2).
  * Flight tracks with the heading altitude_m - the heading Tweako Pico itself
    writes for downloaded tracks - are read as metres, not feet. The Flight
    track tab says which unit was used.
  * Pressure coefficient: every minute is used, also those with no counts
    (Poisson regression). Before, results at low count rates were wrong.
  * A warning when more minutes are empty than chance allows: the
    coefficient then describes the detector, not the air (improved in V4.2).
  * Time series & FFT no longer freezes the program when no data is loaded.
  * The weather page starts at Greenwich until you type the position of your
    detector, which is then remembered.
  * The sample talk of V4.0 to V4.4 was made with an earlier version. Its
    pressure coefficients differ slightly from V4.0's, by less than their
    errors. (V4.5: made again.)

NEW IN V3.9 (details in section 12p of the manual)
  * Written for muon detectors in general - the CosmicWatch Desktop Muon
    Detector and the UKRAA PicoMuon - not the PicoMuon alone.
  * Help > About the CosmicWatch detector (before About the PicoMuon
    detector): what a CosmicWatch is, what one detector counts, and why
    coincidence needs two detectors linked by their cable, with a diagram.
  * Presentations from CosmicWatch data sets explain the CosmicWatch and
    coincidence with two detectors (and how many sets were recorded in
    coincidence mode); the PicoMuon diagram is shown only when PicoMuon
    data sets are used too; the default title names the detectors used.
  * Manual section 1.2 describes the CosmicWatch first, then the PicoMuon.

NEW IN V3.8 (details in section 12o of the manual)
  * CosmicWatch Desktop Muon Detector files are read as well as PicoMuon
    files - open them with + Add files or drag them onto the window:
      - v2 computer logs (import_data.py), with or without the ### heading
        lines, with spaces, tabs or commas, and the older column order
        (SiPM before ADC, no temperature)
      - v2 microSD-card files (no clock times: the start time is taken from
        ddmmyy@HHMM in the file name, else from the file's modified time)
      - v3X files (written from the published layout and tested only with
        made-up files - please report how real v3X files do)
  * Coincidence mode or stand-alone: a CosmicWatch v2 file does not say
    how it was recorded. Tweako Pico decides from the file name
    (coincidence / slave / single / stand-alone) or else from the count
    rate (below 0.45 events per second = coincidence mode). Coincidence
    recordings go in the Coincidence channel; stand-alone or master
    recordings go in the Top detector channel. To check or change it:
    Data > CosmicWatch recording type of selected set.
  * The original file is never changed: a copy in the PicoMuon layout is
    kept in %USERPROFILE%\.tweako_pico\cache and read from there.
  * Every tool works on CosmicWatch data sets, and they can be compared,
    combined and archived with PicoMuon data sets. Reports, draft papers
    and presentations add a note for the author when a data set came from
    a CosmicWatch (their wording was written for the PicoMuon).
  * Analyse > Data quality: empty minutes and waits longer than 60 s are
    compared with the number expected by chance at the count rate, and
    only flagged when there are clearly more (PicoMuon files as well).
  * Problem reports: contact@astronomy.me.uk
  * GRC small blocks edition: now 146 blocks (block 6 reads CosmicWatch
    files).
  * Tested on 13 CosmicWatch recordings (Dec 2023 - Apr 2025); two
    PicoMuon files read identically by V3.7 and V3.8. The GNU Radio
    editions were checked by running their blocks outside GNU Radio (the
    program they assemble is identical to the Standalone program); they
    have not yet been run in GNU Radio Companion itself.

NEW IN V3.7 (details in sections 9.1 and 12n of the manual)
  * Flightradar24 KML files are read as well as their CSV files
    (FlightAware KML as before).
  * A flight-track file given to "+ Add files", dropped on the window,
    or given to "Load my weather CSV..." by mistake is recognised and
    attached as the flight track - to every data set of the same flight
    when the flight number (e.g. BA1234) is in both file names - with the
    clock offset set by Auto-align.
  * A track file that cannot be read says which headings it found.
  * The window title shows the right version again (V3.6 said V3.5).
  * BETA disclaimer: title bar, Help > Disclaimer, About, the GNU Radio
    control panel, this README and the manual's title page.
  * GRC small blocks edition: now 145 blocks.

NEW IN V3.6 (details in sections 3.4 and 12m of the manual)
  * V3.5 with the chart zoom corrected after testing on a Windows PC:
      - Home and double-click now go back to the whole chart
      - charts with a logarithmic scale (the main Summary chart) show
        plain numbers (160, 180, 200 ...) when the range is narrow
      - the FFT chart keeps its period labels when zoomed

NEW IN V3.5 (details in sections 3.4 and 12l of the manual)
  * Zoom on every chart in Tweako Pico:
      scroll wheel   zoom in/out around the pointer
                     (Shift = across only, Ctrl = up-down only)
      left-drag      zoom to a box (in the Time window, where left-drag
                     picks the window, use the wheel)
      right-drag     pan
      double-click   back to the whole chart
  * The Analyse window and the main window's Summary chart now have the
    zoom toolbar (Home, Back, Forward, pan, box zoom, save) like the
    other windows; mouse zooms join its Back/Forward history.
  * GRC small blocks edition: now 144 blocks (blocks 2-3 are the zoom).

NEW IN V3.4 (details in sections 9.4 and 12k of the manual)
  * Tools > Flight altitude against cabin pressure (toolbar: "Altitude
    vs cabin..."; also a button in Analyse > Flight track / altitude):
    the flight track's altitude against the PicoMuon's own (cabin)
    pressure, minute by minute, with statistics on how well pressure
    works as a proxy for altitude:
      - correlation (Pearson and Spearman), whole flight and climb/descent
      - the cabin pressurisation schedule (cabin ft per 1000 ft, the
        altitude where the cabin is held, and that cabin altitude)
      - proxy accuracy in feet below that altitude
      - cruise levels: can the cabin tell them apart?
      - timing: lag between track and cabin, with a button to correct
        the clock offset
      - which explains the count rate better: aircraft altitude or cabin
        pressure (R2, attenuation length, counting-noise limit)
  * Save every minute (both altitudes, cabin and outside pressure,
    counts) as CSV.
  * GRC small blocks edition: now 142 blocks (blocks 90-94 are new).

NEW IN V3.3 (details in sections 9.3 and 12j of the manual)
  * Geomagnetic latitude: "Curve shape: Shared by all flight levels"
    (the default) fits one curve shape to all the flight levels, each
    with its own scale factor - a level covering only a few degrees no
    longer gets a wild curve. "Separate for each group" is still there.
  * A group at one place (the ground at an airport) is no longer fitted:
    its mean is shown instead.
  * Level flight is checked against the detector's own cabin pressure,
    and 2 minutes are left out at each end of a level; a warning appears
    when the track and detector clocks look out of step.

NEW IN V3.2 (details in sections 9.3 and 12i of the manual)
  * Tools > Rate against geomagnetic latitude (toolbar: "Geomagnetic
    latitude..."): count rate against geomagnetic latitude, geomagnetic
    longitude, geographic latitude or cutoff rigidity, for one or more
    flights, grouped by flight level (FL300, FL340 ...) and airport
    (Gnd SIN, Gnd LHR), with a curve through each group - the chart
    from John Savage's PicoMuon altitude analysis.
  * Thirteen equations fitted to every group - symmetric quadratic (the
    default), free quadratic, cubic, quartics, V shape, and cutoff-
    rigidity laws including the Dorman function - and ranked by QAIC,
    BIC and cross-validation, so a more complex equation is preferred
    only when the data really support it.
  * Geomagnetic coordinates from the IGRF-14 dipole for the flight date.
  * Save points as CSV (time, position, altitude, geomagnetic
    coordinates, cutoff, rate).
  * GRC small blocks edition: now 136 blocks (blocks 81-88 are the new
    window).

NEW IN V3.1 (details in sections 9.1, 9.2 and 12h of the manual)
  * Analyse > Weather & neutron monitor: new button "Load neutron-monitor
    file..." reads neutron-monitor data saved on your computer - an ASCII
    file from nmdb.eu, a copy from Tweako Pico's cache folder, or any CSV
    with a UTC date-time column and a count-rate column. No internet
    needed, and any station can be used.
  * Manual: new section 9.1 "Flight data step by step" (track file
    formats, clock offset and Auto-align, naming flight files, the phase
    buttons, cabin pressure) and 9.2 "Neutron-monitor data" (all the
    stations, downloading and loading files).
  * Manual: corrected the version-history entries for V2.8 to V3.0.
  * GRC small blocks edition: now 128 blocks (block 58 reads
    neutron-monitor files); the top row of blocks no longer overlaps.

NEW IN V3.0 (details in section 12g of the manual)
  * Both GNU Radio editions show the flow of data with solid lines: every
    Python block is a GNU Radio block with byte-stream ports, joined by
    ordinary stream connections that carry the program itself.
  * GRC_small_blocks edition: block 0 (READ ME FIRST) sends a manifest ->
    blocks 1 to 127 each add their own numbered piece of the program and
    pass the rest on -> the Program assembler puts the pieces in order,
    checks none is missing, writes the program and starts it when a
    panel button is pressed.
  * GRC edition: Program store (compressed program) -> Unpack -> Program
    assembler.
  * GNU Radio variables tp_version and tp_folder set the program's file
    name and folder (parameters of the Program assembler).
  * The control panel is a snippet (GUI code, which cannot have ports).
  * Fix: V2.9 still showed "V2.8" in its title bar.

NEW IN V2.9
  * Every chart's y-axis now starts at the lowest value plotted instead of
    at zero, so there is no empty band under the data (e.g. counts that
    never fall below 150 per minute are drawn from 150 upwards). Bar
    charts and histograms still start at zero so bar heights compare
    fairly; the square top-versus-bottom pulse-height map keeps 0-1024.

NEW IN V2.8
  * Time series and FFT: the spectrum's period axis is labelled in
    ordinary units (2 min, 5 min, 1 h, 1 day, 1 week ...) for recordings
    of any length, the frequency axis says how often each value repeats,
    and the chart has a title. The axis title gives the shortest period
    (twice the step) and the longest (the whole recording).

NEW IN V2.7
  * Fix: the Time series and FFT window now shows its charts (in V2.6
    they were hidden behind the findings panel). Errors while drawing are
    now shown in the findings panel instead of being lost.

NEW IN V2.6 (details in section 12f of the manual)
  * Tools > Time series and FFT (and the "Time series & FFT..." toolbar
    button): any value in a data file against time - counts of each
    channel, coincidence fraction, pulse heights, temperature, pressure,
    dead time - in steps of 1 second to 3 hours, with its Fast Fourier
    Transform (power spectrum).
  * Lists in plain words anything that stands out from random noise:
    peaks with their period, size and false-alarm chance; nearby
    well-known periods (27 days, 1 day, 12 h, 8 h, 1 h, 1 minute);
    harmonics; periods shared with temperature or pressure; how closely
    the value follows temperature and pressure (e.g. the barometric
    coefficient); the kind of noise; scatter compared with Poisson; and
    cautions for flights and for periods with fewer than 3 cycles.
  * Option to remove slow changes (flight profile, weather) first, and a
    Hann window. Saves the spectrum and the series as CSV.
  * GRC_small_blocks edition: 125 program blocks (6 new for the FFT).

NEW IN V2.5 (details in section 12e of the manual)
  * The user manual opens from inside the program: Help > User manual
    (PDF) and Help > User manual in Word (.docx), and a User manual
    button on the start-up panel and on both GRC control panels.
  * Tweako Pico looks for the manual next to the program (this download
    folder). If it is not there - the program copied on its own, a GRC
    file kept elsewhere, an offline install made from the GRC edition -
    it opens a PDF copy of the manual stored inside the program (pictures
    at lower resolution), so the manual is always available.
  * The manual has a filled-in Contents (every section with its page
    number) and an alphabetical Index; in Word both are clickable links.
  * GRC_small_blocks edition: 119 blocks (9 more hold the manual).

NEW IN V2.4 (details in section 12d of the manual)
  * Toolbar buttons renamed "Draft presentation..." and "Draft poster...";
    the Report window has the same two buttons.
  * Tools > Make offline install archive (also on the start-up panel, and
    Standalone\Make offline install archive.bat): downloads the Python
    installer for Windows and every package Tweako Pico uses (numpy,
    matplotlib, pandas, tkinterdnd2, pyserial and all they depend on) and
    puts them in one ZIP with the program. On a computer with no internet,
    unzip it and double-click "Install Tweako Pico offline.bat" - nothing
    more is downloaded. Tested on 19 Nov 2026: Python 3.12.9, 14 package
    files, about 71 MB.
  * GRC_small_blocks edition: the same program split into 110 numbered
    Python Module blocks (about 130 lines each, pictures one per block),
    each named and labelled with what it does and grouped in 19 columns
    (start-up, reading files, analysis maths, charts, ... main window).
    Block b000_read_me_first lists them all; tp_launcher joins them in
    number order and starts the program. For showing how the flowgraph
    and program work, e.g. at a GNU Radio group meeting.

NEW IN V2.3
  * Presentation… and Poster… buttons on the toolbar (renamed in V2.4), next to Report…
    and Draft paper…, so draft presentations are easy to find in both
    editions. The Report window also has "Draft a presentation
    instead…" and "Poster…" buttons. (Both were already in the Report
    menu on the menu bar.)

NEW IN V2.2 (details in section 12c of the manual)
  * Where is it? The Draft presentation… button on the toolbar,
    or Report > Draft presentation, with presets. (Draft
    presentations were added in V2.1; this version adds presets.)
  * Presentation presets: a preset sets which slides are made and in what
    order, the title, subtitle, presenters, meeting, footer, colours,
    fixed conclusions and thanks, slides of your own, how many data sets
    get detailed slides, speaker notes and the formats to save.
  * Built-in presets: Standard (every section, as in V2.1); Muons Fly at
    Last - flight talk (made from the 18 November 2026 presentation);
    Short talk; Club night / beginners; Flight experiment - full.
  * Save as preset, Delete, Export / Import (.tppreset files to share with
    other Tweako Pico users), and Make from a presentation file: reads a
    PowerPoint (.pptx / .ppsx) or Impress (.odp) talk, for example one you
    drafted and then edited, and makes a preset from it. Slides Tweako Pico
    knows become sections; slides you added by hand are kept as "My own
    slides".
  * Fields filled in automatically: {n_sets_words} (e.g. "three"),
    {n_sets}, {month_range}, {first_date}, {last_date}, {today}, {title}.
  * New slides: Outline; Flights at a glance (ground and cruise rates and
    their ratio for every flight); My own slides. New option: flight
    conclusions (cruise rate as a multiple of the ground rate).
  * Five colour schemes, or the colours of an imported presentation.
  * Suggested file name now uses the talk title and the date as DDMMYY.

NEW IN V2.1 (details in section 12b of the manual)
  * Report > Draft presentation: a slide show drafted from the analysis,
    saved as PowerPoint (.pptx, .ppsx), LibreOffice / OpenOffice Impress
    (.odp), PDF, a web slide show, PNG pictures, and Word (.docx),
    Writer (.odt) and Rich Text (.rtf) handouts, with speaker notes.
  * A photo of the PicoMuon on the start-up panel (both editions), and
    Help > About the PicoMuon detector: a diagram of how it works, photos
    of the detector, and example results (a Forbush decrease seen with
    the Oulu neutron monitor; the 2026 altitude experiment). The diagram
    and photo also appear in drafted presentations and the manual.
  * Fixed: the timing analysis could stop V2.0 reports and papers.
  * SD-card and Raspberry Pi / PC logger files can be opened side by side
    and combined; where they hold the same run, each minute (Combine data
    sets) or each detector event (Combine many files into one CSV file) is
    counted once, even if the two clocks differ.
  * Stuck time stamps are repaired file by file, so good and stuck files
    can be combined or joined together; good files are left unchanged.
  * Data > Save > Corrected data file: saves a new PicoMuon CSV file with
    the repaired times (SD-card layout). The original is never changed.

NEW IN V2.0 (details in section 12a of the manual)
  * Start-up panel in the Standalone edition, as in the GRC edition.
  * Reads Raspberry Pi / PC logger files as well as SD-card files.
  * Rebuilds time stamps when the detector's clock was stuck.
  * Downloads outside weather (Open-Meteo) and neutron-monitor data
    (NMDB, Oulu in Finland by default) - Analyse > Weather & neutron monitor.
  * Downloads flight tracks (OpenSky Network; free account needed for
    past flights) and reads FlightAware KML tracks.
  * Moyal fit to pulse heights; muon flux per cm2; angle study;
    two-detector coincidences; live view; guided experiments; posters.
  * Internet access is needed only for the downloads.

VERSION HISTORY
  V4.6  28 Dec 2026  Axis of the neutron-monitor graph names the observatory.
  V4.5  27 Dec 2026  Neutral names in examples, captions, pictures and talk.
  V4.4  26 Dec 2026  One sentence of the tour film reworded; nothing else.
  V4.3  26 Dec 2026  Weather and muons: loads weather files or downloads the
                     weather and compares it with the counts.
  V4.2  26 Dec 2026  Busy time of the detector allowed for: pressure effect,
                     coincidence rate, attenuation length, dead-time chart.
  V4.1  25 Dec 2026  Make a film: narrated films of the program and of a
                     recording.
  V4.0  25 Dec 2026  Attenuation length, tracks in metres and pressure fit
                     corrected; warning of empty minutes; FFT freeze.
  V3.8  9 Dec 2026   CosmicWatch files read; recording type; chance-aware gaps.
  V3.9  9 Dec 2026   Muon detectors in general: About the CosmicWatch; CosmicWatch
                     and coincidence slides in presentations; manual 1.2.
  V3.7  8 Dec 2026   Flightradar24 KML; track files recognised; BETA disclaimer.
  V3.6  29 Nov 2026  Zoom corrected (Home, reset, numbers on log axes).
  V3.5  28 Nov 2026  Zoom and pan on every chart.
  V3.4  28 Nov 2026  Flight altitude against cabin pressure.
  V3.3  27 Nov 2026  Shared curve shape for flight levels; checks.
  V3.2  27 Nov 2026  Rate against geomagnetic latitude; equations compared.
  V3.1  26 Nov 2026  Load neutron-monitor file; manual 9.1 and 9.2.
  V3.0  24 Nov 2026  GRC editions joined by stream connections.
  V2.9  24 Nov 2026  Y-axes start at the lowest value plotted.
  V2.8  24 Nov 2026  FFT axis labelled in minutes, hours, days.
  V2.7  23 Nov 2026  Time series and FFT charts now shown.
  V2.6  23 Nov 2026  See NEW IN V2.6 above.
  V2.5  19 Nov 2026  See NEW IN V2.5 above.
  V2.4  19 Nov 2026  See NEW IN V2.4 above.
  V2.3  19 Nov 2026  Presentation… and Poster… toolbar buttons.
  V2.2  19 Nov 2026  See NEW IN V2.2 above.
  V2.1  18 Nov 2026  See NEW IN V2.1 above.
  V2.0  18 Nov 2026  See NEW IN V2.0 above.
  V1.9  18 Nov 2026  Data-set list grows automatically up to 100 rows;
                     Combine many files into one file (Tweako Pico archive
                     or one PicoMuon CSV); files holding several recordings
                     handled correctly; files without a column-heading line
                     and .txt/.log files accepted.
  V1.8  17 Nov 2026  Every copy's time window shown on the Summary chart
                     and in the time window editor; window times in the
                     Significance table; corrected Significance columns
                     and combined-set charts; cleaner Data quality and
                     Flight phases charts; current GNU Radio Throttle
                     block; development history and acknowledgements.
  V1.7  17 Nov 2026  Combining; archives for very large data; one-sheet
                     minute table; 3D and 4D views; seven statistical
                     methods; GRC and Standalone editions; Word manual.
  V1.6  17 Nov 2026  New main window, charts, colours, wording and outputs.
  V1.5  16 Nov 2026  Licence changed to the GNU AGPL-3.0.
  V1.4  16 Nov 2026  Separate program again (no longer part of RadioScope).
  V1.3  15 Nov 2026  RadioScope edition.
  V1.2  15 Nov 2026  15 data sets, comparison table, Word and RTF reports.
  V1.1  15 Nov 2026  Named Tweako Pico.
