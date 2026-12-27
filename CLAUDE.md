# Horizont – Hinweise für Claude

Horizont ist das Designsystem von regetskcob (Blog) und den Projekten
**Jagdaufseher**, **Busclear** (früher KNX Monitor), **Panzergefecht**, **Kalkar Kompakt**, **Gemarkung** und **Landbote**. Dieses Repository ist
die einzige Quelle: Tokens, Web-Schicht, Marken, Icons und die Dokumentation
unter https://www.regetskcob.de/horizont/.

Wer eine Oberfläche baut oder ändert, egal ob Flutter-App, Landingpage, Blog
oder Store-Bild, liest zuerst diese Datei und dann den passenden Leitfaden:

- [docs/flutter.md](docs/flutter.md): Umsetzung in den Flutter-Apps (iOS,
  iPadOS, Android, macOS, Windows, Linux, Web, tvOS, watchOS)
- [docs/web.md](docs/web.md): Umsetzung im Web (Hugo-Seiten, Landingpages,
  Blog, Web-Apps)

Im Zweifel gilt die gerenderte Dokumentation (`site/layouts/home.html`). Sie
liest dieselben Tokens und zeigt jede Regel an einem Beispiel.

## Leitbild

**Minimalistisch wie die niederrheinische Feldflur.** Weites Land, ein tiefer
Horizont, wenige klare Linien: Feldränder, Gräben, eine Reihe Kopfweiden.
Daraus folgen alle Regeln:

| Feldflur | Oberfläche |
| --- | --- |
| weiter Himmel | Weißraum, der Bildschirm darf leer sein |
| Feldränder, Gräben | 1-px-Haarlinien ordnen, nichts schwebt |
| Äcker, Wiesen | Flächen ohne Rahmen und Schatten, nur Ton und Linie |
| der eine Baum | genau ein Akzent: die Hauptaktion und die Auswahl |
| tiefer Horizont | die Linie auf dem unteren Drittel, in Marke und Hero |
| Jahreszeiten | hell und dunkel, beide von Hand gesetzt, gleichwertig |

Hinter dem System steht ein Anspruch: Die Projekte sollen ganzheitlich im
Alltag der Nutzer ankommen, vom Handgelenk bis zum Fernseher. Eine Funktion
wird daher für alle Formfaktoren mitgedacht, nicht nur für das Telefon.

## Die sechs Regeln

1. **Inhalt vor Oberfläche.** Werte, Bilder und Texte tragen. Karten und
   Rahmen nur, wo sie etwas ordnen, Listen bekommen keine Karte pro Zeile.
2. **Linien statt Schatten.** Keine Elevation, kein Glow und keine Verläufe
   in der Oberfläche. Systemschatten (macOS-Fenster, iOS-Menüs) bleiben.
   Ausnahmen: App-Icons, die sind Bilder, und Apps in der gehobenen Stufe
   (siehe „Gehobene Stufe“).
3. **Eine Farbe pro Produkt.** Alles andere ist Papier und Tinte. Der Akzent
   markiert nur die Hauptaktion und die Auswahl, Status hat eigene Farben.
   Symbolknöpfe und Aktionen der Leiste stehen in Textfarbe, Links in
   `accent-text`.
4. **Drei Stimmen.** Literata für das, was man liest (Überschriften der
   Landingpages, Fließtext, Onboarding). Mona Sans für das, was man bedient
   (Überschriften von Panzergefecht: Mona Sans Display Expanded).
   Monaspace Argon für das, was gemessen wird (Werte, Zeiten, Adressen,
   IDs, Koordinaten), immer mit Tabellenziffern.
5. **Zustand nie nur als Farbe.** Jeder Status hat Wort, Zeichen und Farbe:
   Haken (positive), Dreieck (warning), Achteck (critical), Kreis (info).
6. **Plattform ja, Mode nein.** Navigation, Gesten, Systemdialoge,
   Tastenkürzel und Teilen folgen der Plattform. Farbe, Schrift, Linie,
   Abstand und Ton folgen Horizont. Jede App soll sich auf ihrer Plattform
   nativ anfühlen: Das Paket hält Rückmeldung, Übergänge, Zurück-Gesten,
   Dichte und adaptive Widgets nativ (`docs/flutter.md`, „Plattformgefühl“),
   und die App baut keine Systemdialoge nach. Bewusst abweichend sind nur
   Mona Sans, die Kennung mit linkem Titel, die Auswahl als Linie, die
   Tab-Bar unten mit Tönung statt Linie und die Hauptaktion als FAB auch
   auf iOS (in der Leiste des iPhones war sie kaum lesbar). Alle fünf sind
   entschieden, siehe unten.

## Erkennungszeichen

- **Kennung:** kleine Mono-Versalien mit Sperrung (`kennung` in der
  Typo-Skala, 11/16, 600, 0.08em, uppercase, `text-muted`). Sie benennt
  Abschnitte, IDs und Lagen, etwa `EINRICHTUNGEN · 14`, `HEGERING NORD ·
  412 HA` oder `01 — IN ENTWICKLUNG`. Sie ersetzt Eyebrow-Pillen und
  Abschnittstitel. Über dem Seitentitel steht eine Kennung statt eines Large
  Title (entschieden, siehe unten).
- **Auswahl ist eine Linie:** 2 px im Akzent, unter dem aktiven Tab, links
  an der gewählten Zeile, unten im Segment. Nie eine Pille als Indikator.
  Ein Tint (`accent-tint`) darf dazukommen. In Apps (weiche Stufe, seit
  0.13.0) ist die Auswahl nur die Tönung, siehe „Weiche Stufe“. Ausnahme Tab-Bar unten: dort
  liegt das gewählte Ziel auf `accent-tint` (Radius 6, die Tönung umschließt
  Icon und Wort), das Icon 24 in `accent-text`, das Wort halbfett in `text`,
  ohne Linie (entschieden, siehe unten).
- **Fokus:** 2 px Akzent mit 2 px Abstand, auf dem Fernseher 3 px
  (`tv.focus`). Felder zeigen den Fokus im eigenen Rahmen (2 px Akzent statt
  der Haarlinie), ohne zweiten Ring.
- **Felder:** Die Beschriftung steht über dem Feld (`label`, 13/16, 500, in
  `text`), nie schwebend im Rahmen; darunter höchstens eine Hilfezeile
  (Flutter `HorizontField`, Web `.hz-field`). Ein Feld ist genau so hoch wie
  ein Knopf: 28 mit Zeiger, 44 auf Touch, auch mit Symbolen und leer. Wenige
  feste Werte im Formular sind ein Auswahlfeld (`HorizontFieldDropdown`),
  kein Segment; Knöpfe im Feld nimmt `HorizontFieldIconButton`.
- **Lockup:** Steht eine Marke neben einem Namen, liegt ihre Horizontlinie
  auf der Grundlinie des Textes (web: `.hz-lockup`). Marke und Text nie
  mittig zueinander ausrichten.
- **Wert und Begriff:** In Faktenlisten stehen Begriff (Kennung) und Wert
  auf einer Grundlinie. Die Begriffsspalte hat überall dieselbe Breite, 128
  (`size.fact-term`, wächst mit der Schrift), damit Listen untereinander und
  über Apps hinweg bündig stehen (Flutter `HorizontFact`, Web `.hz-facts`).
  Gemessenes in Mono, Benanntes in `callout`, beide 14.
- **Status-Badge:** Fläche `*-tint`, Text und Zeichen in der Statusfarbe,
  Radius 2.
- **Navigation im Web ist der Horizont** (ab v0.7.0, `horizont/nav/
  horizon.html`): keine Menüleiste, kein Hamburger, keine Dropdowns. Eine
  Linie, das Zeichen der Seite steht darauf und wandert beim Lesen mit;
  links davon ist die Linie im Akzent nachgezogen. Kapitel sind Striche an
  ihrer echten Stelle, der Titel hängt klein unter dem Strich, der aktuelle
  dunkel und ganz; wo Kapitel eng liegen, nur die Nummer. Im Blog-Index
  sind die Striche Jahre, so hoch wie ihre Beiträge. Mit Zeiger steht die
  Linie oben, auf Touch unten (Streichen springt). Das Zeichen öffnet die
  Flurkarte (`horizont/nav/karte.html`): alle Seiten der Familie als Felder
  von oben, Fläche nach Inhalt, die Produkte hinter einem Feldweg; Daten in
  `tokens/flur.yaml`. Ein Produkt mit eigener Domain zeigt dort nur seine
  eigene Gemarkung (`map`, `projects`). Ohne JavaScript bleiben Ankerlinks
  und die Seite `/karte/`. Die Apps behalten ihre eigene Navigation.

## Werte (Tokens)

Alle Werte stehen in [tokens/horizont.json](tokens/horizont.json). Dort und
nur dort werden sie geändert. Nie Farben, Größen oder Zeiten hart in eine App
oder Seite schreiben.

- **Neutrale** (hell/dunkel): `bg`, `surface`, `sunken`, `line`,
  `line-strong` (der Umriss, mindestens 3:1 zu `bg`, `surface` und
  `sunken`), `text`, `text-muted`, `text-faint` (nur dekorativ, kein
  Lesetext). Sie haben einen Hauch Oliv, kein reines Grau.
- **Status:** `positive`, `warning`, `critical`, `info`, jeweils mit `-tint`,
  dazu `on-critical` (Schrift auf einer Fläche in `critical`).
- **Daten:** `color.data` ist eine sequenzielle Rampe in fünf Stufen (ein
  Ton, wenig nach viel) für Heatmaps und Dichten, im Dunkeln umgekehrt
  verankert. Sie ist weder Akzent noch Status; der Wert steht immer auch in
  Legende oder Beschriftung. Serienfarben von Diagrammen gehören der App.
- **Produkte** (`color.product.<id>`, ids `regetskcob`, `jagdaufseher`,
  `knx`, `panzergefecht`, `kalkar-kompakt`, `gemarkung`, `landbote`): `accent` (Fläche der Hauptaktion), `on-accent`,
  `accent-tint` (Auswahl-Hintergrund), `accent-text` (Text, Links, Linien,
  mindestens 4,5:1).

  | Produkt | Akzent | hell | dunkel |
  | --- | --- | --- | --- |
  | regetskcob | Tinte | #1B1C19 | #E7E7E0 |
  | Jagdaufseher | Tanne | #2F5D3A | #6CCB8A |
  | Busclear | Bus | #437F18 | #9BD45E |
  | Panzergefecht | Signalgelb | #8F6400 | #FFB300 |
  | Kalkar Kompakt | Backstein | #A2452C | #E8906F |
  | Gemarkung | Heide | #6A4A8E | #BFA2E4 |
  | Landbote | Altrhein | #1E6B66 | #6FC7BC |
  | Streuwerk | Pflaume | #8A2E61 | #E39BBF |

- **Gastgeber** (`color.host.<id>`, bisher `home-assistant`): Läuft ein
  Produkt eingebettet, etwa das Busclear-Add-on in Home Assistants
  Ingress, nimmt es die Neutralen des Gastgebers
  (`buildHorizontTheme(…, host: HorizontHost.homeAssistant)`). Akzent,
  Status, Schrift und Linien bleiben Horizont. Gastgeber gibt es nur in
  Flutter: Eingebettet läuft die App, keine Hugo-Seite, deshalb kennt
  `web/css/tokens.css` kein `[data-host]`.
- **Scrim** (`color.scrim`): der dunkle Grund unter Fotos und Medien
  (Lightbox, Bildbetrachter, Webcams), hell wie dunkel gleich: `bg` Schwarz,
  `text` Weiß, `text-muted`, Leisten in Schwarz mit `bar-alpha` 0,65.
  Flutter `HzScrim`, Web `--scrim-*`.
- **Gelände:** Panzergefecht hat im Dunkeln eigene, olivgetönte Neutrale
  (`neutralDark`). Das ist die einzige Ausnahme, und sie gilt nur für die
  Neutralen. Spielwelt-Farben (Teams, Tarnanstriche, Kartengelände) gehören
  dem Spiel, nicht dem System.
- **Typo-Skala:** `display`, `headline` (Literata 300), `title-1/2/3`,
  `body`, `callout`, `label`, `caption` (Mona Sans), `reading` (Literata
  18/28), `data` und `kennung` (Monaspace). Die Größen sind die
  Standardgröße. In Apps skaliert alles mit der Systemschrift, nichts wird
  geklemmt oder abgeschnitten.
- **Abstand:** 4er-Raster, nur `0 2 4 8 12 16 24 32 48 64 96`.
- **Radien:** `0` Tabellen, `2` Status und Kennzeichen, `6` Knöpfe und
  Felder, `10` Karten und Sheets, `16` nur große Sheets. Was in einer Reihe
  mit Feldern und Knöpfen steht (Kasten im Formular, Hinweis über einem
  Knopf, Kachel in einer Seitenleiste), nimmt deren Radius 6, nicht den der
  Karte: Nebeneinander sollen Rundungen gleich sein. `10` nur für frei
  stehende Karten (Raster, Übersicht) und Sheets. Rund ist nur, was
  rund sein muss (Schalter, Ortspunkt, Avatar). Keine Pillen-Knöpfe, keine
  Pillen-Chips (in Apps weichen die weiche und die gehobene Stufe ab, siehe
  dort).
- **Linien:** 1 px Haarlinie (`line.hairline`; `line.rule` ist dieselbe
  Linie als Trenner zwischen Abschnitten), 2 px Auswahl und Fokus. Ein Umriss, eine
  Farbe: Alles mit Rahmen (Karte, Feld, Knopf, Segment, Chip,
  Kontrollkästchen, Dialog, Sheet, Menü) trägt die Haarlinie in
  `line-strong`, ebenso die Spur des ausgeschalteten Schalters.
  `line-strong` hat mindestens 3:1 zu jeder Fläche, damit Felder und Knöpfe
  als Bedienelement erkennbar sind (WCAG 1.4.11). `line` trennt nur Zeilen
  und Abschnitte (Listen, Kopf- und Fußlinien) und bleibt leise. So stehen
  Karte und Feld nebeneinander gleich.
- **Bewegung:** 120 / 200 / 320 ms, Kurve `cubic-bezier(0.2, 0, 0, 1)`, ohne
  Federn. Dazu die ruhige Stufe `calm` 560 ms mit der Kurve `settle`
  (`cubic-bezier(0.16, 1, 0.3, 1)`, läuft weich aus, schwingt nicht über),
  nur für Bewegung, die niemand ausgelöst hat oder die etwas bestätigt:
  ein Wert, der sich ändert, ein Diagramm, das sich aufbaut, ein Haken nach
  dem Speichern. Nie für Navigation, Blätter oder Tippen. Was verschwindet,
  nimmt die Kurve `exit` (`cubic-bezier(0.3, 0, 1, 1)`). Bei reduzierter
  Bewegung alles 0.
- **Größen:** Tippziel 44, Zeile 44, dichte Zeile 28. Mit Zeiger (Mac,
  Web-App am Rechner) sind Steuerelemente 24 bis 28 hoch
  (`control-desktop`), die Werkzeugleiste 52 (`toolbar-desktop`). Breiten:
  Lesespalte 720 (`text-column`), Seite 1120 (`page`), Formular 400
  (`form`), Suche in der Titelzeile 320 (`search`), Seitenleiste 240
  (`sidebar`; mit Zeiger darf sie bis 200 schmal werden, `rail`), Inspektor
  300 (`inspector`), Karte im Raster mindestens 240 (`grid-card`),
  Begriffsspalte der Fakten 128 (`fact-term`).
- **Symbolgrößen** (`icon-size`): 14 im Status-Badge, 16 in einer
  Textzeile, 18 in Zeilen und Seitenleisten, 22 in Leisten und Knöpfen, 24
  in der Tab-Bar.
- **Fenstergrößen:** kompakt < 600, mittel < 840, erweitert < 1200, groß ab
  1200. Gebaut wird nach verfügbarer Breite, nie nach Gerät.
- **Fernseher** (`tv`): sicherer Rand 80 seitlich und 60 oben und unten,
  Schrift × 1,5, Fokusring 3, die fokussierte Kachel wächst um 6 %
  (Flutter `HzTv`, Web `--tv-*`).
- **Geräterahmen:** Hardwarefarben unter `device`.

## Formfaktoren

| Gerät | Aufteilung |
| --- | --- |
| iPhone (kompakt) | Kopf mit Kennung und kleinem Titel, höchstens eine Kennzahlenleiste, Abschnitte mit Kennzeile, Tab-Bar mit 3 bis 5 Zielen. Die eine Hauptaktion als FAB mit Wort (alle Touch-Plattformen). |
| iPad (mittel/erweitert) | Hauptaktion als FAB mit Wort. Seitenleiste statt Tab-Bar, Kennzahlen am Fuß der Seitenleiste, Inhalt in der Mitte, Inspektor rechts (quer). Ebenen und Werkzeuge sitzen auf einer Fläche mit Haarlinie. Ausnahme: wenige gleichrangige Ansichten eines Inhalts (Busclear: Übersicht, Objekte, Live) bleiben unten als Tab-Bar, das Menü wird zur einklappbaren Seitenleiste (entschieden, siehe unten). |
| Mac (groß) | Werkzeugleiste 52 mit Umschalter, Suche und der Hauptaktion (kein FAB mit Zeiger), Seitenleiste 200 bis 240 mit Kennungen, Inhalt als Raster aus Karten (mindestens 240), Inspektor 300. Dichte Zeilen, Tastatur zuerst. |
| Apple TV | Sicherer Rand 60/80, Schrift × 1,5 (`tv`). Titel mit Kennung, ein Regal aus großen Kacheln, unten Details und eine Aktion. Fokus: Kachel +6 % und Akzentring. HUD im Spiel nur in den Ecken, die Mitte bleibt frei. |
| Apple Watch | Uhrzeit oben rechts, ein Wert groß in Mono, eine Aktion. Die Krone blättert. Fläche schwarz oder Gelände. |
| Landingpage | „Feldseite“: oben der Horizont mit dem Zeichen des Produkts (kein Menü, entschieden für 0.9.0), Hero links mit Kennung und Literata-Überschrift, rechts das Produkt im Geräterahmen, darunter die Horizontlinie (2 px Akzent), nummerierte Abschnitte mit Kennung links und Fakten in Mono, Fuß „ein Projekt von regetskcob“. Kein zentrierter Hero, kein Kachelraster, keine Badge-Pille. |

Karten (Jagdaufseher): Die Grundkarte bleibt ruhig wie die Feldflur. Farbe
tragen nur Reviergrenze (Akzent, 2,5 px), Auswahl und Zustand der
Einrichtungen.

## Marken und Icons

- **Marke:** eine Linie auf dem unteren Drittel, darauf ein Gegenstand:
  Buche (regetskcob), Kanzel (Jagdaufseher), Busklemme rot/grau auf dem
  grünen Buskabel (Busclear), Panzer in Seitenansicht (Panzergefecht),
  das Rathaus Kalkar (Kalkar Kompakt), ein Wegweiser mit zwei Armen an
  der Weggabelung (Gemarkung), ein Briefkasten auf seinem Pfosten am
  Feldrand mit gehobener Fahne und der Morgenzeitung in der Klappe, dahinter
  Morgenlicht (Morgenausgabe, bis Dezember 2026 Landbote, id `landbote`).
  Dazu drei Glyphen ohne App-Icon: das offene Buch für den Blog, die
  Sonne auf der Linie für Horizont und der Prompt `>` leicht über der
  Linie schwebend für Kalkar IT Solutions, die Linie ist sein Cursor; als
  Wanderer steht der Prompt in Weidengrün (`color.mark.kalkar-it`), und
  für Avatare gibt es ein flaches Bild mit der Buche klein im Hintergrund
  (`app-icon.html`, `product` "kalkar-it") (`mark.html`, `product` "blog",
  "horizont" bzw. "kalkar-it"). Kalkar IT ist kein Produkt der Familie und
  hat keine eigenen Farben; die Seite nimmt den Akzent Tinte.
  Kalkar Kompakt, die Bürger-App von Kalkar IT, ist seit 0.9.0 ein Produkt
  mit dem Akzent Backstein (entschieden, siehe unten): App-Icon das Rathaus
  Kalkar auf der Linie, die Glyphe zeichnet es im Strich. Gemarkung, der
  Git-Client für viele Repositories, ist seit 0.11.0 ein Produkt mit dem
  Akzent Heide (entschieden, siehe unten). Landbote, der RSS-Reader, ist
  seit 0.12.0 ein Produkt mit dem Akzent Altrhein (entschieden, siehe
  unten).
- **App-Icon:** illustriert (`web/partials/app-icon.html`). Die Bühne ist
  Himmel oben und Boden unten mit einer hellen Horizontlinie bei zwei
  Dritteln. Davor steht ein Gegenstand in drei Tönen mit dunkler Kontur (1,6
  von 100) und weichem Schatten nach rechts unten. Farben unter
  `color.product.<id>.icon`.
- **Plattform-Sätze:** `icons/export/<produkt>/` (iOS, watchOS, macOS,
  Android adaptiv mit monochrom, tvOS in Ebenen, Web). Erzeugt von
  `tool/export_icons.py` aus den Partials; Icons in den Apps nie von Hand
  zeichnen oder skalieren, sondern kopieren. Nach einer Änderung an Icon oder
  Farben das Skript neu laufen lassen.
- **Glyphe** für Kopf und Fuß unter 32 px:
  `web/partials/mark.html`, Strich 7 von 100, eckige Enden.
- **Favicon:** das App-Icon, wie auf dem Homescreen. Die Glyphe auf ihrem
  Feld nur, wenn ein Produkt sie ausdrücklich will (`$glyphFavicon` in
  `site/layouts/home.html`) oder kein App-Icon hat (Blog, Horizont,
  Kalkar IT).
- **Absender:** Jedes Produkt trägt in Fußzeile, Über-Dialog und Store-Text
  „ein Projekt von regetskcob“ mit der Glyphe.
- **UI-Ikonen:** Material Symbols **Sharp**, Strichstärke 300, als Subset
  (`flutter/fonts/MaterialSymbolsSharp-300.ttf`,
  `web/fonts/MaterialSymbols/…woff2`). Es enthält genau die Namen aus
  `icons/material-symbols.txt`, die Codepoints stehen in
  `icons/material-symbols.json`. Eine Zeile `name:fill` nimmt die gefüllte
  Form dazu (`name_fill`, etwa `star_fill`, `push_pin_fill`); gefüllt heißt
  „an“ (angeheftet, Favorit), nie Zierde. Fehlt ein Symbol: Namen in die Liste
  eintragen, dann `tool/build_symbols.py` neu laufen lassen (Anleitung im
  Kopf der Datei). Hat Material Symbols keins, zeichnet Horizont es selbst
  in dessen Raster und Strich (`tool/draw_symbols.py`, Umrisse in
  `icons/symbols/`, feste Codepoints ab `0x100000`), etwa `basket_woven`,
  `steak`, `pretzel` und `horseshoe`. Nie den ganzen Font bündeln. Die SVGs in
  `web/partials/icons.html` sind Platzhalter der Doku.

## Screenshots

Jeder Screenshot steht in seinem Geräterahmen: iPhone, Android, iPad,
MacBook, Fernseher oder Watch. Minimal, aber realistisch: echte Proportionen,
Kamera-Aussparung, Seitentasten, Standfuß. Keine Spiegelung, keine
Perspektive, kein Schatten, nur Schwarz und Aluminium. Titelleisten und
Steuerelemente im Rahmen haben die Größe, die sie auf dem echten Bildschirm
hätten.

## Entscheidungen (v0.2)

Vom Nutzer entschieden (regetskcob/horizont#1). Nicht wieder aufmachen,
ohne zu fragen:

- **Zwei Grün bleiben.** Tanne für Jagdaufseher, Bus (Lime) für Busclear.
  Im Dunkeln trägt Jagdaufseher ein leuchtendes Grün (#6CCB8A, Text
  #7ED399), kein blasses Mint.
- **Mona Sans** ist die Bedienschrift (SIL OFL 1.1, kostenlos, auch
  gewerblich und gebündelt in Apps nutzbar, nur nicht allein verkäuflich).
  Sie liegt mit Literata und Monaspace in `web/fonts/` (WOFF2) und
  `flutter/fonts/` (TTF/OTF).
- **Kennung statt Large Title auf iOS:** über dem kleinen Titel steht eine
  Kennung, der große iOS-Titel wird nicht genutzt.
- **Gelände** ist als einzige Ausnahme freigegeben: Panzergefecht hat im
  Dunkeln eigene Neutrale.
- **Tab-Bar mit Tönung statt Linie** (entschieden bei Busclear): Die
  2-px-Linie über dem gewählten Tab wirkte am Gerät wie ein Fehler. Das
  gewählte Ziel liegt auf `accent-tint` (Radius 6, keine Pille), die Tönung
  umschließt Icon und Wort und füllt nicht das ganze Feld. Icon 24 in
  `accent-text`, Wort halbfett in `text`.
- **Hauptaktion als FAB auf Touch** (entschieden bei der Umstellung von Busclear,
  regetskcob/Busclear#23): Auf Telefon und Tablet steht die eine
  Hauptaktion als schwebender Knopf, auf iOS wie auf Android. Oben in der
  Leiste neben Kennung, Titel und Symbolen war sie am iPhone kaum lesbar.
  Der FAB trägt sein Wort, auch am Telefon (entschieden am 16.11.2026 nach
  dem Umbau von Landbote, seit 0.15.0; vorher unter 600 nur das Symbol). Das
  Quadrat (56) mit Symbol und Tooltip bleibt, wo das Wort keinen Platz hat. Mit Zeiger (Mac, Windows, Linux) sitzt sie in der
  Werkzeugleiste, kein FAB.
- **Ein Umriss mit 3:1** (entschieden für v0.6.1): `line-strong` wurde
  dunkler, statt einen eigenen Rand für Bedienelemente einzuführen. Karten,
  Dialoge und Sheets tragen damit dieselbe, kräftigere Linie wie Felder und
  Knöpfe; die eine Umrissfarbe bleibt.

## Entscheidungen aus Busclear (v0.6.0 und danach)

Busclear ist die erste App auf Horizont. Was der Nutzer dort am Gerät
entschieden hat, gilt für alle folgenden Apps. Die Muster dazu mit Code
stehen in [docs/flutter.md](docs/flutter.md), „Referenz: Busclear“.

- **FAB neben einem Umschalter nur mit Symbol** (die Regel für den FAB steht
  oben unter „Hauptaktion als FAB auf Touch“; seit 0.15.0 trägt er sonst sein
  Wort). Ein Umschalter, der neben der Hauptaktion im FAB-Platz steht (Pause),
  trägt nie ein Wort, und die Hauptaktion daneben ist dann das Quadrat
  (`compact: true`). Beide stehen in einer Flucht und gleich hoch. Während eine Suche den Fokus hat,
  verschwinden sie.
- **Ansichten unten, Menü links.** Hat ein Bildschirm wenige gleichrangige
  Ansichten desselben Inhalts, bleiben sie auch auf dem Tablet unten als
  Tab-Bar. Das Menü (Werkzeuge, Daten) wird ab 600 zur Seitenleiste links,
  ein- und ausklappbar, der Zustand bleibt gespeichert. Links in der Leiste
  steht erst Zurück, dann der Umschalter der Seitenleiste. Mit Zeiger wird
  die Tab-Bar zum `SegmentedButton` in der Werkzeugleiste.
- **Suche in der Titelzeile.** Ab 600 sitzt das Suchfeld rechtsbündig in der
  AppBar statt als eigene Zeile darunter.
- **Das Menü heißt „Menü“**, nicht „…“ oder „Mehr“.
- **Expertenmodus statt Einstellungsseite für Fachfunktionen.** Ein Schalter,
  fest am Fuß des Menüs (in der Standardstufe auf eigener Fläche `sunken`
  mit Haarlinie oben, in der weichen ohne) und auf
  dem Startbildschirm. Ohne ihn sieht man nur die Alltagswerkzeuge in einer
  Gruppe „Werkzeuge“. Was Expertenmodus ist, legt die App fest und schreibt
  es in ihr README.
- **Unumkehrbares nur mit Bestätigung, in critical.** Eine Aktion, die nach
  außen wirkt und sich nicht zurücknehmen lässt (KNX: Aufnahme auf den Bus
  senden), steht nie als Hauptaktion im Akzent. Sie zeigt vorher einen
  Hinweis (warning) und fragt mit `showAdaptiveDialog` nach. Ihr Knopf ist
  ein `FilledButton` in `critical` mit Schrift in `on-critical`
  (`HorizontTheme.of(context).criticalButton`), der Bestätigungsknopf
  `destructive` (`horizontDialogAction(…, destructive: true)`).
- **Auswahl auf Karten:** Eine gewählte Karte trägt 2 px Akzent als Umriss
  und `accent-tint` als Fläche, dazu ein Häkchen oben rechts. Das ist die
  „Auswahl ist eine Linie“ für Karten, keine Ausnahme. In der weichen Stufe
  tragen Tönung und Häkchen die Auswahl, ohne den Rahmen.
- **Datenlisten nutzen die Seitenbreite.** `HzSize.textColumn` (720) gilt für
  Text, den man liest. Listen von Daten (Aufnahmen, Prüfergebnisse) gehen auf
  dem Tablet bis `HzSize.page` (1120), sonst bleibt rechts und links zu viel
  leer.
- **Startbildschirm in Systemweiß und -schwarz.** Der native Launch Screen
  kann keine Token-Farben, also liegen Icon und Fläche auf reinem Weiß bzw.
  Schwarz, vorgeflacht als PNG. Der Flutter-Splash danach nimmt dieselben
  Werte, sonst springt die Farbe beim Übergang.

## Weiche Stufe (0.10.0, Vorgabe in Apps seit 0.13.0)

Vom Nutzer entschieden beim Re-Design von Busclear (2.11.2026), damals als Wahl je Produkt.
Am 11.11.2026 hat der Nutzer sie zur Vorgabe aller Apps gemacht: Busclear (früher KNX Monitor)
wirkte damit ruhiger und weniger technisch als Landbote und Gemarkung. `buildHorizontTheme` baut
sie ohne Angabe, `style: HorizontStyle.standard` die schärfere Form. Webseiten, Landingpages und
die Doku bleiben in der Standardstufe; die weiche Stufe gibt es nur in Flutter.

- **Radien aus `soft`:** Box 16, Karte 14, Kachel 12, Bedienelement 8, Zeile der Seitenleiste 8,
  Sheet 22. Sie ersetzen 6, 10 und 16. Bedienelemente hatten bis 0.13.1 Radius 12; mit Zeiger
  (Höhe 28) wurden Felder und Knöpfe damit zu Pillen, deshalb gilt seit 0.13.2 auf Touch wie mit
  Zeiger 8 (entschieden am 12.11.2026, regetskcob/horizont#30). 12 (`soft.tile`) bleibt für
  Kacheln und Hinweis-Boxen einer App, die keine Bedienelemente sind.
- **Pillen-Chips** statt Radius 2, Auswahl als Tönung.
- **Umrisse in `line`** statt `line-strong`, die Ordnung kommt vom getönten Grund. Der Fokus bleibt
  2 px im Akzent. Diese Abweichung nimmt in Kauf, dass Felder und Knöpfe die 3:1 aus WCAG 1.4.11
  nicht über den Umriss erreichen.
- **Kennung in Mona Sans,** Seitentitel 22 fett, keine Linie unter dem Kopf.
- **Auswahl als Tönung** ohne die 2-px-Linie, in Listen wie in der Seitenleiste. Der Zustand geht
  als `selected` an den Screenreader; in der Seitenleiste stehen Symbol und Wort dazu in
  `accent-text` und halbfett.
- **Zähler in Mona Sans** mit Tabellenziffern (`HorizontTheme.count`). Monaspace bleibt für das,
  was gemessen wird: Werte, Adressen, Zeiten, Hashes.
- **Seitenleiste nach Busclear** (`HorizontSidebar`): auf `surface` mit Haarlinie, Zeilen
  eingerückt mit Radius 8, ruhige Zeilen in `text-muted`, Gruppentitel in Mona-Sans-Versalien,
  ohne Lockup im Kopf, der Fuß (etwa der Expertenmodus) ohne eigene Fläche. Zeilen bleiben 44 hoch
  auf Touch (Busclear hatte 38), 32 mit Zeiger.
- **Eigene Farben** nur als Token (`color.product.<id>.soft`). Ein Gastgeber behält seine Neutralen.

## Gehobene Stufe (0.29.0, Wahl je App)

Vom Nutzer entschieden am 27.12.2026 für Busclear und Kalkar Kompakt, eine bewusste Ausnahme von
„Linien statt Schatten“. `buildHorizontTheme(…, style: HorizontStyle.lifted)` baut sie auf der
weichen Stufe auf; Farben, Kennung, Zähler, Auswahl und Seitenleiste bleiben wie dort. Vorgabe in
Apps ist weiter die weiche Stufe, Webseiten bleiben in der Standardstufe. Eine weitere App bekommt
sie nur auf Entscheidung des Nutzers.

- **Karten heben sich ab:** zwei Schatten in Schwarz aus `lifted` statt eines Umrisses, ein weiter
  weicher und ein schmaler unter der Kante. Das gilt auch für Dialoge und Menüs. Im Dunkeln, wo ein
  Schatten kaum zu sehen ist, trägt die Karte dazu die Haarlinie in `line`, bei „Kontrast erhöhen“
  die in `line-strong`.
- **Radien aus `lifted`:** Karte 20, Kachel und Feld 14, Blatt 28. Felder mit Zeiger bleiben bei 8,
  sonst würden sie in Höhe 28 zu Pillen.
- **Kapsel-Knöpfe.** Der zweite Knopf (`OutlinedButton`) ist getönt statt umrandet, auch der FAB ist
  eine Kapsel.
- **Auswahl** nur als Tönung, bei „Kontrast erhöhen“ dazu 2 px Akzent. Eine Linie auf einer Karte
  hat sonst immer eine Bedeutung (`mark`, etwa ein Alarm in `critical`).
- **Abschnittstitel** in `title-3` und `accent-text` statt der Kennung, der Zähler leise daneben.
- **Blätter** liegen auf `bg`, damit Karten sich auch dort abheben, und schließen über einen runden
  Knopf neben dem Griff (`showHorizontSheet`).

## Entscheidungen für 0.9.0

Vom Nutzer entschieden bei der Durchsicht vor v1.0 (28.10.2026):

- **Feldseite ohne Menü.** Den Kopf einer Landingpage bildet der Horizont;
  `feld/head.html` mit Menü rechts ist entfallen.
- **Kalkar Kompakt ist ein Produkt** mit eigenem Akzent Backstein (aus dem
  Rathaus Kalkar). Kalkar IT selbst bleibt ohne Akzent (Tinte).
- **Gemarkung ist ein Produkt** mit dem Akzent Heide (Heidekraut am
  Niederrhein). Blau wäre naheliegend, ist aber die Datenrampe (Graben),
  die Gemarkung in Heatmaps nutzt. App-Icon: ein Wegweiser an der
  Weggabelung der Feldwege, die Arme zeigen auseinander wie Branches
  (ein Grenzstein war im Entwurf zu nah am Grabstein).
- **Landbote ist ein Produkt** mit dem Akzent Altrhein (entschieden am
  11.11.2026 für 0.12.0), ein Petrol nach dem stillen Wasser der
  Altrheinarme. Es bleibt grüner als die blaue Datenrampe (Graben) und
  blauer als Tanne. App-Icon und Glyphe: ein Briefkasten auf seinem Pfosten
  am Feldrand, die Fahne gehoben, also neue Post. Ohne Landingpage steht
  Landbote noch nicht auf der Flurkarte.
- **Teaser- und Social-Bilder sind Bilder** wie App-Icons: Schatten und
  Verläufe sind dort erlaubt. Farben, Schrift und Radien kommen trotzdem aus
  den Tokens.
- **Erst 0.9, dann 1.0.** 0.9.0 holt, was die Apps selbst gebaut hatten, ins
  System. v1.0.0 kommt, wenn alle Projekte am selben Tag hängen und es eine
  Weile läuft; ab 1.0 brechen Änderungen nur mit einem Major-Sprung.
- **Symbolknöpfe in Textfarbe.** Zurück, Suchen, Aktualisieren und die
  Aktionen der Leiste nehmen `text`, nicht den Akzent; ein Symbolknopf ist
  akzentfarben nur als gewählter Umschalter. Mit Tinte fiel der Unterschied
  nicht auf, mit Backstein und Signalgelb schon.
- **Browserleiste im Seitengrund.** `theme-color` von Web-Apps und Seiten ist
  `bg` (hell #FAFAF7, dunkel #121311, je per `media`), nicht der Akzent und
  nicht Systemweiß; die Leiste geht in die Seite über.
- **Fernseher nach Horizont.** Auch Panzergefecht vergrößert auf dem
  Fernseher um 1,5 (`tv.type-scale`) und hält den sicheren Rand 60/80.
- **Bausteine statt Nachbau.** Bauen zwei Apps dasselbe Muster selbst, kommt
  es ins Paket (0.9.0: `HorizontFact`, `HorizontTitle`,
  `HorizontSelectable`, `HorizontSelectableCard`, `HorizontNotice`,
  `HorizontPrimaryAction`, `HorizontSheetActions`,
  `showHorizontMessage`, der einklappbare `HorizontSectionHeader`,
  `HorizontEmptyHint` mit Status). Was nur eine App braucht (der
  TV-Fokusrahmen von Panzergefecht, der Board-Kopf von Busclear), bleibt
  dort, bis eine zweite es braucht.

## Horizont 2.0: Leitplanken statt Produktentscheidungen

Vom Nutzer am 16.11.2026 entschieden: Der Plan in [docs/horizont-2.md](docs/horizont-2.md) wird
umgesetzt, wie er dort steht. Horizont hält die Leitplanken, die Produkte ihre Entscheidungen.

- **Ein Produkt legt sich selbst an.** Akzent, eigene Neutrale, Glyphe und App-Icon stehen im
  Repository des Produkts: `tool/horizont/horizont.product.json` (Aufbau wie ein Eintrag unter
  `color.product`), `tool/horizont/mark/` (SVG-Quellen) und `lib/theme/product.dart` (die
  `HorizontProduct`-Konstante mit ihrer `HorizontGlyph`; bei Panzergefecht `lib/src/ui/product.dart`
  neben dem Theme). Die Plattform-Sätze der Icons liegen wie
  bisher in den Plattformordnern der App.
- **Horizont prüft, es bestimmt nicht:** `expectProductHoldsContrast(product)` aus
  `package:horizont/testing.dart` läuft als Test im Produkt; `tool/export_product.py <id> --check`
  prüft dasselbe an den Tokens.
- **Stand:** Seit 0.16.0 ist `HorizontProduct` eine Klasse. Landbote, Gemarkung, Panzergefecht,
  Busclear und Kalkar Kompakt legen sich selbst an; Streuwerk nutzt das Paket nicht und hält nur
  die Dateien unter `tool/horizont/`. Kalkar IT folgt mit der Web-Schicht. Jagdaufseher bleibt
  vorerst in Horizont (vom Nutzer am 16.11.2026 zurückgestellt).
  `color.product`, `[data-product]`, die Produktzeichen in `mark.html` und `app-icon.html` und die
  `HorizontProduct.<name>` bleiben in Horizont stehen, bis alle umgezogen sind; erst `v2.0.0`
  nimmt sie heraus. Bis dahin wird eine Produktfarbe an beiden Stellen geändert.
- **Kein neues Produkt mehr in `color.product`.** Ein neues Produkt legt sich von Anfang an selbst
  an.
- Die Gestaltung aus Abschnitt 2 des Plans (Flächen wie Äcker, Kennung einmal je Ebene, Lesen in
  Literata, Zahlen tragen, Raum statt Linie, Mindestgrößen, Umriss 3:1 in der weichen Stufe) ist
  mit freigegeben und kommt mit dem Paket 2.0; bis dahin gelten die Regeln oben.

Über dem Plan steht das Manifest, am 15.11.2026 als Grundlage für 2.0 angenommen:
[docs/manifest.md](docs/manifest.md) („Niederrheinisches Software-Design“): für wen gebaut wird und
welche Grundsätze daraus folgen, auch für schlechten Empfang.

Neue offene Fragen kommen als Issue mit dem Label `question` und werden vom
Nutzer entschieden, nicht von der Sitzung.

## Arbeitsweise in diesem Repository

- Werte nur in `tokens/horizont.json` ändern. CSS (`web/css/tokens.css`)
  und Doku lesen sie von dort.
- Aufbau: `tokens/` (Quelle), `web/` (wiederverwendbare Web-Schicht: CSS,
  Partials, Schriften), `flutter/` (das Paket `horizont` mit Schriften,
  Showcase-App unter `flutter/example/` und Tests), `icons/` (Liste und
  Codepoints der Symbole, eigene Symbole, App-Icons), `tool/`
  (`generate_tokens.dart`, `build_symbols.py`, `draw_symbols.py`,
  `subset_fonts.py`, `export_icons.py`), `site/` (nur die
  Dokumentationsseite).
- Nach jeder Änderung an `tokens/` oder `icons/`:
  `dart run tool/generate_tokens.dart`, dann `cd flutter && flutter test`.
  Die Kontrasttests sind die AA-Prüfung des ganzen Systems. Schlägt einer
  fehl, wird der Token korrigiert, nicht der Test. Goldens nach einer
  bewussten Änderung mit `cd flutter/example && flutter test
  --update-goldens` neu erzeugen und ansehen.
- Jede Änderung, die Apps oder Seiten betrifft, kommt in
  [CHANGELOG.md](CHANGELOG.md) unter die nächste Version.
- Versionen: Tokens (`version` im JSON), Paket (`flutter/pubspec.yaml`) und
  Git-Tag (`v0.9.1`) laufen gemeinsam. Die Apps hängen an einem Tag, nie an
  `main`. Hugo hängt die
  Ordner per `module.mounts` ein (`hugo.toml`).
- Lokal ansehen:
  `hugo server --baseURL http://localhost:1313/horizont/`
- Prüfen vor jedem Commit: hell und dunkel, 375 px Breite ohne horizontalen
  Überlauf, keine Konsolenfehler. Bei Lockups und Faktenlisten die
  Grundlinien nachmessen, nicht nur ansehen.
- **Jeder Push auf `main` geht sofort live** (GitHub Pages, Projektseite
  unter `/horizont/`). Vor dem Push ausdrücklich nachfragen.
- Commit-Nachrichten auf Englisch, Betreff als Satz, im Text das Warum.
  Code-Kommentare englisch, Oberflächentexte deutsch. Keine Geburtsdaten,
  Wohnorte oder andere persönlichen Angaben in Texten.
- **Hugo:** Landingpages und Blog setzen sich aus den Partials unter
  `web/partials/` (Lockup, Geräterahmen, Kennung, Badge, Symbol, Fakten,
  Feldseite, Horizont und Flurkarte, Lightbox) und den Shortcodes unter `web/shortcodes/` (`hz-device`,
  `hz-kennung`, `hz-badge`, `hz-symbol`, `hz-facts`, `hz-karte`) zusammen, nie aus
  nachgebautem HTML. Die Mounts stehen in `docs/web.md`. Fehlt ein Baustein,
  kommt er hierher, nicht in die Seite.
- **Wer Horizont nutzt:** die Apps Busclear (`regetskcob/Busclear-Source`,
  App, Landingpage `site/` und Teaser `teaser/`), Jagdaufseher
  (`regetskcob/jagdaufseher`, App und Web; die Landingpage ist seit
  22.10.2026 offline und das Projekt nicht auf der Flurkarte), Panzergefecht
  (`regetskcob/wargame`, Spiel mit TV und Watch, Landingpage `site/`) und
  Kalkar Kompakt (`Kalkar-IT-Solutions/kalkar-kompakt`), Gemarkung
  (`regetskcob/gemarkung`, Desktop und VS Code), Morgenausgabe
  (`Kalkar-IT-Solutions/morgenausgabe`, RSS-Reader, früher Landbote), dazu der Blog
  (`regetskcob/regetskcob.github.io`), die Seite von Kalkar IT
  (`Kalkar-IT-Solutions/landing-page`) und die Vorschau unter `/preview/`
  (`regetskcob/preview`). Busclear ist die Referenz für die anderen Apps.
  Welchen Tag ein Projekt nutzt, steht nur dort (`ref:` in `pubspec.yaml`,
  `go.mod`), nicht hier: Versionsangaben in dieser Datei veralten. Ziel ist,
  dass alle Projekte am selben Tag hängen; ein neuer Tag wird in allen
  gehoben (`hugo mod get github.com/regetskcob/horizont@<tag>` bzw. `ref:`).
