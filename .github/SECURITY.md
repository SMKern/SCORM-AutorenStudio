# Sicherheit

## Unterstützte Versionen

Sicherheitskorrekturen erscheinen immer als **neue Version**. Bitte nutze die neueste Version:
[neueste Version herunterladen](https://github.com/SMKern/SCORM-AutorenStudio/releases/latest).
Ältere Versionen werden nicht nachträglich geändert.

## Sicherheitslücke melden

Bitte melde Sicherheitslücken **nicht** als öffentliches Issue, sondern vertraulich:

1. Auf dieser Seite oben **Security** öffnen und **Report a vulnerability** wählen (vertrauliche Meldung über GitHub).
2. Falls das nicht angeboten wird: über das Kontaktformular der Projektseite [AI VERISONDA](https://aiverisonda.com/2026/11/17/scorm-autorenstudio/).

Hilfreich sind: betroffene Version, Ausgabe (Studio, Lite oder Lernpaket), Browser und eine kurze Beschreibung, wie sich die Lücke nachstellen lässt.
Du bekommst eine Rückmeldung, sobald die Meldung geprüft ist. Die Korrektur erscheint mit der nächsten Version; auf Wunsch wirst du dort genannt.

## Echtheit der Dateien prüfen

Jedes [Release](https://github.com/SMKern/SCORM-AutorenStudio/releases) enthält die Datei `SHA256SUMS.txt` mit den Prüfsummen aller Dateien.
So prüfst du eine heruntergeladene Datei:

- **Windows (PowerShell):** `Get-FileHash .\SCORM-AutorenStudio.html -Algorithm SHA256` – das Ergebnis muss mit der Zeile in `SHA256SUMS.txt` übereinstimmen.
- **Linux / macOS:** `sha256sum -c SHA256SUMS.txt` im Ordner mit den heruntergeladenen Dateien.

Lade das Programm nur aus diesem Projekt herunter.

## Grundsätzliches

Das Programm läuft nur lokal im Browser, lädt nichts nach und sendet keine Daten. Einzige Ausnahme sind YouTube-Videos, die du selbst einbettest. Details stehen im Programm unter **? Hilfe → Sicherheit** und in [`Quellen/Dokumente/Sicherheit.md`](../Quellen/Dokumente/Sicherheit.md).

---

**English:** Please report security issues privately via **Security → Report a vulnerability** on this repository, not as public issues. Every release ships a `SHA256SUMS.txt` file for verifying downloads.
