# Änderungen – SCORM-AutorenStudio

Alle Versionen mit ihren Neuerungen, die neueste zuerst. Herunterladen: [Releases](https://github.com/SMKern/SCORM-AutorenStudio/releases). Die Liste steht auch im Programm unter **? Hilfe**.

*English: list of changes per version (in German), newest first.*

## 3.70.3 – 22.12.2026

**Wichtiges Sicherheits-Update**: Eine weitere Prüfung hat Lücken gefunden, die 3.70.2 noch nicht geschlossen hatte. Ein absichtlich präparierter fremder Kurs, eine fremde Übung oder ein fremdes Layout konnte Programmcode im Studio oder im Lernpaket ausführen. Diese Wege sind jetzt geschlossen. **Bitte auf diese Version umsteigen**, vor allem, wenn du Dateien von anderen übernimmst. Texte, Seiten und Fragen werden nach einer Erlaubnisliste geprüft: beim Öffnen, beim Speichern und noch einmal am fertigen Lernpaket. Was sich dadurch ändert: Die **Vorschau** läuft abgeschottet und merkt sich deshalb keinen Lernfortschritt mehr. **Eigene Layouts** dürfen nur noch den Blätter-Code der mitgelieferten Layouts enthalten. Eine **andere Player-Vorlage** musst du bestätigen. „Aus Datei laden“ packt nur noch Dateien aus, die zu einem Kurs gehören. Deine Kurse und die Lernstände in Moodle bleiben unverändert. Schon erstellte Lernpakete ändern sich nicht von selbst: Stammt ein Kurs aus fremder Quelle, erstelle sein Lernpaket neu.

## 3.70.2 – 21.12.2026

**Sicherheitsprüfung Dezember 2026**: Das ganze Studio wurde erneut mit gezielten Angriffen geprüft (präparierte Kurse, Fragen, Layouts, Moodle-XML, ZIP-Dateien, Bearbeitungsschlüssel). Gefundene Lücken sind geschlossen: Texte werden so lange gesäubert, bis sich nichts mehr ändert (Schutz vor verschachtelten Tricks mit SVG und MathML). Bilder und Stilangaben, die über Umwege (Windows-Netzwerkpfade, umgedrehte Schrägstriche, CSS-Escapes, image-set oder @import) doch etwas aus dem Internet laden wollten, werden jetzt ebenfalls gesperrt. Die Layout-Prüfung erkennt auch verschleierte Schreibweisen (z. B. java&amp;#115;cript:). Für normale Kurse ändert sich nichts.

## 3.70.1 – 21.12.2026

Meldung aus der Community: **Verständliche Meldung, wenn eine Datei nicht gelesen werden kann**. Bricht „📦 Lernpaket erstellen“, „⬇ Als Datei sichern“ oder „📁 Speichern unter …“ ab, weil ein Bild, Video oder eine andere Datei nicht lesbar ist, nennt das Studio jetzt die Datei und die wahrscheinliche Ursache: Meist liegt der Ordner in OneDrive (oder einer anderen Cloud) und die Datei ist nur online verfügbar – ohne Internet kann Windows sie dann nicht laden. Die Meldung sagt auch, was hilft (im Explorer „Immer auf diesem Gerät beibehalten“). Vorher kam nur ein technischer Fehlertext. Neu auch in der Hilfe unter „Häufige Fragen und Probleme“.

## 3.70.0 – 15.12.2026

Die letzten Wünsche aus der Praxis in einem Schritt. **📚 Fragensammlung** (unter „Werkzeuge“): alle Fragen des Lernpakets an einem Ort – von den Kursseiten, aus dem Abschlusstest und importierte (Moodle-XML, GIFT, PDF) – mit Suche, Filter nach Frageart und Fundort, Bearbeiten, Kopieren, Löschen, Übernahme in den Abschlusstest und Export als Moodle-XML. **❓ Frage** im Text bietet jetzt „Neue Frage erstellen“ oder die Auswahl aus der Sammlung; gewählte Fragen kommen als unabhängige Kopie an die Schreibmarke. **Kopieren und Einfügen wie in PowerPoint**: Strg+C / Strg+X / Strg+V (oder „⧉ Kopieren“ / „📋 Einfügen“ in der Werkzeugleiste) übernehmen Inhalte vollständig zwischen Schritten und Seiten – samt Bildern, Kästen, Tabellen, Fragen und Bausteinen; ganze Elemente kopiert der Griff über dem Element mit ⧉. Fragen werden dabei als unabhängige Kopie angelegt. **Textwerkzeuge wie in der Freien Folie**: Schriftart, Schriftgröße (A− / A+ oder Auswahl in pt) und Textfarbe für den markierten Text – ohne Markierung für den ganzen Absatz; „⌫ Format“ setzt alles zurück.

## 3.69.0 – 15.12.2026

Wunsch aus der Praxis: **Getrennte Rückmeldung für richtige und falsche Antworten**. Im Fragen-Fenster gibt es unter „Rückmeldung nach dem Antworten“ den neuen Bereich „✔ ✘ Eigene Rückmeldung für richtige und für falsche Antworten“. Die Rückmeldung für **richtig** erscheint nur, wenn die Antwort stimmt (z. B. „Genau – weil …“); die für **falsch** nur bei einer falschen Antwort – auch schon als Tipp, wenn die Lernenden es noch einmal versuchen dürfen. Die bisherige Rückmeldung erscheint wie gewohnt in beiden Fällen. Gilt für Kursseiten, Abschluss- und Leitner-Tests und alle Fragearten außer der Umfrage. Moodle-XML: Import und Export übernehmen die getrennten Rückmeldungen; Druckansicht und Suchen/Ersetzen kennen sie ebenfalls.

## 3.68.0 – 15.12.2026

Wünsche aus der Praxis rund um Bilder. **Bildformat je Bild wählbar**: Neue Bilder zum Schritt erscheinen in ihrer eigenen Form – ohne Rand drumherum. Unter dem Bild lässt sich wählen: „Ganzes Bild, eigene Form“, „Feld ausfüllen (Ränder abschneiden)“ oder „Einpassen mit Rand“ (wie bisher; so bleiben vorhandene Bilder). **📐 Ideale Bildgröße**: Jedes Fenster zur Bildauswahl nennt die passende Größe für genau diesen Bereich (z. B. 1200 × 900 Pixel beim Schritt, 1600 × 400 Pixel beim Kopfbild). **Vorher/Nachher**: Beide Bilder werden automatisch gleich groß eingepasst – auch bei unterschiedlicher Auflösung. **Klappkarten**: Auch die Rückseite kann ein Bild haben. **Lange Dateinamen**: Beim Darüberfahren mit der Maus erscheint der ganze Name. **🖼 Medien**: Dateien ankreuzen (Umschalt+Klick für einen ganzen Bereich) und zusammen in den Papierkorb legen; im Papierkorb „Alle zurückholen“. **Fehler behoben**: Ausrichten mit dem Cursor in der Überschrift eines Aufklappbereichs zerriss den Bereich und fügte einen Absatz ein – jetzt wird der ganze Aufklappbereich ausgerichtet.

## 3.67.1 – 09.12.2026

Hilfe auf den neuen Stand gebracht: Überblick, Lernpaket (größte Dateien), YouTube beim Schritt, Sicherheit und neue häufige Fragen zu Links mit eigenem Text, Bild-Links, Größe ziehen, Videos verkleinern und YouTube. In der vereinfachten Ausgabe nennt die Kurzhilfe Links und das Größer-/Kleinerziehen von Bildern.

## 3.67.0 – 09.12.2026

Wunsch aus der Praxis: **▶ YouTube als Medium zum Schritt**. Neben „Bild“ und „Video“ gibt es den Knopf „▶ YouTube“: Adresse des Videos einfügen (youtube.com/watch?v=…, youtu.be/…, Shorts) – das Video erscheint an der Stelle des Bildes. Eingebettet wird wie im Text datensparsam über youtube-nocookie; beim Blättern hält das Video an. Die Kursprüfung zählt es als erlaubte Ausnahme mit.

## 3.66.0 – 09.12.2026

Wünsche aus der Community. **🔗 Links mit eigenem Text**: Der Link-Dialog fragt jetzt nach dem angezeigten Text (z. B. „Klick hier“) und der Adresse. Ein Doppelklick auf einen Link ändert ihn oder entfernt ihn. **Bild als Link**: Bild anklicken und dann 🔗 wählen – beim Klick auf das Bild öffnet sich der Link. Beides geht auch in der **Freien Folie** (Link im Text oder auf einem ganzen Bild/Kasten). **Größe von Bildern und Videos**: Bild oder Video im Text anklicken und an einer Ecke stufenlos größer oder kleiner ziehen. Die Größe gilt in % der Seitenbreite und passt so auch aufs Handy. **Videos verkleinern**: Das Studio rechnet große Videos selbst kleiner (MP4, 720p oder 1080p) – ohne Zusatzprogramm, auch ohne Internet. Beim Hochladen fragt es nach, unter 🖼 Medien gibt es „Videos verkleinern“. Große Fotos werden zusätzlich sparsamer gespeichert. Vor dem Erstellen des Lernpakets zeigt das Studio die größten Dateien.

## 3.65.0 – 07.12.2026

**Bearbeitbare Fassung immer dabei**: Nach dem Speichern eines Lernpakets bietet das Studio gleich an, die bearbeitbare Fassung (.kurs.zip / .uebung.zip) daneben abzulegen – das Kästchen „Bearbeitbare Fassung mitspeichern“ ist von Anfang an gesetzt. **🔑 Bearbeitungsschlüssel (freiwillig)**: Auf Wunsch steckt das Studio die bearbeitbare Fassung mit einem Passwort verschlüsselt ins Lernpaket. Wer das Passwort kennt, holt beim „📦 SCORM-Paket übernehmen“ alles genau so zurück, wie es war – auch alle Lösungen der Fragen. Ohne Passwort kann niemand die Lösungen aus dem Paket lesen.

## 3.64.0 – 07.12.2026

**Eigene Lernpakete zurückholen**: „📦 SCORM-Paket übernehmen“ erkennt jetzt Lernpakete aus dem SCORM-AutorenStudio und holt sie vollständig zurück – alle Module, Seiten und Schritte im Original-Aussehen, Bilder, Videos, Einstellungen und Abschlusstest (bisher kam nur eine leere Seite an). Die im Paket verschlüsselten Lösungen der Fragen ermittelt das Studio wieder und prüft jede Frage nach. Was sich nicht sicher ermitteln ließ, zeigt danach eine Liste zum Prüfen.

## 3.63.0 – 07.12.2026

**Fehler behoben beim Öffnen von ZIP-Dateien** (SCORM-Paket übernehmen, Aus Datei laden, PowerPoint): In Edge brach das Übernehmen manchmal mit „An operation that depends on state cached in an interface object …“ ab, weil der Virenschutz die Datei nach dem Auswählen angefasst hatte. Das Studio liest die gewählte Datei jetzt sofort ganz ein (bis 1 GB). Kommt der Fehler trotzdem, erscheint eine verständliche Meldung mit Lösungsweg.

## 3.61.2 – 02.12.2026

Der große Knopf **📦 Lernpaket erstellen** steht in der Kopfleiste jetzt rechts neben „📁 Speichern unter …“.

## 3.61.1 – 02.12.2026

**Fehler behoben in der Übung „Mit Tagesabständen“**: War die letzte noch offene Frage gerade erst gestellt worden (z. B. falsch beantwortet), meldete die Übung „Für heute geschafft“ mit dem heutigen Datum und ging auch nach dem Neuladen nicht weiter. Jetzt kommt diese Frage wie vorgesehen am selben Tag wieder (wirkt in neu erstellten Lernpaketen). · **Hilfe (F1) auf dem neuesten Stand**: Startseite, Kopfleiste, PDF- und SCORM-Übernahme, Live-Vorschau, Ausrichten, Aufnehmen, Untertitel, Lupe, Software-Simulation, Lernmodus und Themenfelder der Übung, Art der Kursübersicht, Vorlesen, Punkte und Abzeichen, Zeitlimit und Wiederholungsmodul des Tests, reiner Test, Kommentare.

## 3.61.0 – 02.12.2026

Wünsche aus der Community: **📦 Lernpaket erstellen** als großer Knopf oben in der Kopfleiste. · **Bild oder Video zur Frage**: eigene Knöpfe „🖼 Bild wählen“ und „🎬 Video wählen“. · **Pflichtvideo**: Ein Video zum Schritt lässt sich mit „🔒 Pflicht“ markieren – erst wenn es bis zum Ende angesehen ist, geht es weiter (Vorspulen gesperrt). · **Abschlusstest „Am Ende gesammelt abgeben“**: Lernende blättern frei zwischen den Fragen, können Antworten bis zur Abgabe ändern und geben dann alles auf einmal ab. · **Fragen aus PDF importieren** (Übung und Abschlusstest): Fragenkataloge mit nummerierten Fragen und angekreuzten Antworten (☒/☐), a) b) c) oder Spiegelstrichen.

## 3.60.0 – 01.12.2026

**Prüfung & Statistik für Test und Übung**: mit **geschätzter Dauer** aus den eingestellten Werten (Anzahl und Art der Fragen, Fragen pro Versuch bzw. pro Person, „so oft richtig in Folge“, Bestehensgrenze, Zeitlimit, Tagesabstände) – für Lernende, die sicher im Thema, durchschnittlich oder neu sind. Beim Test wird ein zu knappes Zeitlimit gemeldet und ein passendes vorgeschlagen. Testfragen werden jetzt gezählt und genauso geprüft wie Übungsfragen (doppelte Fragen, gesperrte Inhalte). Die Dauer steht auch direkt in den Test- und Übungs-Einstellungen.

## 3.59.0 – 01.12.2026

**Abschlusstest wie die Übung**: Die Testfragen stehen jetzt links im Seitenmenü – mit Suche, ▲ ▼ und Verschieben per Maus. Ein Klick öffnet die Frage direkt im Hauptfenster (◀ Vorherige / Nächste ▶, Duplizieren, Löschen). Ein reiner Test ohne Module öffnet gleich beim Test. In Lernpaketen mit Modulen lässt sich die Fragenliste auf- und zuklappen. · **Startseite reiner Tests**: kein „0 von 0 Seiten angesehen (100 %)“, keine volle Anzeige vor dem ersten Versuch und keine leere Punkteanzeige mehr (wirkt in neu erstellten Lernpaketen).

## 3.58.1 – 24.11.2026

**Lupe in Freien Folien**: Bilder auf einer Freien Folie ohne Animation lassen sich im Lernpaket jetzt per Klick groß anzeigen (vorher zeigte der Mauszeiger die Lupe, der Klick tat aber nichts). · **Mittig ausrichten** wirkt jetzt auch auf Bilder, Videos und Audio-Player im Text.

## 3.58.0 – 24.11.2026

**Schritt zurück / Schritt vorwärts** (↶ ↷ oben, Strg + Z / Strg + Y außerhalb von Textfeldern) – für alle Änderungen am Lernpaket: Texte, Seiten, Module, Fragen, Einstellungen. · **Verschieben per Maus**: Seiten (auch in ein anderes Modul), Module und Übungsfragen im Seitenmenü mit gedrückter Maustaste an die neue Stelle ziehen. · **Bilder in Antworten**: Reihenfolge-Einträge, Single-/Multiple-Choice, Antwort-Pool und Umfrage können zu jedem Eintrag ein Bild haben – mit oder ohne Text.

## 3.57.0 – 24.11.2026

**Speichern unter …** (Knopf oben oder Strg + Umschalt + S): Kurs bzw. Übung mit allen Seiten, Fragen und Medien in einen anderen, leeren Ordner speichern und dort weiterarbeiten – der bisherige Ordner bleibt, wie er zuletzt gespeichert wurde. Auf Wunsch als eigenes, neues Lernpaket mit neuer Kennung für Moodle.

## 3.56.7 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.56.6 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.56.5 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.56.4 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.56.3 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.56.2 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.56.1 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.56.0 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.55.3 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.55.2 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.55.1 – 23.11.2026

Nur interne Pflege, für dich ändert sich nichts.

## 3.55.0 – 23.11.2026

Innen aufgeräumt: Die Grund-Akzentfarbe kommt jetzt aus einer zentralen Einstellung. Für dich ändert sich nichts.

## 3.54.0 – 23.11.2026

**Live-Vorschau** im Seiten-Editor: Der Knopf „🪟 Live-Vorschau“ zeigt rechts neben dem Editor die Seite so, wie sie im Lernpaket aussieht – sie läuft beim Schreiben mit und zeigt den Schritt, in dem du gerade arbeitest. Fragen und Bausteine lassen sich darin ausprobieren. 🖥/📱 schaltet zwischen Computer- und Handybreite, am linken Rand lässt sich die Vorschau breiter oder schmaler ziehen (Doppelklick = Standard). Die Einstellung bleibt für die nächsten Seiten erhalten. Sicherheit: Die Vorschau läuft abgeschottet und hat keinen Zugriff auf das Programm oder den Kursordner.

## 3.53.0 – 23.11.2026

Weitere Wünsche aus der Community: **Ausrichten** – in der Werkzeugleiste ⇤ ↔ ⇥ ☰ (links, zentriert, rechts, Blocksatz) für Absätze und Überschriften, auch mehrere auf einmal; über den Griff eines Elements ⇤ ↔ ⇥ für Bilder, Videos, Kästen, Aufklappbereiche und Tabellen als Ganzes. **Nebeneinander im Aufklappbereich** – Elemente lassen sich jetzt auch innerhalb eines Aufklappbereichs in Spalten stellen, hineinziehen und mit ↑ ↓ wieder herausschieben. **Schritt auf eine andere Seite kopieren** – 📋 im Kopf eines Schritts, dann auf der Zielseite unten „📋 Kopierten Schritt einfügen“ (Fragen werden dabei als unabhängige Kopie angelegt). **Bild mit Info-Punkten**: Jeder Punkt kann jetzt zusätzlich ein eigenes Bild zeigen, das mit der Erklärung erscheint.

## 3.52.0 – 23.11.2026

Wünsche aus der Community: **Videos halten an**, sobald man im Lernpaket zu einem anderen Schritt, einer anderen Seite, zur Übersicht oder zum Test wechselt – auch Ton und YouTube (YouTube beginnt danach wieder von vorn). Gilt für neu erstellte Lernpakete. **Aufklappbereiche** im Seiten-Editor: Die Leertaste schreibt in der Überschrift jetzt ein Leerzeichen, statt den Bereich zuzuklappen; ein Klick in die Überschrift setzt nur den Cursor – auf- und zuklappen mit dem Dreieck links. Zugeklappte Bereiche bleiben zu, wenn ein neuer Schritt hinzukommt. **Seitenmenü** links stufenlos breiter oder schmaler ziehen (am rechten Rand; Doppelklick = Standardbreite); die Breite wird gemerkt. **Vorschau**: Der Knopf „👁 Vorschau dieser Seite“ ist jetzt hervorgehoben, und jeder Schritt hat ein eigenes 👁, das die Vorschau gleich bei diesem Schritt öffnet.

## 3.51.1 – 23.11.2026

Fehler behoben: **„📦 Aus Datei laden“** (….kurs.zip / ….uebung.zip) brach in Chrome und Edge mit „Failed to execute 'showDirectoryPicker' … Must be handling a user gesture“ ab. Der Browser öffnet das Ordnerfenster nur direkt nach einem Klick – das Lesen der Datei dauerte zu lange. Jetzt erscheint nach dem Lesen ein Fenster mit dem Knopf **„📂 Leeren Ordner wählen“**. Gleiches Problem ebenfalls behoben: **„Als eine Datei sichern“** bei großen, ungespeicherten Kursen (erst wird jetzt der Speicherort gewählt, dann gespeichert) und **„Ordner öffnen“** nach der Rückfrage zu ungespeicherten Änderungen (die Rückfrage ist jetzt ein Fenster mit Knopf „Trotzdem öffnen“). „SCORM-Paket übernehmen“, „PowerPoint/PDF übernehmen“ und „Neuer Kurs/Test/Übung“ waren nicht betroffen.

## 3.51.0 – 16.11.2026

Innen aufgeräumt: Name und Fenstertitel des Programms kommen jetzt aus einer zentralen Einstellung. Für dich ändert sich nichts – Programm, Kurse, Übungen und Lernpakete bleiben, wie sie sind.

## 3.50.1 – 16.11.2026

Nur Werkzeuge, das Programm ist unverändert. Das Bauwerkzeug Quellen/werkzeuge/bauen.ps1 läuft jetzt auch unter Linux und macOS mit PowerShell 7 (pwsh). Die Prüfsummen-Datei sieht auf allen Systemen gleich aus.

## 3.50.0 – 16.11.2026

Lernpakete am Computer: **fester Rahmen**. Leiste oben, Kopfzeile mit Titel, Schritt-Knöpfe und „Zurück“/„Weiter“ bleiben stehen, nur der Inhalt des offenen Schritts rollt – auch in Moodle. Der Titelbereich oben ist flacher und klappt beim Rollen weiter ein (ohne Einleitung); beim nächsten Schritt ist er wieder vollständig da. Gilt für alle Layouts. Auf dem Handy, in der Übersicht und im Abschlusstest bleibt alles wie bisher. Vorhandene Lernpakete bekommen das, wenn du sie neu erstellst.

## 3.49.1 – 16.11.2026

Die Übersichtsseite zeigt das Vorstellungsvideo jetzt als bewegtes Bild direkt auf der Seite, darunter ein Link zum Video mit Musik. Am Programm selbst ändert sich nichts.

## 3.49.0 – 16.11.2026

Drei Neuerungen: **Elemente anordnen** – über jedem Element im Text erscheint ein Griff zum Verschieben (ziehen oder ↑ ↓), mit „⫼ Nebeneinander“ stehen Elemente in bis zu vier Spalten, die auf dem Handy automatisch untereinander rutschen. **Tabellen bearbeiten** – Zeilen und Spalten einfügen und löschen, Spaltenbreite ziehen, Zellen verbinden und teilen, Zellfarbe, Ausrichtung, Kopfzeile ein/aus. **Eigene Folienbibliothek** – „⭐ Als Vorlage“ legt eine Folie samt Bildern als eigene Vorlage ab, die Folienlayouts aus dem Folienmaster einer PowerPoint-Datei (.pptx/.potx) lassen sich übernehmen, eigene Vorlagen umbenennen, löschen und als Datei weitergeben.

## 3.48.7 – 16.11.2026

Vorstellungsvideo: Feinschliff beim Tempo der Folien 2 und 3 (jetzt 48 Sekunden). Am Programm selbst ändert sich nichts.

## 3.48.6 – 16.11.2026

Vorstellungsvideo: Nach den Mausklicks geht es jetzt gleich weiter zur nächsten Folie (46 Sekunden). Am Programm selbst ändert sich nichts.

## 3.48.5 – 16.11.2026

Das Vorstellungsvideo hat jetzt ein mittleres Tempo (52 Sekunden). Am Programm selbst ändert sich nichts.

## 3.48.4 – 16.11.2026

Das Vorstellungsvideo läuft langsamer (gut eine Minute), damit man die Texte mitlesen kann, und hat eine poppigere Musik. Am Programm selbst ändert sich nichts.

## 3.48.3 – 16.11.2026

Das Vorstellungsvideo hat jetzt Hintergrundmusik. Sie ist eigens für das Projekt per Programm erzeugt – ohne fremde Aufnahmen – und steht unter derselben freien Lizenz. Am Programm selbst ändert sich nichts.

## 3.48.2 – 16.11.2026

Die Übersichtsseite (README.md) zeigt jetzt ein kurzes Vorstellungsvideo (40 Sekunden, ohne Ton). Es liegt im Ordner Bilder. Am Programm selbst ändert sich nichts.

## 3.48.1 – 13.11.2026

Kleine Korrektur in der Anleitung (Skizze der Statusleiste in Kapitel 5). Am Programm selbst ändert sich nichts.

## 3.48.0 – 13.11.2026

Sicherheit: Die eingebettete PDF-Engine (PDF.js, für „PDF übernehmen“) ist auf die aktuelle Version 6.5.438 erneuert. Die bisherige Version 3.5.141 hatte eine bekannte Sicherheitslücke (CVE-2024-4367); das Programm war durch seine Einstellungen schon geschützt, trotzdem ist die alte Fassung jetzt ersetzt. Außerdem nennen Übersichtsseite, LIESMICH und Anleitung jetzt ausdrücklich die einzige Internet-Ausnahme: eingebettete YouTube-Videos.

## 3.47.1 – 13.11.2026

Vorbereitet für die Veröffentlichung: Übersichtsseite (README.md) mit Bildern und die Lizenz zusätzlich in der amtlichen englischen Fassung (LICENSE). Am Programm selbst ändert sich nichts.

## 3.47.0 – 13.11.2026

Erste öffentliche Ausgabe des SCORM-AutorenStudios als freie Software (Open Source, EUPL 1.2) – zusammen mit dem vereinfachten **SCORM-AutorenStudio Lite**. Enthalten sind: Kurse mit Modulen, Seiten und Schritten; 17 Fragearten; interaktive Bausteine (Reiter, Klappkarten, Bild mit Info-Punkten, Ablauf, Galerie, Vorher/Nachher, Glossar, Fallszenario, Software-Simulation, Freie Folie mit Folienbibliothek); Abschlusstest; Übungen nach dem Leitner-Prinzip; Übernahme aus PowerPoint, PDF und vorhandenen SCORM-Paketen; austauschbare Layouts mit Layout-Assistent; Punkte und Abzeichen; Werkzeuge (Prüfung, Medien, Suchen & Ersetzen, Druckansicht, Sicherungen); Lernpakete (SCORM 1.2) für Moodle, auch für Handy und Tablet. Das Programm arbeitet ohne Internetverbindung.
