#!/usr/bin/env bash
# ════════════════════════════════════════════════════════════════════════════
#  release.sh – macht aus einem Versions-Tag (z. B. v3.68.0) ein GitHub-Release
#
#  Aufgerufen von .github/workflows/release.yml. Ablauf in einfachen Worten:
#    1. Welche Version?   Der Tag, der gerade hochgeladen wurde – sonst die
#                         neueste Version (höchste Nummer vX.Y.Z).
#    2. Schon vorhanden?  Gibt es das Release schon, passiert nichts.
#                         Ein liegengebliebener Entwurf wird neu angelegt.
#    3. Prüfen            Dateien vollständig? Versionsnummer in beiden
#                         Programmdateien = Tag? Prüfsummen aus
#                         Quellen/PRUEFSUMMEN.txt stimmen? Tag liegt auf main?
#    4. Zusammenstellen   Release-Dateien, SHA-256-Prüfsummen, Text.
#    5. Veröffentlichen   Erst als unsichtbarer Entwurf hochladen, jede Datei
#                         kontrollieren, dann freigeben. Geht etwas schief,
#                         sieht niemand ein halbes Release.
#
#  Ältere Versionen werden automatisch NIE veröffentlicht. Das geht nur von
#  Hand (Actions → „Release veröffentlichen“ → Run workflow → Tag eintragen).
#
#  Lokal ausprobieren, ohne etwas auf GitHub zu ändern (Git Bash genügt):
#    TROCKENLAUF=1 bash .github/scripts/release.sh v3.67.1
# ════════════════════════════════════════════════════════════════════════════
set -euo pipefail

AUSLOESER="${AUSLOESER:-manuell}"          # tag | branch | manuell
EINGABE="${1:-${EINGABE:-}}"
TROCKENLAUF="${TROCKENLAUF:-0}"
REPO="${GH_REPO:-SMKern/SCORM-AutorenStudio}"
ARBEIT="${ARBEIT:-$(mktemp -d)}"
BERICHT="${GITHUB_STEP_SUMMARY:-/dev/null}"
SEITE="https://github.com/$REPO"

hinweis() { echo "::notice::$*"; echo "- $*" >> "$BERICHT"; }
fehler()  { echo "::error::$*";  echo "- ❌ $*" >> "$BERICHT"; exit 1; }
gh_api()  { gh api -H "X-GitHub-Api-Version: 2022-11-28" "$@"; }

echo "## Release" >> "$BERICHT"

# ── 1) Welche Version? ──────────────────────────────────────────────────────
FORMAT='^v[0-9]+\.[0-9]+\.[0-9]+$'
NEUESTE=$(git tag -l 'v*' | grep -E "$FORMAT" | sort -V | tail -n 1 || true)
[ -n "$NEUESTE" ] || fehler "Es gibt noch keinen Versions-Tag im Format vX.Y.Z."

case "$AUSLOESER" in
  tag)    TAG="$EINGABE" ;;
  branch) TAG="$NEUESTE" ;;
  *)      TAG="${EINGABE:-$NEUESTE}" ;;
esac
TAG="$(printf '%s' "$TAG" | tr -d '[:space:]')"

if ! [[ "$TAG" =~ $FORMAT ]]; then
  if [ "$AUSLOESER" = "tag" ]; then hinweis "Tag »$TAG« ist keine Versionsnummer (vX.Y.Z) – kein Release."; exit 0; fi
  fehler "»$TAG« ist keine gültige Versionsnummer (Beispiel: v3.68.0)."
fi
git rev-parse -q --verify "refs/tags/$TAG" >/dev/null || fehler "Den Tag $TAG gibt es nicht."

if [ "$TAG" != "$NEUESTE" ] && [ "$AUSLOESER" != "manuell" ]; then
  hinweis "$TAG ist nicht die neueste Version ($NEUESTE). Ältere Versionen werden nur von Hand veröffentlicht."
  exit 0
fi
LATEST=false; [ "$TAG" = "$NEUESTE" ] && LATEST=true
V="${TAG#v}"
echo "Version: $V (neueste: $NEUESTE, Auslöser: $AUSLOESER)"

# Der Tag muss auf dem Hauptzweig liegen (Schutz vor versehentlichen Tags auf Nebenständen)
git rev-parse -q --verify refs/remotes/origin/main >/dev/null || git fetch -q origin main:refs/remotes/origin/main
git merge-base --is-ancestor "$TAG^{commit}" refs/remotes/origin/main \
  || fehler "$TAG liegt nicht auf dem Hauptzweig main – kein Release."

# ── 2) Gibt es das Release schon? ───────────────────────────────────────────
if [ "$TROCKENLAUF" != "1" ]; then
  VORHANDEN=$(gh_api --paginate "repos/$REPO/releases?per_page=100" \
    --jq ".[] | select(.tag_name==\"$TAG\") | \"\(.id) \(.draft)\"")
  if printf '%s\n' "$VORHANDEN" | grep -q ' false$'; then
    hinweis "Release $TAG gibt es schon – nichts zu tun: $SEITE/releases/tag/$TAG"
    exit 0
  fi
  # Entwurf aus einem abgebrochenen Lauf? Weg damit, gleich wird sauber neu angelegt.
  printf '%s\n' "$VORHANDEN" | while read -r ID ENTWURF; do
    [ "$ENTWURF" = "true" ] || continue
    echo "Alter Entwurf $ID wird entfernt."
    gh_api -X DELETE "repos/$REPO/releases/$ID"
  done
fi

# ── 3) Den Stand dieser Version prüfen ──────────────────────────────────────
Q="$ARBEIT/quelle"; A="$ARBEIT/ausgabe"; Z="$ARBEIT/zip"
rm -rf "$Q" "$A" "$Z"; mkdir -p "$Q" "$A" "$Z"
git archive "$TAG" | tar -x -C "$Q"

for DATEI in SCORM-AutorenStudio.html SCORM-AutorenStudio-Lite.html LIZENZ.txt LICENSE LIZENZ-HINWEISE.txt Quellen/PRUEFSUMMEN.txt; do
  [ -f "$Q/$DATEI" ] || fehler "In $TAG fehlt die Datei $DATEI."
done
[ ! -e "$Q/NICHT-WEITERGEBEN.txt" ] || fehler "In $TAG liegt NICHT-WEITERGEBEN.txt – dieser Stand darf nicht veröffentlicht werden."

for DATEI in SCORM-AutorenStudio.html SCORM-AutorenStudio-Lite.html; do
  DRIN=$(grep -o -m 1 "const STUDIO_VERSION = '[0-9.]*'" "$Q/$DATEI" | head -n 1 | sed -E "s/.*'([0-9.]+)'/\1/" || true)
  [ "$DRIN" = "$V" ] || fehler "$DATEI meldet Version »$DRIN«, der Tag sagt $V."
done

# Prüfsummen der Version selbst (Quellen/PRUEFSUMMEN.txt, Pfade dort mit \ geschrieben)
if ! (cd "$Q" && sed '1s/^\xEF\xBB\xBF//' Quellen/PRUEFSUMMEN.txt | tr -d '\r' \
      | grep -Ev '^[[:space:]]*(#|$)' | sed 's#\\#/#g' | sha256sum -c --quiet --strict -); then
  fehler "Die Prüfsummen in Quellen/PRUEFSUMMEN.txt stimmen nicht mit den Dateien von $TAG überein."
fi
echo "Prüfung bestanden: Dateien vollständig, Versionsnummer $V, Prüfsummen stimmen."

# ── 4) Release-Dateien zusammenstellen ──────────────────────────────────────
#  Feste Dateinamen ohne Versionsnummer: so funktionieren die Links
#  …/releases/latest/download/<Datei> auch bei jeder künftigen Version.
cp "$Q/SCORM-AutorenStudio.html"      "$A/SCORM-AutorenStudio.html"
cp "$Q/SCORM-AutorenStudio-Lite.html" "$A/SCORM-AutorenStudio-Lite.html"
HANDBUCH=0
if [ -f "$Q/Quellen/Dokumente/Anleitung.md" ]; then
  cp "$Q/Quellen/Dokumente/Anleitung.md" "$A/SCORM-AutorenStudio-Anleitung.md"; HANDBUCH=1
fi
cp "$Q/LIZENZ.txt"          "$A/LIZENZ.txt"
cp "$Q/LICENSE"             "$A/LICENSE.txt"
cp "$Q/LIZENZ-HINWEISE.txt" "$A/LIZENZ-HINWEISE.txt"

# Komplettpaket: Programm, Anleitung, Lizenz und lesbare Quellen in einer ZIP-Datei
P="SCORM-AutorenStudio-$V"
mkdir -p "$Z/$P"
for DATEI in SCORM-AutorenStudio.html SCORM-AutorenStudio-Lite.html LIESMICH.txt LIZENZ.txt LICENSE LIZENZ-HINWEISE.txt README.md; do
  [ -f "$Q/$DATEI" ] && cp "$Q/$DATEI" "$Z/$P/"
done
cp -r "$Q/Quellen" "$Z/$P/Quellen"
ZIP=0
if command -v zip >/dev/null 2>&1; then
  (cd "$Z" && zip -q -r -X "$A/SCORM-AutorenStudio-komplett.zip" "$P"); ZIP=1
else
  echo "Hinweis: zip fehlt auf diesem Rechner – das Komplettpaket wird im Trockenlauf übersprungen."
fi

# Prüfsummen aller Release-Dateien
(cd "$A" && sha256sum -- * > "$ARBEIT/SHA256SUMS.txt")
mv "$ARBEIT/SHA256SUMS.txt" "$A/SHA256SUMS.txt"

# ── Release-Text ────────────────────────────────────────────────────────────
DATUM=$(git for-each-ref --format='%(taggerdate:short)' "refs/tags/$TAG")
[ -n "$DATUM" ] || DATUM=$(git log -1 --format=%cs "$TAG^{commit}")
DATUM_DE=$(date -d "$DATUM" +%d.%m.%Y)
# Was ist neu: der Text des Versionseintrags (stammt aus der Versionsliste des Programms)
NEU=$(git log -1 --format=%B "$TAG^{commit}" | tr -d '\r' | sed '1d' | grep -Eiv '^co-authored-by:' \
      | awk 'NF{f=1} f' | awk '{z[NR]=$0} NF{l=NR} END{for(i=1;i<=l;i++) print z[i]}' || true)
[ -n "$NEU" ] || NEU="Die Änderungen stehen im Programm unter **? Hilfe** in der Versionsliste."
DL="$SEITE/releases/download/$TAG"

{
  echo "**Version $V** · veröffentlicht am $DATUM_DE"
  echo
  echo "### Was ist neu?"
  echo
  echo "$NEU"
  echo
  echo "### Herunterladen"
  echo
  echo "| Datei | Wofür |"
  echo "|---|---|"
  echo "| [**SCORM-AutorenStudio.html**]($DL/SCORM-AutorenStudio.html) | das vollständige Studio – herunterladen, doppelklicken, fertig (Chrome oder Edge) |"
  echo "| [**SCORM-AutorenStudio-Lite.html**]($DL/SCORM-AutorenStudio-Lite.html) | die vereinfachte Ausgabe: Vortrag oder Folien in drei Schritten zum Lernpaket |"
  [ "$HANDBUCH" = 1 ] && echo "| [SCORM-AutorenStudio-Anleitung.md]($DL/SCORM-AutorenStudio-Anleitung.md) | Benutzerhandbuch (steht auch im Programm unter **? Hilfe**) |"
  [ "$ZIP" = 1 ] && echo "| [SCORM-AutorenStudio-komplett.zip]($DL/SCORM-AutorenStudio-komplett.zip) | alles in einer Datei: beide Programme, Anleitung, Lizenz und lesbare Quellen |"
  echo "| [LIZENZ.txt]($DL/LIZENZ.txt) · [LICENSE.txt]($DL/LICENSE.txt) | Lizenztext EUPL 1.2 (Deutsch · Englisch, beide amtlich) |"
  echo "| [LIZENZ-HINWEISE.txt]($DL/LIZENZ-HINWEISE.txt) | Urheber, enthaltene fremde Software, Hinweise |"
  echo "| [SHA256SUMS.txt]($DL/SHA256SUMS.txt) | Prüfsummen aller Dateien dieses Release |"
  echo
  echo "Es wird nichts installiert. Das Programm läuft offline im Browser und sendet keine Daten."
  echo
  echo "### Prüfsummen (SHA-256)"
  echo
  echo '```'
  cat "$A/SHA256SUMS.txt"
  echo '```'
  echo
  echo "Selbst prüfen – Windows (PowerShell): \`Get-FileHash .\\SCORM-AutorenStudio.html -Algorithm SHA256\` · Linux/macOS: \`sha256sum -c SHA256SUMS.txt\`"
  echo
  echo "### Lizenz"
  echo
  echo "Copyright (c) 2026 Sven-Michael Kern · freie Software unter der **EUPL, Version 1.2 oder neuer**. Lernpakete, die du mit dem Programm erstellst, gehören dir. Entwickelt mit Unterstützung künstlicher Intelligenz (Claude, Anthropic); das Programm selbst enthält keine KI."
} > "$ARBEIT/text.md"

echo "Release-Dateien:"; ls -l "$A"
if [ "$TROCKENLAUF" = "1" ]; then
  echo; echo "── Trockenlauf: so sähe der Text aus ──"; cat "$ARBEIT/text.md"
  echo; echo "Trockenlauf beendet, auf GitHub wurde nichts geändert. Arbeitsordner: $ARBEIT"
  exit 0
fi

# ── 5) Als Entwurf hochladen, kontrollieren, freigeben ──────────────────────
gh release create "$TAG" "$A"/* --repo "$REPO" --verify-tag --draft \
  --title "SCORM-AutorenStudio $V" --notes-file "$ARBEIT/text.md"

ID=$(gh_api --paginate "repos/$REPO/releases?per_page=100" \
  --jq ".[] | select(.tag_name==\"$TAG\" and .draft==true) | .id" | head -n 1)
[ -n "$ID" ] || fehler "Der Entwurf für $TAG wurde nach dem Hochladen nicht gefunden."

OBEN=$(gh_api "repos/$REPO/releases/$ID" --jq '.assets[] | select(.state=="uploaded") | "\(.name) \(.size)"' | sort)
SOLL=$(cd "$A" && for F in *; do echo "$F $(stat -c %s "$F")"; done | sort)
if [ "$OBEN" != "$SOLL" ]; then
  echo "Erwartet:"; echo "$SOLL"; echo "Auf GitHub:"; echo "$OBEN"
  fehler "Die hochgeladenen Dateien stimmen nicht (Entwurf bleibt unsichtbar; der nächste Lauf legt ihn neu an)."
fi

gh_api -X PATCH "repos/$REPO/releases/$ID" -F draft=false -f make_latest="$LATEST" >/dev/null
hinweis "Release $TAG veröffentlicht: $SEITE/releases/tag/$TAG ($(echo "$SOLL" | wc -l) Dateien)"
{
  echo
  echo "Dauerhafte Download-Links (zeigen immer auf die neueste Version):"
  echo "- $SEITE/releases/latest/download/SCORM-AutorenStudio.html"
  echo "- $SEITE/releases/latest/download/SCORM-AutorenStudio-Lite.html"
} >> "$BERICHT"
