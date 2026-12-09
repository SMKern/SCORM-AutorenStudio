# SCORM-AutorenStudio

[![Latest release](https://img.shields.io/github/v/release/SMKern/SCORM-AutorenStudio?label=Version&color=4f46e5)](https://github.com/SMKern/SCORM-AutorenStudio/releases/latest)
[![License: EUPL 1.2](https://img.shields.io/badge/License-EUPL%201.2-4f46e5)](LICENSE)
[![Downloads](https://img.shields.io/github/downloads/SMKern/SCORM-AutorenStudio/total?label=Downloads&color=7c3aed)](https://github.com/SMKern/SCORM-AutorenStudio/releases)
[![README auf Deutsch](https://img.shields.io/badge/README-Deutsch-555555)](README.md)

**Create e-learning courses and exercises for Moodle – no coding, no installation, no internet connection** (exception: embedded YouTube videos, see [Privacy](#privacy)).

[![⬇ Download: SCORM-AutorenStudio](https://img.shields.io/badge/%E2%AC%87%20Download-SCORM--AutorenStudio-4f46e5?style=for-the-badge)](https://github.com/SMKern/SCORM-AutorenStudio/releases/latest/download/SCORM-AutorenStudio.html)
&nbsp;
[![⬇ Download: Lite edition](https://img.shields.io/badge/%E2%AC%87%20Download-Lite%20edition-7c3aed?style=for-the-badge)](https://github.com/SMKern/SCORM-AutorenStudio/releases/latest/download/SCORM-AutorenStudio-Lite.html)

Current version: **3.67.1** · free of charge · a single HTML file (about 4.5 MB)<br>
Direct links: [SCORM-AutorenStudio.html](https://github.com/SMKern/SCORM-AutorenStudio/releases/latest/download/SCORM-AutorenStudio.html) · [SCORM-AutorenStudio-Lite.html](https://github.com/SMKern/SCORM-AutorenStudio/releases/latest/download/SCORM-AutorenStudio-Lite.html) · [everything as ZIP](https://github.com/SMKern/SCORM-AutorenStudio/releases/latest/download/SCORM-AutorenStudio-komplett.zip) · [all versions, manual and checksums](https://github.com/SMKern/SCORM-AutorenStudio/releases)

> **Please note:** the user interface and the manual are in **German**. The courses you create can be in any language.

SCORM-AutorenStudio is an authoring tool packed into one HTML file. Double-click it and it runs in your browser (Google Chrome or Microsoft Edge), straight from your computer. It produces SCORM 1.2 learning packages that you upload to Moodle.

## Who is it for?

Anyone who wants to build their own e-learning courses without programming and without a subscription: **teachers, trainers, educational institutions, public authorities and companies.** It is free of charge – including professional and commercial use – and works without any cloud service: your content stays on your computer.

## See it in 48 seconds

![SCORM-AutorenStudio in pictures](Bilder/SCORM-AutorenStudio-Vorstellung.gif)

**With music:** [download the video (MP4, 48 seconds)](Bilder/SCORM-AutorenStudio-Vorstellung.mp4?raw=true).

## Getting started

1. **Download:** click **⬇ Download: SCORM-AutorenStudio** above and save the file, e.g. in your *Documents* folder.
2. **Open:** double-click `SCORM-AutorenStudio.html`. It opens in Chrome or Edge. If another browser starts: right-click the file → *Open with* → Chrome or Edge.
3. **Manual:** built into the program – **? Hilfe** (help) at the top right, or press F1.

Nothing is installed. The single file contains everything: layouts, manual and everything a learning package needs. There is no account and no sign-in.

**Only want to turn a presentation into a learning package?** Use the simplified **Lite edition** (`SCORM-AutorenStudio-Lite.html`): pages (text and images, also from PowerPoint or PDF) → final test (optional) → save for Moodle. Packages made with Lite can later be edited in the full studio.

## Features

- **Courses** with modules, pages and steps: text, images, video, audio
- **17 question types**, optionally mandatory
- **Interactive building blocks:** tabs, flip cards, image hotspots, process, gallery, before/after, glossary, case scenario, software simulation, free slide with slide library – including your own templates and the layouts of a PowerPoint slide master
- **Free page layout:** drag elements, place them side by side in columns (stacked automatically on phones); tables with cell colours, merged cells and column widths
- **Final test** with pass mark and certificate of participation
- **Exercises** based on the Leitner system (flash-card box)
- **Import** from PowerPoint, PDF and existing SCORM packages
- **Layouts** that can be swapped, custom layouts via a wizard
- **Points and badges**
- **Tools:** checks, media, search & replace, print view, backups
- **Learning packages** (SCORM 1.2) for Moodle – on desktop with a fixed frame, also for phones and tablets

## System requirements

- a computer running **Windows, macOS or Linux**
- a current version of **Google Chrome** or **Microsoft Edge** – other browsers are not supported
- **no** installation, **no** administrator rights, **no** account, **no** internet connection
- about 5 MB of disk space for the program, plus space for your courses
- for the finished packages: **Moodle**. Other learning platforms supporting SCORM 1.2 have not been tested.

## Privacy

The program runs only on your computer. It does not load anything from the internet and sends no data – no analytics, no sign-in, no fonts or libraries from third-party servers. It only accesses the folder you explicitly allow.

**Only exception: YouTube.** If you embed a video with the **▶ YouTube** button, the browser connects to YouTube (Google) when the video is played – in the studio and in the finished package. The studio uses the privacy-enhanced address `youtube-nocookie.com`. Without a YouTube video there is no internet connection.

**When downloading:** the files are hosted on GitHub, whose privacy policy applies. The developer only sees aggregated numbers that GitHub provides for every project, such as how often a file was downloaded or the project page was viewed – no names, no IP addresses, no data from the program.

## Questions, ideas and bugs

| What | Where |
|---|---|
| ❓ How do I …? | [Discussions – Q&A](https://github.com/SMKern/SCORM-AutorenStudio/discussions/categories/q-a) |
| 💡 Ideas and suggestions | [Discussions – Ideas](https://github.com/SMKern/SCORM-AutorenStudio/discussions/categories/ideas) or [feature request](https://github.com/SMKern/SCORM-AutorenStudio/issues/new?template=funktionswunsch.yml) |
| 🐞 Found a bug | [bug report](https://github.com/SMKern/SCORM-AutorenStudio/issues/new?template=fehlerbericht.yml) |
| 🔒 Security issue | report privately, see [security policy](https://github.com/SMKern/SCORM-AutorenStudio/security/policy) |

English is welcome everywhere. **Get notified of new versions:** **Watch** → **Custom** → **Releases** at the top of this page (GitHub account required).

## Verify your download

Every [release](https://github.com/SMKern/SCORM-AutorenStudio/releases) ships a `SHA256SUMS.txt` file. On Windows: `Get-FileHash .\SCORM-AutorenStudio.html -Algorithm SHA256` (PowerShell); on Linux/macOS: `sha256sum -c SHA256SUMS.txt`.

## Free software (open source)

Copyright (c) 2026 Sven-Michael Kern · licensed under the **EUPL, version 1.2 or later** (European Union Public Licence).

- You may use, share and modify the program free of charge.
- Anyone who distributes it – modified or not – must include the licence and the source code, so it stays free for everyone.
- **Learning packages you create with the program belong to you.** No licence obligations apply to them (see `LIZENZ-HINWEISE.txt`, section 2).
- The program is provided without warranty.

The licence is included in two official, equally valid language versions: [`LICENSE`](LICENSE) (English) and [`LIZENZ.txt`](LIZENZ.txt) (German). Authorship, included third-party software and further notes are in [`LIZENZ-HINWEISE.txt`](LIZENZ-HINWEISE.txt) (German).

## Source code

`SCORM-AutorenStudio.html` is both the program and its readable source: HTML, CSS and JavaScript in one file, with comments (in German). The embedded components – layouts, course player, Leitner test, question engine, manuals – are available in readable form in the [`Quellen`](Quellen) folder, together with the build script (`Quellen\werkzeuge\bauen.ps1`, Windows PowerShell).

## About

Developed by Sven-Michael Kern. More about the project on **[AI VERISONDA](https://aiverisonda.com/2026/11/17/scorm-autorenstudio/)** (German).

## How it was made (artificial intelligence)

This program was developed by Sven-Michael Kern with the help of artificial intelligence (Claude, Anthropic). The program itself contains no artificial intelligence and uses no AI services.
