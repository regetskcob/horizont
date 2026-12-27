# Änderungen

Jede Version gilt zugleich für Tokens (`tokens/horizont.json`), das
Flutter-Paket (`flutter/pubspec.yaml`) und den Git-Tag. Apps und Seiten hängen
an einem Tag; unter „Heben“ steht, was beim Wechsel zu tun ist.

## 0.29.0

### Neu

- **Gehobene Stufe** (`HorizontStyle.lifted`, nur Flutter, zur Wahl): Karten, Dialoge und Menüs mit
  weichem Schatten statt Umriss, Kapsel-Knöpfe, Blätter auf dem Seitengrund, Abschnittstitel in
  `accent-text`. Sie baut auf der weichen Stufe auf, die in Apps die Vorgabe bleibt. Werte unter
  `lifted` in den Tokens (`HzLifted`).
- **`HorizontCard`** und `horizontCardShape`, `horizontCardRadius`, `HorizontLiftedBorder`: eine
  Karte, die der Stufe des Themes folgt, mit `selected` und `mark`.
- **`showHorizontSheet`** und **`HorizontCloseButton`:** ein Blatt mit Griff und rundem
  Schließen-Knopf in einer Zeile, in jeder Stufe.
- Die Beispiel-App schaltet zwischen den Stufen um und zeigt eine Seite „Flächen“.

### Heben

- **Alle Apps:** nur den Tag, an der weichen und der Standardstufe ändert sich nichts. Wer selbst
  über `HorizontStyle` mit `switch` verzweigt, ergänzt `lifted`.
- **Busclear, Kalkar Kompakt:** `style: HorizontStyle.lifted` setzen und die eigenen Fassungen von
  Karte, Blatt, Schließen-Knopf und Abschnittstitel durch die des Pakets ersetzen. Felder haben mit
  Zeiger Radius 8, auf Touch 14.

## 0.28.0

### Geändert

- **Landbote heißt jetzt Morgenausgabe** (der Name war im App Store vergeben; die id bleibt
  `landbote`). Das App-Icon behält den Briefkasten und bekommt die gerollte Morgenzeitung in der
  Klappe und ein warmes Morgenlicht am Horizont (`obj.paper`, `obj.paperLight`, `obj.paperDark`,
  `obj.dawn`). Briefkasten und Zeitung stehen zusammen in der Mitte, die Rolle kommt aus der Klappe.
- **App-Icon Panzergefecht:** Gezeichnet wie das Schwesterspiel Bahnbaron: dunkles Nachtfeld mit
  rundem Hof, der Horizont als Erdweg mit Spurrillen, darauf der Keiler aus dem Spiel von der
  Seite (Keilturm, Rohr mit Rauchabsauger, Streifen in Signalgelb), flach ohne Umriss und
  Schatten. Die Variante `top` (Draufsicht) entfällt. Im Top-Shelf steht der Name hell und in
  normaler Schreibweise. Heben: `tool/store/horizont_icons.py` in Panzergefecht.

- **Hugo 0.156 oder neuer:** Die Web-Partials lesen Daten über `hugo.Data` statt `site.Data`, das
  Hugo entfernt hat. Die Dokumentation baut mit Hugo 0.172.4.

### Heben

- Hugo ab 0.156 verwenden (auch in den Workflows) und in eigenen Vorlagen `site.Data` durch
  `hugo.Data` ersetzen.

## 0.27.0

### Geändert

- **Flutter 3.50.1 und `material_ui`:** Das Paket baut mit Flutter 3.50.1 und importiert
  `package:material_ui/material_ui.dart` und `package:cupertino_ui/cupertino_ui.dart` statt
  `package:flutter/material.dart` und `cupertino.dart` (ab 3.50.1 veraltet). Typen wie
  `ThemeData` oder `SnackBar` stammen damit aus `material_ui`.

### Heben

- **Alle Flutter-Apps:** Tag heben, CI auf Flutter 3.50.1, `material_ui` (und bei Bedarf
  `cupertino_ui`) in die `pubspec.yaml`, alle Importe von `flutter/material.dart` und
  `cupertino.dart` umstellen, Lokalisierungs-Delegates aus `material_ui` nehmen (Vorlage:
  streuwerk `fa16c82`). Ohne Umstellung passen die Typen aus Horizont nicht mehr zu denen
  der App.

## 0.26.2

### Geändert

- **Knopf am Daumen:** feste Breite (`--action-w`, 180 px); die Linie endet einen Randabstand
  davor, links vom Knopf ist also so viel Luft wie rechts.

### Heben

- **Kalkar IT (Landingpage):** Tag heben.

## 0.26.1

### Geändert

- **Knopf der Horizontlinie unter der Linie:** `action` sitzt rechts unter der Linie mit
  12 px Abstand, die Linie behält ihre volle Länge; die Leiste wird um den Knopf höher. Am
  Daumen (Linie unten) bleibt er am Ende der Linie auf ihrer Höhe.

### Heben

- **Kalkar IT (Landingpage):** Tag heben.

## 0.26.0

### Neu

- **Knopf am Ende der Horizontlinie:** `"action" (dict "url" … "label" … "icon" …)` im
  Partial `horizont/nav/horizon.html` setzt einen Knopf rechts auf die Höhe der Linie; die
  Linie endet davor (wie beim Sprachumschalter). Für eine Anmeldung oder einen Aufruf, statt
  eines eigenen Knopfes über der Linie.

### Heben

- **Kalkar IT (Landingpage):** Tag heben, „Zum Kundenportal“ als `action` übergeben und den
  eigenen Knopf entfernen.
- **Alle anderen:** nur den Tag heben.

## 0.25.0

### Geändert

- **Kennungen ohne Großbuchstaben:** Kennungen, Seitenleisten-Labels, Fakten- und
  Tabellenköpfe stehen in normaler Schreibweise und fett (700, Laufweite 0,02 em) statt in
  Versalien. Token `type.kennung.upper` ist `false`; `HorizontKennung` und
  `HorizontSectionHeader` setzen den Text nicht mehr groß. Im Web gilt das für `.hz-kennung`,
  `.hz-facts dt`, `.hz-table th`, Tick-Beschriftungen, „Zurück“ und den Hinweis am Läufer.

### Heben

- **Alle:** Tag heben. Texte, die als Kennung stehen, so schreiben, wie sie erscheinen sollen
  („Im Aufbau · Kalkar“), nicht in Großbuchstaben. Eigene Regeln mit `text-transform:
  uppercase` für Kennungen entfernen.

## 0.24.0

### Geändert

- **Kalkar-IT-Glyphe:** ein aufgeklappter Laptop auf der Linie statt des Prompts „>“, die
  Zeichnung des Icons (MacBook auf dem Schreibtisch) als Glyphe. Web:
  `partial "horizont/mark.html" (dict "product" "kalkar-it")`; Flutter neu:
  `HorizontGlyphs.kalkarIt`.

### Heben

- **Kalkar IT (Landingpage):** Tag heben; der Läufer der Horizontlinie wird zum Laptop.
- **Kundenportal (Redaktion):** Tag heben, als Zeichen `HorizontGlyphs.kalkarIt` nehmen.
- **Alle anderen:** nur den Tag heben, sonst ändert sich nichts.

## 0.23.0

### Geändert

- **Kalkar-IT-Icon:** Der Schreibtisch ist jetzt Eiche (`obj.desk` #B8956A statt #55493B),
  passend zum Eichentisch im Hero der Landingpage und den Instagram-Kacheln.

### Heben

- **Kalkar IT (Landingpage):** Tag heben; das Icon im Kopf zeigt den neuen Tisch. Profilbild
  von @kalkar.it neu exportieren.
- **Alle anderen:** nur den Tag heben, sonst ändert sich nichts.

## 0.22.0

### Neu

- **Symbole für Textformatierung:** `HorizontSymbols.formatBold`, `formatItalic`,
  `formatListNumbered` und `formatQuote` (Material Symbols Sharp, wie die übrigen). Redaktion
  braucht sie für die Werkzeugleiste des Markdown-Editors.

### Heben

- **Redaktion:** Tag heben, in der Markdown-Leiste die Buchstaben durch die Symbole ersetzen.
- **Alle anderen:** nur den Tag heben, sonst ändert sich nichts.

## 0.21.0

### Geändert

- **Das Bild von Kalkar IT Solutions** (Avatar, Favicon, Social-Media-Profil) zeigt ein
  aufgeklapptes MacBook auf einem Schreibtisch, auf dem Bildschirm das Rathaus von Kalkar Kompakt.
  Der Boden ist die Tischplatte, ohne Horizontlinie und ohne Buche; der Prompt entfällt. Neue
  Tokens `color.mark.kalkar-it.icon.obj.desk`.

### Heben

- **Kalkar IT:** `hugo mod get github.com/regetskcob/horizont@v0.21.0`.
- **Blog, Busclear, Panzergefecht, Apps:** nur den Tag heben, sonst ändert sich nichts.

## 0.20.1

### Behoben

- **Der Ort-Knopf und die Suche der Horizontlinie nehmen wieder Klicks an.** Mit Skript lag die
  Liste der Kapitelmarken über der ganzen Leiste und fing die Klicks ab (seit 0.19.0).

### Heben

- **Blog, Kalkar IT, Busclear, Panzergefecht:** `hugo mod get github.com/regetskcob/horizont@v0.20.1`.
- **Apps:** nur den Tag heben.

## 0.20.0

### Neu

- **Eigentümer auf der Flurkarte:** `tokens/flur.yaml` kennt `owners` (Name, Seite, Pfad) und je
  Gemarkung `owner`. Die Karte zeigt Produkte mit Eigentümer in einer eigenen Gruppe unter dessen
  Namen, der zu seiner Seite führt. Busclear und Panzergefecht gehören jetzt zu Kalkar IT Solutions
  (kalkar-it.de/#arbeiten); Horizont bleibt unter „Projekte“.

### Heben

- **Blog, Kalkar IT, Landingpages:** `hugo mod get github.com/regetskcob/horizont@v0.20.0`.
- **Apps:** nur den Tag heben.

## 0.19.1

### Geändert

- Automatische Kapitel (`marks "auto"`) zeigen bei wenig Platz das gekürzte Wort statt ihrer
  Position als Zahl, und eine alte Kennung „02 — Funktionen“ verliert die Nummer. Seiten, die
  `short` selbst mitgeben, sollten dort ebenfalls ein Wort setzen, keine Zählung.

### Heben

- **Blog, Kalkar IT, Landingpages:** `hugo mod get github.com/regetskcob/horizont@v0.19.1`.
- **Apps:** nur den Tag heben.

## 0.19.0

### Neu

- **Die Horizontlinie spricht in Worten** (`horizont/nav/horizon.html`): Der Ort steht über dem
  Anfang der Linie als Knopf („regetskcob / Blog ▾“) und öffnet die Flurkarte wie das Zeichen; mit
  `link` ist er ein Link nach Hause. Neu ist `search` (`url`, `label`): eine Suche am Ende der Linie,
  am Telefon nur die Lupe. Marken können `new` tragen, eine Zahl mit Punkt im Akzent.
- Kapitelwörter unter der Linie stehen in Mona Sans in Lesegröße statt in kleinen Versalien.

### Geändert

- Der Hinweis neben dem Zeichen beim Überfahren entfällt, der Ort-Knopf ersetzt ihn. Mit Ort oder
  Suche ist die Leiste höher (92 px, am Telefon 84 px).

### Heben

- **Blog, Kalkar IT, Landingpages:** `hugo mod get github.com/regetskcob/horizont@v0.19.0`. Wer eine
  Suche hat, gibt `search` mit.
- **Apps:** nur den Tag heben.

## 0.18.1

### Behoben

- **Wizard bei großer Schrift und am schmalen Telefon:** Unter 600 px stehen „Zurück“ und der
  Hauptknopf in einem Umbruch statt fest nebeneinander, eine Ablehnung steht darüber. Der Kopf
  (Kennung, Titel, Erklärsatz) scrollt mit dem Inhalt; nur „Schließen“ bleibt stehen. Vorher lief
  der Fuß bei einem langen Wort oder doppelter Schrift über den Rand, und ein langer Erklärsatz
  ließ dem Schritt keinen Platz. Gefunden beim Einbau in Busclear (375 px, Textgröße 2).

### Heben

- `ref: v0.18.1`. Nichts zu tun.

## 0.18.0

### Neu

- **Wizard für Flutter:** `HorizontWizard`, `HorizontWizardStep` und `showHorizontWizard` für
  Aufgaben in wenigen Schritten, die etwas anlegen. Mit Zeiger und ab 600 px ein Dialog mit
  den Schritten links, auf dem Telefon ganzseitig mit dem Schritt als Kennung. Jeder Schritt
  prüft vor dem Weitergehen; eine Ablehnung steht als kritische Statuszeile (Wort, Zeichen,
  Farbe) neben den Knöpfen. Nach einem Schritt, der etwas anlegt, führt kein Weg zurück.
  Herkunft: der Wizard von Streuwerk, jetzt für Busclear und die anderen Apps.

### Heben

- `ref: v0.18.0`. Nichts zu tun; eigene Wizards einer App auf `HorizontWizard` umstellen, wenn
  sie ohnehin angefasst werden (Muster: `docs/flutter.md`, „Bausteine“).

## 0.17.1

### Behoben

- **Flurkarte am Handy:** Bis 640 px füllt die Karte den ganzen Bildschirm statt als Kasten
  über der Seite zu stehen, und der Kopf bricht um: der Ort in einer Zeile, „Zurück“ und
  „Schließen“ darunter. Vorher schob ein langer Ortsname „Schließen“ über den rechten Rand.

### Neu

- **Flurkarte: Kachel „Startseite“** als erste Parzelle der Gemarkung. Der Link in der
  Überschrift war nicht als Link zu erkennen, und von der Karte führte kein sichtbarer Weg
  nach Hause.

### Heben

- Nur Web: `hugo mod get github.com/regetskcob/horizont@v0.17.1`. Apps müssen nicht heben.

## 0.17.0

### Neu

- **Silhouetten der Landschaft** für die Web-Seiten: `horizont/silhouette.html` (eine Form:
  Kopfweide, Pappelreihe, Deich mit Schafen, Turmmühle, Buche, Kirchturm) und
  `horizont/landschaft.html` (ein Streifen Land mit mehreren Formen auf der Horizontlinie).
  Farben aus den Tokens, im Dunkelschema die Abendsilhouette. Entstanden mit dem Redesign des
  Blogs; Kalkar IT kann Buche und Rathaus damit gegen die gemeinsamen Formen tauschen.

### Heben

- **Blog, Kalkar IT und Landingpages:** `hugo mod get github.com/regetskcob/horizont@v0.17.0`; nichts muss sich ändern.
- **Apps:** nur den Tag heben, das Flutter-Paket ist unverändert.

## 0.16.0

Der erste Schritt von 2.0 (`docs/horizont-2.md`, vom Nutzer am 16.11.2026 freigegeben): Produkte
legen sich selbst an. Was Horizont über die Produkte weiß, bleibt bis 2.0 stehen;
`HorizontProduct.<name>`, `.values` und `.name` gibt es weiter. Was nur ein Enum kann, entfällt: ein
`switch` über alle Produkte ohne `default`, `.index` und `values.byName`. Keine der Apps nutzt das.

### Neu

- **`HorizontProduct` ist eine Klasse** mit öffentlichem `const`-Konstruktor statt eines erzeugten
  Enums. Ein Produkt legt sich in seinem Repository an (`id`, `displayName`, `accentName`, `light`,
  `dark`, dazu wahlweise `neutralDark`, `softLight`, `softDark` und `mark`). Die bisherigen
  `HorizontProduct.<name>` und `HorizontProduct.values` gibt es weiter, sie entfallen mit 2.0 bis
  auf `regetskcob` (Dachmarke).
- **`HorizontGlyph`**: die Glyphe eines Produkts als Pfad im Raster 100 × 100. `HorizontMark` und
  `HorizontLockup` zeichnen sie aus `product.mark`; ohne Glyphe steht nur die Linie.
- **`expectProductHoldsContrast(product)`** und `productContrastProblems(product)` in
  `package:horizont/testing.dart`: die Leitplanken für Akzent und eigene Neutrale, als Test im
  Repository des Produkts; mit `hosts:` auch auf den Neutralen eines Gastgebers.
- `HzAccent` und `HzNeutrals` sind exportiert. `tool/export_product.py` kennt `--no-icons`.

### Heben

- **Landbote, Gemarkung, Panzergefecht, Busclear, Kalkar Kompakt:** Produkt im eigenen Repository anlegen
  (`tool/horizont/horizont.product.json` und `mark/` aus `tool/export_product.py <id>
  tool/horizont --no-icons`, daneben `lib/theme/product.dart`), `HorizontProduct.<name>` durch die
  eigene Konstante ersetzen, ein Test mit `expectProductHoldsContrast` (Busclear mit
  `hosts: HorizontHost.values`, es läuft in Home Assistant).
- **Streuwerk:** nutzt das Paket nicht; nur `tool/horizont/` übernehmen.
- **Jagdaufseher:** nur den Tag heben.

## 0.15.0

Erste Bausteine aus dem Manifest „Niederrheinisches Software-Design“ (`docs/manifest.md`), zuerst in
Landbote gebaut (regetskcob/landbote#3).

### Neu

- **`HorizontHorizon(value:)`**: der Horizont unter dem Kopf einer Ansicht, 2 px, der linke Teil im
  Akzent für einen Anteil (Gelesenes, Lesefortschritt, Zeitbudget). Als `AppBar.bottom` statt der
  Haarlinie.
- **`HorizontLage(text, status:, icon:, trailing:)`**: die Zeile direkt unter dem Kopf, die sagt, wie
  aktuell die Ansicht ist („Aktuell · abgeglichen 08:12“, „Kein Empfang. Stand 08:12“). Ruhig in
  Nebentext, auf der Tönung nur bei warning und critical. Sie ersetzt den Kreisel in der Leiste.
- **`HorizontDot`**: der Punkt für Neues und Ungelesenes im Akzent, nie als einziges Zeichen.
- **`docs/manifest.md`** (für wen gebaut wird, neun Grundsätze) und **`docs/horizont-2.md`** (Plan für
  2.0, Entwurf). **`tool/export_product.py`** packt, was Horizont über ein Produkt weiß, für dessen
  Repo und prüft die Kontraste des Akzents (`--check`).

### Geändert

- **Die Hauptaktion trägt ihr Wort, auch am Telefon** (entschieden am 16.11.2026 nach dem Umbau von
  Landbote). `HorizontPrimaryAction.fab(context)` ist jetzt immer `extended`; das Quadrat mit Symbol
  und Tooltip gibt es mit `fab(context, compact: true)`.

### Heben

- **Landbote, Gemarkung:** eigene Lage-Zeile, Horizont und Punkt durch die Bausteine ersetzen.
- **KNX Monitor:** Neben der Hauptaktion steht dort der Umschalter (Pause); beide bleiben Quadrate,
  also `fab(context, compact: true)`.
- **Alle anderen:** prüfen, ob das Wort neben dem FAB Platz hat, sonst `compact: true`.

## 0.14.0

Streuwerk ist ein Produkt (regetskcob/streuwerk#4).

### Neu

- **Produkt `streuwerk`** mit dem Akzent **Pflaume** (hell `#8A2E61`, dunkel `#E39BBF`), nach den
  Streuobstwiesen am Niederrhein; klar getrennt von Heide (Gemarkung) und vom Status `critical`.
- **Marke und App-Icon:** ein Saatsack aus Jute auf der Linie, Körner in Pflaume nach allen
  Seiten gestreut – ein Beitrag, verteilt auf viele Kanäle. Icons unter `icons/export/streuwerk/`.

### Heben

- **Streuwerk:** `product` in `lib/app.dart` auf `HorizontProduct.streuwerk`, macOS-Icon aus
  `icons/export/streuwerk/macos/` übernehmen.
- Alle anderen: nur den Tag heben.

## 0.13.2

Bedienelemente der weichen Stufe sind keine Pillen mehr (regetskcob/horizont#30).

### Geändert

- **Token `soft.control` ist 8 statt 12** (`HzSoft.control`), auf Touch wie mit Zeiger. Mit
  Zeiger sind Felder und Knöpfe 28 hoch; Radius 12 war dort fast die halbe Höhe, und sie wirkten
  wie Pillen. Betrifft Felder, `HorizontFieldDropdown`, Filled-, Outlined-, Text- und
  Segment-Knöpfe. Pillen bleiben in der weichen Stufe nur die Chips.

### Neu

- **Token `soft.tile`** (12, `HzSoft.tile`): Radius für Kacheln und Hinweis-Boxen einer App, die
  keine Bedienelemente sind. Es ist der Wert, den `soft.control` bis 0.13.1 hatte.
- **`HorizontTheme.controlRadius`:** der Radius eines Bedienelements nach der Stufe (weich 8,
  sonst 6), für alles, was neben Feldern und Knöpfen steht.

### Heben

- Wer `HzSoft.control` für eigene Flächen liest, entscheidet: Steht die Fläche in einer Reihe mit
  Feldern und Knöpfen, nimmt sie `HorizontTheme.of(context).controlRadius` und wird damit 8.
  Soll sie 12 behalten (Kachel, Hinweis-Box), nimmt sie `HzSoft.tile`.
- **Busclear:** `Radii.md` in `lib/theme/tokens.dart` auf `HzSoft.tile` stellen, sonst schrumpfen
  die Kacheln und Boxen von 12 auf 8.
- **Gemarkung, Streuwerk:** `Styles.controlRadius` durch `HorizontTheme.controlRadius` ersetzen.

## 0.13.1

### Geändert

- **Flurkarte:** Die Busclear Box steht nicht mehr als „Vorschau“ auf der Karte (`tokens/flur.yaml`),
  nur noch als „Raspberry Pi“. Image, Anleitung und App-Einrichtung sind da.

### Heben

Nur den Tag heben; an Tokens, Paket und Partials ändert sich sonst nichts.

## 0.13.0

Die weiche Stufe wird die Vorgabe in Apps, und die Seitenleiste kommt ins Paket. Vorbild ist
Busclear (früher KNX Monitor), das damit ruhiger und weniger technisch wirkt.

### Neu

- **`HorizontSidebar`** mit `HorizontSidebarLabel` (Gruppentitel mit Zähler und Aktionen) und
  `HorizontSidebarItem` (Symbol, Wort, Zähler, Schalter oder Badge, Einzug, leise oder kritisch,
  Tooltip; 44 hoch auf Touch, 32 mit Zeiger). Fester Fuß, der Rest scrollt. Sie ersetzt die
  Leisten, die Busclear, Landbote und Gemarkung je selbst gebaut haben.
- **`HorizontTheme.style`** und `soft`: Komponenten, die Material nicht themt, zeichnen sich nach
  der Stufe.
- **`HorizontTheme.count`:** der Stil für Zähler neben einem Wort, weich in Mona Sans mit
  Tabellenziffern, sonst `data`.
- **Token `soft.row`** (8, `HzSoft.row`): Radius einer Zeile in der Seitenleiste.

### Geändert

- **`buildHorizontTheme` baut die weiche Stufe ohne Angabe** (`style: HorizontStyle.soft`).
  Radien 16/14/12/22, Umrisse in `line`, Kennung in Mona Sans, Seitentitel 22 fett, keine Linie
  unter dem Kopf. Webseiten bleiben in der Standardstufe.
- **Karten, Hinweise und Auswahlkarten in der weichen Stufe:** Karten tragen den leisen Umriss
  in `line` (bisher blieb `line-strong`), `HorizontNotice` und `HorizontSelectableCard` runden
  wie Karten (14 statt 6 bzw. 10), die Auswahlkarte mit Umriss in `line` und gewählt ohne den
  2-px-Rahmen: Tönung und Häkchen tragen die Auswahl.
- **Web-Leitfaden:** Das Beispiel für den Mount der Icon-Daten nutzt `files` statt
  `includeFiles` wie seit 0.12.1 Horizont selbst; Seiten mit der alten Zeile bauen mit aktuellem
  Hugo nicht.
- **Auswahl in der weichen Stufe nur als Tönung:** `HorizontSelectable` und
  `horizontSelectionDecoration(…, style:)` lassen dort die 2-px-Linie weg.
- **`HorizontRail` baut auf `HorizontSidebar`:** weich mit eingerückten, gerundeten Zeilen auf
  `surface`, in der Standardstufe wie bisher auf `sunken` mit der Linie am Anfang. Die Ziele
  scrollen jetzt, wenn sie nicht passen.

### Heben

- Apps: `ref: v0.13.0`. Wer die bisherige Form behalten will, gibt
  `style: HorizontStyle.standard` an; das gilt dann für Theme, Auswahl und Seitenleiste.
- Eigene Seitenleisten durch `HorizontSidebar` ersetzen: Busclear (`more_menu.dart`, `_SideRow`
  und `_SideLabel`), Landbote (`shell.dart`, `Sidebar`), Gemarkung (`sidebar.dart`). Busclear
  wählt die weiche Stufe heute ausdrücklich und kann die Angabe streichen.
- Zähler mit `HorizontTheme.of(context).count` statt `data` setzen.
- Eigene Auswahl-Container geben `style: theme.style` an `horizontSelectionDecoration`.
- Goldens neu erzeugen: Radien, Umrisse und Kennungen ändern sich überall, wo die App bisher die
  Standardstufe hatte.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.13.0`. Steht im eigenen `hugo.toml`
  beim Mount `icons` noch `includeFiles`, durch `files` ersetzen.

## 0.12.1

Horizont baut mit aktuellem Hugo.

### Geändert

- **Hugo-Modul:** Der Mount der Icon-Daten (`icons` → `data/horizont_icons`) nutzt `files` statt
  `includeFiles`. Hugo hat `includeFiles` entfernt, Seiten mit aktuellem Hugo brachen beim Bauen
  ab. `files` gibt es seit Hugo 0.153.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.12.1`, nötig, sobald die Seite
  mit einem Hugo baut, das `includeFiles` nicht mehr kennt.
- Apps: `ref: v0.12.1`, nichts weiter zu tun.

## 0.12.0

Ein neues Produkt und die Symbole, die es braucht.

### Neu

- **Landbote** (`HorizontProduct.landbote`, `color.product.landbote`): der RSS-Reader für iOS,
  macOS und Android, Akzent **Altrhein** (hell #1E6B66, dunkel #6FC7BC), ein Petrol nach dem
  stillen Wasser der Altrheinarme, grüner als die Datenrampe und blauer als Tanne. App-Icon und
  Glyphe: ein Briefkasten auf seinem Pfosten am Feldrand, die Fahne gehoben (neue Post).
  Plattform-Sätze unter `icons/export/landbote/`. Ohne Landingpage noch nicht auf der Flurkarte.
- **Symbole:** `rss_feed`, `bookmark`, gefüllt `bookmark_fill`, `done_all`, `mark_email_unread`,
  `article`, `today`, `inbox`, `archive`, `filter_alt`, `cloud_sync`, `open_in_browser`,
  `text_fields`, `format_size`, `palette`, `volunteer_activism`, `view_agenda`, `hide_image`,
  `rule`, `folder`, `add_link`, `travel_explore`, `unfold_less`, `vibration`, `refresh`, `block`,
  `auto_awesome`, `contrast`, `dark_mode`, `format_line_spacing`, `format_align_left`, `widgets`,
  `offline_pin`, `wifi_off`, `link`, `timer`.

### Heben

- Apps: `ref: v0.12.0`, nichts weiter zu tun.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.12.0`.

## 0.11.1

KNX Monitor heißt jetzt Busclear.

### Geändert

- **Flurkarte:** Die Gemarkung `knx` heißt Busclear und liegt auf https://busclear.de, das Feld
  `box` heißt Busclear Box. Die ID `knx` bleibt, Seiten und Apps müssen nichts umbenennen.
- **Tokens:** `color.product.knx.name` ist „Busclear“.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.11.1`, damit die Flurkarte den neuen
  Namen zeigt.
- Apps: `ref: v0.11.1`, nichts weiter zu tun.

## 0.11.0

Ein neues Produkt, sonst nichts.

### Neu

- **Gemarkung** (`HorizontProduct.gemarkung`, `color.product.gemarkung`): der Git-Client für viele
  Repositories, Akzent **Heide** (hell #6A4A8E, dunkel #BFA2E4). App-Icon und Glyphe: ein Wegweiser
  an der Weggabelung, die Arme zeigen auseinander wie Branches. Plattform-Sätze unter
  `icons/export/gemarkung/`.

### Heben

- Apps: `ref: v0.11.0`, nichts weiter zu tun.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.11.0`.

## 0.10.0

Eine zweite Form neben dem Standard, entschieden beim Re-Design von KNX Monitor. Wer nichts
ändert, sieht nichts Neues.

### Neu

- **Weiche Stufe:** `buildHorizontTheme(…, style: HorizontStyle.soft)`: Radien aus `HzSoft`
  (Box 16, Karte 14, Bedienelement 12, Sheet 22), leise Umrisse in `line`, Pillen-Chips, Kennung in
  Mona Sans, Titel 22 fett ohne Linie im Kopf.
- **`color.product.<id>.soft`:** eigene Farben eines Produkts für diese Stufe, bisher nur `knx`
  (getönter Grund, im Dunkeln auch Fläche, Linien und Akzent-Tönung). Ein Gastgeber behält seine
  Neutralen.
- **`size.inspector-wide`** (360): Inspektor für breite Inhalte.

### Heben

- Apps: `ref: v0.10.0`, nichts weiter zu tun.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.10.0`.

## 0.9.3

Die Durchsicht über App, PDF und Web: eine Bedeutung je Symbol, und PDFs bekommen die Datenschrift.

### Neu

- **Symbole:** `redo`, `save`, `signature`, `feedback`, `bug_report`, `repeat`, `valve`,
  `electric_bolt`, `motion_sensor_active`, `wb_twilight`, `roofing`, `sensor_window`,
  `keyboard_arrow_left`, `keyboard_arrow_right`, gefüllt `flag_fill`.
- **`socket_schuko`:** von Horizont gezeichnet, die europäische Steckdose.
- **Linien:** `line.data` (1,5, Messkurven und Diagramme), `line.wall` (3, Wände im Grundriss).
- **Monaspace als TrueType** (`fonts/MonaspaceArgon-*.ttf`, `tool/otf_to_ttf.py`): Das pdf-Paket
  kann kein CFF einbetten, Werte und Zeiten in PDFs stehen jetzt in der Datenschrift.

### Geändert

- **`basket_woven`:** weniger Geflecht, verklumpt nicht mehr bei 18 und 24 px.

### Heben

- Apps: `ref: v0.9.3`, nichts weiter zu tun.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.9.3`.

## 0.9.2

Acht Symbole für Grundrisse und Telegramme.

### Neu

- **Symbole:** `door_front`, `chair`, `outlet`, `doorbell`, `garage`,
  `detector_smoke`, `straighten`, `reply`.

### Heben

- Apps: `ref: v0.9.2`, nichts weiter zu tun.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.9.2`.

## 0.9.1

Seiten scrollten auf dem Telefon seitlich.

### Behoben

- **Fuß der Feldseite** (`.hz-feld-links`): Die Links standen in einer Zeile
  ohne Umbruch. Bei vier und mehr Links (knx-monitor.de) wurde die Seite bei
  375 px breiter als das Fenster, und die feste Horizontlinie unten wuchs
  mit. Schmal stehen die Links jetzt in einer eigenen Zeile und brechen um.
- **Laptop-Rahmen** (`.hz-device--laptop`): Das Unterteil ist je Seite 3,5 %
  breiter als der Deckel und ragte bei voller Breite über die Spalte hinaus.
  Der Rahmen ist jetzt höchstens so breit, dass das Unterteil in die Spalte
  passt (rund 4 % schmaler, wo er die ganze Spalte füllte).

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.9.1`.
- Apps: `ref: v0.9.1`, nichts weiter zu tun (nur Web).

## 0.9.0

Die Durchsicht vor v1.0: Was mehrere Apps selbst gebaut hatten, steckt jetzt
im Paket, Kalkar Kompakt wird ein Produkt, und Regeln und Code sagen wieder
dasselbe. Entschieden in CLAUDE.md unter „Entscheidungen für 0.9.0“.

### Neu

- **Kalkar Kompakt ist ein Produkt** (`color.product.kalkar-kompakt`,
  `HorizontProduct.kalkarKompakt`): Akzent Backstein, hell #A2452C, dunkel
  #E8906F, mit allen Kontrasttests. Die Icon-Farben ziehen von
  `color.mark.kalkar-kompakt` nach `color.product.kalkar-kompakt.icon`, die
  Glyphe (Rathaus) gibt es jetzt auch in Flutter (`HorizontMark`).
- **`HorizontFact`** und **`size.fact-term`** (128): die Faktenzeile mit
  fester Begriffsspalte, die KNX Monitor, Jagdaufseher und Kalkar Kompakt je
  selbst gebaut hatten, mit 112, 128 und 140 breit. Gemessenes in Mono,
  Benanntes in `callout`, schmal rückt der Wert unter den Begriff, ein Link
  zeigt Pfeil bzw. `open_in_new`. Im Web nimmt `.hz-facts` dieselbe Breite.
- **`HorizontTitle`**: Kennung über dem kleinen Titel, für AppBar, Seite und
  Sheet; `HorizontTitle.toolbarHeight(context)` gibt der AppBar die Höhe, die
  beide Zeilen bei großer Schrift brauchen.
- **`HorizontSelectable`** und **`horizontSelectionDecoration`**: die gewählte
  Zeile mit Tönung und 2-px-Linie am Anfang (oder unten), statt sie in jeder
  App von Hand zu zeichnen. Die Tönung liegt als `Ink` unter dem Tipp-Effekt,
  `alignment: null` schrumpft auf den Inhalt (Chips), `divider` behält die
  Trennlinie einer Zeile.
- **`HorizontSelectableCard`**: die gewählte Karte (2 px Akzent als Umriss,
  `accent-tint`, Häkchen oben), wie in KNX Monitor entschieden und in
  Panzergefecht von Hand gebaut.
- **`HorizontNotice`**: der Hinweis vor einer Aktion, Statustönung mit
  Zeichen und Satz, Radius 6 (KNX Monitor und Panzergefecht hatten ihn je
  selbst).
- **`HorizontPrimaryAction`**: die eine Hauptaktion, auf Touch als FAB (unter
  600 nur Symbol, ab 600 mit Wort), mit Zeiger als Knopf in der
  Werkzeugleiste.
- **`HorizontSheetActions`**, **`horizontSheetPadding`**: der Fuß eines
  Formular-Sheets, „Abbrechen“ und „Speichern“ aus den Plattformwörtern, mit
  Spinner beim Speichern.
- **`showHorizontMessage`**: Snackbar mit dem Zeichen des Zustands;
  `horizontMessageSnackBar` baut dieselbe für einen `ScaffoldMessenger`, der
  vor einem `await` oder `pop` gemerkt wurde.
- **`HorizontEmptyHint(status:)`**: derselbe Hinweis für Fehler und fehlende
  Verbindung, das Zeichen in der Statusfarbe; `icon` ist dann optional.
- **`HorizontSectionHeader(collapsed:, onToggle:)`**: der Abschnitt klappt,
  mit Winkel und `expanded` für Screenreader.
- **Zurück, Schließen, Menü aus Horizont-Symbolen**: Das Theme setzt
  `actionIconTheme`, `BackButton` zeigt auf iOS und macOS den Winkel, sonst
  den Pfeil (`horizontBackSymbol`); dazu `horizontMoreSymbol` und
  `horizontShareSymbol`. `Icons.adaptive` wird nicht mehr gebraucht.
- **`color.scrim`** (`HzScrim`, `--scrim-*`): der dunkle Grund unter Fotos
  und Medien, für Lightbox, Bildbetrachter und Webcams.
- **`.hz-scrim-bar`**: ein Balken auf einem Foto (Titel auf einem Cover), in
  Weiß auf dem Scrim, der zum Bild hin mit dem Verlauf der Lightbox ausläuft.
  Der Blog hatte dafür die Variablen der Lightbox mitbenutzt. Die Variablen
  heißen jetzt `--hz-scrim-alpha`, `--hz-scrim-fade` und
  `--hz-scrim-fadeout` statt `--hz-lightbox-*`.
- **`tv`** (`HzTv`, `--tv-*`): sicherer Rand 80/60, Schrift × 1,5, Fokusring
  3 mit Abstand 4, Kachel +6 %, bisher nur als Text in CLAUDE.md.
- **`HzColors` exportiert**: die rohen Werte als Konstanten, für `const`
  in Malern und Spielen; Widgets lesen weiter `HorizontTheme.of(context)`.
- **`HorizontTitle(style:)`** für den kleineren Titel im Sheet,
  **`showHorizontMessage(action:, duration:)`**, und ein einklappbarer
  `HorizontSectionHeader` ist mindestens 44 hoch.

### Geändert

- **Feldseite ohne Menü:** `web/partials/feld/head.html` und die Stile
  `.hz-feld-head` sind entfallen. Den Kopf bildet seit 0.7.0 der Horizont;
  keine Seite nutzte den alten Kopf mehr.
- **Lightbox nach den Regeln:** eckige Knöpfe (Radius 6, 44 hoch) statt
  Kreise, Zähler und EXIF-Knopf ohne Pille, Schrift aus der Skala
  (EXIF-Begriffe als Kennung, Werte in Mono), Farben aus `--scrim-*` statt
  `#fff` und `rgb(0 0 0)`.
- **Symbolknöpfe in Textfarbe** (entschieden): `IconButton` und die
  Aktionen der AppBar stehen in `text` statt `accent-text`, gewählte
  Umschalter (`isSelected`) im Akzent, gesperrte in `text-faint`. Der Akzent
  bleibt Hauptaktion, Auswahl und Links.
- **`HorizontSelectable`** gibt Screenreadern das Tippen zurück, wenn
  `semanticsLabel` die Semantik des Inhalts ersetzt. **`HorizontNotice`**
  kann `onTap` (mit Winkel) und eine `action` am Ende.
- **Tab-Bar:** Die Polster um Icon und Wort sind schmaler (8 statt 12 innen,
  2 statt 4 außen). Mit fünf Zielen am Telefon brach „Übersicht“ sonst
  mitten im Wort um.
- **`HorizontLockup`** und **`HorizontBadge`** brechen ihr Wort um, statt bei großer Schrift über
  den Rand zu laufen.
- **Keine Sonderwerte mehr im Paket:** `HorizontEmptyHint` ist höchstens
  `HzSize.form` (400) breit statt 360. Der Rand der Checkbox ist die
  Haarlinie (1 statt 1,5), Schriftgrößen in Badge, Listen und Rail kommen
  aus der Typo-Skala. `.hz-button--dense` ist `--size-control-desktop` hoch
  (28 statt 32), der Absatz der Feldseite hat die Grundgröße statt 15 px.
- **Doku:** CLAUDE.md nennt keine Versionsstände der Projekte mehr (die
  stehen in deren `pubspec.yaml` und `go.mod`), dafür alle Nutzer
  einschließlich Kalkar Kompakt und der Seite von Kalkar IT. Neu erklärt:
  Fokus im Feld, `motion.exit`, `line.rule`, die Begriffsspalte. Die
  Showcase-App nutzt die neuen Bausteine, die Goldens zeigen Kalkar Kompakt.

### Heben

- Apps: `ref: v0.9.0`. Nichts bricht. Danach die eigenen Nachbauten ersetzen:
  Faktenzeilen durch `HorizontFact`, Kennung-über-Titel durch
  `HorizontTitle`, gewählte Zeilen durch `HorizontSelectable`, FAB-Logik
  durch `HorizontPrimaryAction`, Sheet-Fuß durch `HorizontSheetActions`,
  Snackbars mit Status durch `showHorizontMessage`,
  `Icons.adaptive.arrow_back` durch `BackButton` bzw. `horizontBackSymbol`,
  schwarze Bildgründe durch `HzScrim`.
- Kalkar Kompakt: `appProduct = HorizontProduct.kalkarKompakt` statt
  `regetskcob`.
- Web-Apps und Seiten: `theme-color` auf `bg` je Modus; Hugo-Seiten mit
  `partial "horizont/theme-color.html"` (neu), Flutter-Web in `web/index.html`.
- Panzergefecht: auf dem Fernseher × `HzTv.typeScale` (1,5) statt 1,4 und
  der sichere Rand `HzTv.safeVertical`/`safeHorizontal`.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.9.0`. Wer noch
  `horizont/feld/head.html` aufruft, ersetzt ihn durch den Horizont
  (`horizont/nav/horizon.html`). Eigene Lightbox-Kopien (Blog) durch
  `horizont/lightbox.html` ersetzen, Gruppen mit `data-lightbox-group`
  markieren.

## 0.8.15

Die zugeschnittenen Schriften tragen nicht mehr die reservierten Namen von
Mona Sans und Monaspace.

### Geändert

- **Horizont Sans, Horizont Sans Display, Horizont Mono:** Zugeschnitten sind
  die Schriften veränderte Fassungen im Sinn der SIL OFL 1.1, und „Mona“ und
  „Monaspace“ sind dort reservierte Namen. Die Namenstabelle (Familie, voller
  Name, PostScript-Name) heißt jetzt nach Horizont; Urheber, Marke und
  Lizenz bleiben eingetragen. Glyphen, Features und Maße sind unverändert.
  `tool/subset_fonts.py` benennt bei jedem Zuschnitt neu um. `OFL.txt`,
  `LICENSE` und README nennen die Herkunft.
- Nach außen ändert sich nichts: Die Familien in `pubspec.yaml`
  (`MonaSans`, `MonaSansDisplayExpanded`, `MonaspaceArgon`), die
  `font-family` im CSS und die Dateinamen bleiben.

### Heben

- Apps: `ref: v0.8.15`. Nichts weiter zu tun.

## 0.8.14

Horizont hat eine Lizenz.

### Neu

- **MIT-Lizenz** (`LICENSE`, gleichlautend in `flutter/LICENSE`): Code,
  Tokens, CSS, Partials, Werkzeuge, Doku und die Grafiken des Systems sind
  frei nutzbar, auch kommerziell, mit Copyright-Hinweis. Ausgenommen: die
  Schriften (eigene Lizenzen, unverändert), die Marken, App-Icons und Namen
  der Produkte sowie das Flutter-Logo der Showcase-App.
- Die Lizenztexte von Material Symbols nennen jetzt Urheber und die
  Änderungen des Subsets (Apache 2.0, Abschnitt 4b).

### Heben

- Apps: `ref: v0.8.14`. Nichts weiter zu tun: Flutter nimmt `flutter/LICENSE`
  des Pakets von selbst in die Lizenzseite auf (`showLicensePage`), unter
  „horizont“.

## 0.8.13

Symbole für Sport und Freizeit, Gesundheit, Bildung und Geldautomaten auf
dem Stadtplan von Kalkar Kompakt.

### Neu

- **Aus Material Symbols, 12 neue:** `sports_soccer` (Fußball, Sportplatz),
  `sports_handball`, `sports_tennis`, `golf_course`, `pool` (Schwimmbad),
  `sailing`, `scuba_diving` (Tauchen), `target` (Schießsport),
  `sports_martial_arts`, `sports_gymnastics` (Turnen, Halle),
  `fitness_center`, `playground` (Spielplatz).
- **`horseshoe`** (`HorizontSymbols.horseshoe`, eigenes Symbol, `0x100003`):
  ein Hufeisen mit drei Nägeln je Schenkel, für Reitsport. Material Symbols
  hat kein Pferd.
- **Gesundheit, Betreuung, Bildung, Geld, 6 neue:** `local_hospital`
  (Krankenhaus), `stethoscope` (Arzt), `dentistry` (Zahnarzt), `child_care`
  (Kita), `local_library` (Bücherei), `local_atm` (Geldautomat).
- Schon vorher im Subset und ebenfalls passend: `flight` und `paragliding`
  (Modellflug), `school` (Schule), `local_post_office` (Post).

### Heben

- Apps: `ref: v0.8.13`. Kalkar Kompakt ersetzt den Platzhalter
  `emojiEvents` je Sportart durch das passende Symbol und nimmt die neuen
  Kartenarten auf.
- Seiten: nichts zu tun.

## 0.8.12

Symbole für die Orte auf dem Stadtplan von Kalkar Kompakt, je eins für jede
Art von Geschäft und Dienst, die ersten drei davon von Horizont selbst
gezeichnet.

### Neu

- **Eigene Symbole:** Was Material Symbols fehlt, zeichnet Horizont in
  dessen Raster und Strich (960er-Raster, Strich 60, scharfe Ecken).
  `tool/draw_symbols.py` legt die Umrisse in `icons/symbols/<name>.svg` ab,
  die Codepoints stehen fest in `icons/symbols/codepoints` (ab `0x100000`,
  private Ebene 16). `tool/build_symbols.py` nimmt sie ins Subset auf; in
  der Liste stehen sie wie jeder andere Name.
- **Eigene Symbole für Lebensmittel:** `basket_woven` (geflochtener
  Henkelkorb, Hofladen), `steak` (Rib-Eye mit Knochen und Fettrand,
  Metzger), `pretzel` (Brezel, Bäcker).
- **Aus Material Symbols, 27 neue:**
  - Geschäft allgemein: `storefront`, `shopping_cart`
  - Essen und Trinken: `liquor`, `restaurant`, `local_cafe`, `local_pizza`,
    `lunch_dining`, `icecream`, `sports_bar`, `wine_bar`, `set_meal` (Fisch)
  - Handel: `local_florist`, `local_pharmacy`, `apparel`, `menu_book`,
    `eyeglasses`, `newspaper`, `hardware`, `pedal_bike`, `devices`
  - Dienste: `content_cut` (Friseur), `local_post_office`,
    `account_balance` (Bank), `hotel`, `dry_cleaning`, `car_repair`, `spa`
  - Schon vorher im Subset und ebenfalls für Geschäfte nutzbar: `diamond`,
    `pets`, `toys`, `photo_camera`.

### Heben

- Apps: `ref: v0.8.12`. Kalkar Kompakt ersetzt die Platzhalter `grass`
  (Hofladen) und `inventory2` (Geschäft).
- Seiten: nichts zu tun.

## 0.8.11

Kalkar Kompakt: Rathaus heller.

### Geändert

- **Kalkar Kompakt** (`color.mark.kalkar-kompakt.icon.obj`): Backstein heller
  und röter (`brick`, `brickLight`, `brickTower`, `brickDark`), damit sich das
  Rathaus auch klein vom Schieferdach und vom Himmel abhebt.

### Heben

Nichts zu tun; Kalkar Kompakt kopiert die neuen Icons.

## 0.8.10

App-Icon für Kalkar Kompakt.

### Neu

- **Kalkar Kompakt** (`color.mark.kalkar-kompakt`, `app-icon.html`,
  `mark.html`): Die Bürger-App von Kalkar IT ist kein Produkt der Familie
  (keine Akzentfarbe), bekommt aber ein App-Icon: das Rathaus Kalkar auf der
  Linie, Backstein unter Schieferdach, der Turm mit Uhr und rotem Wappen,
  davor Kopfsteinpflaster. Die Glyphe ist der Umriss des Rathauses.
  `tool/export_icons.py` erzeugt `icons/export/kalkar-kompakt/`.

### Heben

Nichts zu tun; Kalkar Kompakt kopiert die Icons aus `icons/export/kalkar-kompakt/`.

## 0.8.9

Das Favicon ist das App-Icon.

### Geändert

- **Favicon** (`site/layouts/home.html`, `tool/export_icons.py`): Der
  Browser-Tab zeigt das App-Icon jedes Produkts, dasselbe Bild wie der
  Homescreen, statt der Glyphe auf ihrem Feld. `icons/export/<produkt>/web/`
  liefert `favicon.svg` und `favicon-32.png` aus dem App-Icon. Die Glyphe
  bleibt für Kopf und Fuß und als Favicon nur, wo ein Produkt sie in
  `$glyphFavicon` ausdrücklich wünscht oder kein App-Icon hat (Blog,
  Horizont, Kalkar IT).

### Heben

- Apps und Seiten, die ihr Favicon aus `icons/export/<produkt>/web/`
  kopieren: neu kopieren (Panzergefecht: `store/tool/horizont_icons.py`).
- Seiten mit eigenem Favicon-Partial: nichts.

## 0.8.8

Panzergefecht zieht auf panzergefecht.de.

### Geändert

- **Panzergefecht mit eigener Domain** (`tokens/flur.yaml`): `site`
  https://panzergefecht.de und `path` `/` statt `/wargame/`. Die Parzelle
  auf regetskcob.de führt direkt dorthin, auf panzergefecht.de selbst zeigt
  sie auf die Startseite statt auf `/wargame/`, das dort nicht mehr besteht.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.8.8`.
- Apps: nichts.

## 0.8.7

Die Flurkarte einer Produktseite zeigt die Produktseite.

### Neu

- **Eigene Gemarkung als Feldkarte** (`web/partials/nav/karte.html`):
  `map` wählt, welche Gemarkung als Feldkarte erscheint (Standard: die
  erste, regetskcob), `projects false` lässt Feldweg und übrige Seiten weg.
  Auf knx-monitor.de zeigt die Karte damit Start, Add-on, KNX-Box und
  Feedback statt des Portfolios.
- **Produkte mit eigener Domain** (`tokens/flur.yaml`): `site` je
  Gemarkung, KNX Monitor liegt auf https://knx-monitor.de und hat eigene
  Felder. Die Parzelle auf regetskcob.de führt direkt dorthin.
- **Englische Namen** für Felder (`name_en`, `note_en`); auf englischen
  Seiten heißen auch Kennung und Projekte englisch, das Kartenfenster
  „Map“ mit „Close“ statt „Flurkarte“ und „Schließen“.

### Geändert

- Links auf der eigenen Gemarkung mit `relLangURL` statt `relURL`, damit
  englische Seiten auf englische Seiten zeigen. Für einsprachige Seiten
  ändert sich nichts.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.8.7`. Wer die
  Karte nicht anders aufruft, sieht nichts Neues außer dem KNX-Link.
- KNX-Monitor-Teaser: `"karte" (dict "home" "knx" "here" "knx" "map" "knx"
  "projects" false "field" …)`.
- Apps: nichts.

## 0.8.6

Seitentasten, die mit dem Geräterahmen mitwachsen.

### Geändert

- **Tasten der Geräterahmen relativ zur Breite** (`web/css/components.css`):
  Seitentasten von iPhone und Android ragen 1 % der Rahmenbreite heraus,
  die obere Taste des iPad 0,5 %, die Seitentaste der Uhr 1,9 %; über die
  1-px-Kante des Rahmens hinaus immer mindestens 1 px sichtbar (`--btn`).
  Bei den Standardbreiten (300, 600, 160) bleibt es bei 3 px. Vorher
  waren es immer 3 px; ein kleines Telefon in einer Szene (gut 40 px breit,
  etwa auf der Teaserseite von Kalkar IT) trug damit klobige Klötze.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.8.6`; nichts
  sonst. Wer eigene Regeln für die Tasten hat, prüft sie gegen `--btn`.
- Apps: nichts.

## 0.8.5

Zwei Fehler in der Horizontlinie.

### Behoben

- **Marke über der Linie** (`.hz-walker` in `components.css`): In Browsern
  ohne CSS-`round()` (Chrome vor 125) schwebte die Marke rund 17 px über der
  Linie. Mit `var()` darin verwirft der Browser nicht nur die
  `round()`-Zeile, sondern das ganze `top`, die `calc()`-Zeile davor
  eingeschlossen. Jetzt steht ein ganzzahliges `calc()` ohne `round()` da,
  mit derselben Lage wie bisher (17 px am Desktop, 3 px auf Touch).
- **„Zurück“ nach dem Sprachwechsel** (`web/js/horizon.js`): Kam man über
  den Sprachumschalter, zeigte die Linie „Zurück“, das nur die Sprache
  zurückgewechselt hätte. Ist die Seite davor ein Ziel des Umschalters, bleibt
  „Zurück“ aus. Auf englischen Seiten (`<html lang="en">`) heißt es „Back“.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.8.5`, sonst nichts.
- Apps: nichts.

## 0.8.4

Die Lightbox des Blogs kommt ins System.

### Neu

- **Lightbox** (`web/partials/lightbox.html`, `web/js/lightbox.js`, Styles
  `.hz-lightbox` in `components.css`): Ein Link mit `data-lightbox` öffnet
  sein Ziel, das große Bild, in einer dunklen Bildansicht. Darunter steht der
  Untertitel (`data-caption`, sonst der Alt-Text), darüber Zähler und der
  Titel der Gruppe (`data-lightbox-title`). Bilder derselben Gruppe (das
  nächste Element mit `data-lightbox-group`, sonst die Seite) blättert man
  mit Knöpfen, Pfeiltasten oder Wischen. Ein Klick zoomt auf volle Größe,
  Escape, der Schließen-Knopf oder ein Klick daneben schließen. Mit
  `data-exif` (JSON `[{label, value}]`) zeigt ein Knopf die Aufnahmedaten.
  Beschriftungen deutsch oder englisch (`lang`). Ohne JavaScript öffnet der
  Link einfach das Bild.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.8.4`; die
  Lightbox ist neu und ändert nichts Bestehendes. Der Blog kann seine eigene
  (`partials/lightbox.html`, `assets/js/lightbox.js`) später ersetzen: die
  Klassen heißen hier `hz-lightbox…`, Gruppen markiert `data-lightbox-group`
  statt fester Selektoren.
- Apps: nichts.

## 0.8.3

Eine Glyphe für Kalkar IT Solutions.

### Neu

- **Glyphe `kalkar-it`** (`web/partials/mark.html`): ein Prompt `>` im
  linken Drittel, leicht über der Linie schwebend wie das Buch des Blogs;
  die Linie darunter ist sein Cursor, eine leere Eingabezeile. Aufliegend
  schlösse sich der Pfeil bei 16 px zum Dreieck. Mit `object true` (etwa
  als Wanderer der Horizontlinie) steht der Prompt in Weidengrün, dem
  Graugrün der Kopfweiden (`color.mark.kalkar-it.prompt`, hell #5A7A4E,
  dunkel #9DB98C), die Linie bleibt in der Textfarbe. Bewusst kein drittes
  Waldgrün neben Tanne und Bus. Wie Blog
  und Horizont nur Glyphe, ohne App-Icon und ohne eigene Farben; die
  Teaserseite von Kalkar IT nimmt weiter den Akzent Tinte.
- **Bild für Avatare von Kalkar IT** (`web/partials/app-icon.html`,
  `product "kalkar-it"`): die Bühne von regetskcob, Papier und Tinte, davor
  der Prompt flach in Weidengrün über der Linie, darunter sein Schatten auf
  dem Boden, rechts hinten klein die Buche als Absender. Für die
  GitHub-Organisation; kein Produkt-Icon und keine Plattform-Exporte. Die
  Farben liegen bei der Glyphe unter `color.mark.kalkar-it.icon`, das
  App-Icon liest sie dort, wenn es keinen Produkteintrag gibt.
- **Lockup mit reiner Glyphe** (`web/partials/lockup.html`): Für eine
  Marke ohne Eintrag unter `color.product` (blog, horizont, kalkar-it)
  nimmt das Lockup den übergebenen `label`; fehlt er, bricht der Build mit
  einer Meldung ab statt mit einem Template-Fehler.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.8.3`; nichts
  sonst.
- Apps: nichts.

## 0.8.2

Jagdaufseher geht vorerst von der Flurkarte.

### Geändert

- **Flurkarte ohne Jagdaufseher** (`tokens/flur.yaml`): Die Landingpage unter
  `/jagdaufseher/` ist offline und das Backend gelöscht, die Arbeit geht in
  KNX Monitor. Damit verschwindet das Projekt auch aus der Projektliste der
  Startseite, die dieselbe Datei liest. Marke, Farben und Bausteine von
  Jagdaufseher bleiben im System; der Eintrag kommt zurück, wenn die Seite
  wieder steht.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.8.2`; nichts
  sonst. Eine Landingpage, die die Flurkarte zeigt und nicht hebt, verlinkt
  weiter auf `/jagdaufseher/` und damit ins Leere.
- Apps: nichts.

## 0.8.1

Die Horizontlinie im Web: Kapitel auch im Text, ein Zurück und zwei
Wanderer in Farbe.

### Neu

- **Kapitel im Text:** Die Überschrift des Kapitels, das die Linie gerade
  markiert, steht in `text`, die übrigen Kapitelüberschriften treten in
  `text-muted` zurück (`.hz-chapter`, Übergang `slow`). Ist das Ziel einer
  Marke ein Abschnitt, gilt das für seine erste Überschrift. Nur mit dem
  Skript; ohne bleiben alle Überschriften wie gesetzt. Kein Wechsel der
  Stärke: Literata hat nur Light und SemiBold, der Sprung würde Zeilen beim
  Lesen neu umbrechen.
- **Zurück:** Kam man von einer Seite derselben Domain, steht „Zurück“ vor
  dem Anfang der Linie, nach links über den Rahmen hinaus, mit der
  Grundlinie auf der Linie; die Linie bleibt so lang wie bisher. Nur wo
  das Fenster links Platz lässt, also nicht auf Touch. Dazu ein Knopf
  „Zurück“ in der Flurkarte neben „Schließen“. Beide gehen in der
  Browser-Geschichte zurück, sodass die vorige Seite so wiederkommt, wie
  man sie verlassen hat, samt Scrollstand.
- **Wanderer von Horizont und Blog in Farbe** (`object true`, Farben unter
  `color.mark`): die Sonne als Halbscheibe in Orange mit goldenem Kern,
  das offene Buch mit weißen Seiten im braunen Einband. Das Buch schwebt
  jetzt über der Linie, statt von ihr angeschnitten zu werden. Überall
  sonst bleiben die Glyphen.

### Heben

- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.8.1`; nichts
  sonst. Wer Überschriften im Text eine eigene Farbe gibt, prüft, dass
  `.hz-chapter` sie überschreiben darf.
- Apps: nichts.

## 0.8.0

Felder in genau der Höhe der Bedienelemente und zwei Bausteine fürs Feld,
gefunden und am Gerät gemessen in KNX Monitor.

### Neu

- **Feldhöhe:** Jedes Eingabefeld ist so hoch wie ein Knopf, 28 mit Zeiger
  und 44 auf Touch, leer wie gefüllt, mit Symbolen davor und dahinter und
  als `DropdownMenu`. Bisher wurde ein Feld auf Touch 48 hoch (Material
  erzwingt das ohne `isDense`) und mit Zeiger 32. Das Theme rechnet nun mit
  der Zeile 20 (`data`), zieht die Dichte ab und begrenzt die Symbole auf
  die Feldhöhe; der Platzhalter steht auf derselben Zeile.
- **`HorizontTheme.field`:** Eingabe in Fließtext, Mona Sans 16 auf Zeile
  20. Material hat für den Text eines `TextField` keinen Platz im Theme, die
  App setzt ihn deshalb am Feld: `style: HorizontTheme.of(context).field`.
  Felder in Mono (`data`) brauchen nichts.
- **`HorizontFieldIconButton`** und **`HorizontTheme.fieldIconButton`:**
  Symbolknopf im Feld (Suchen, Leeren, Anzeigen), quadratisch in
  Feldhöhe, Symbol 18.
- **`HorizontFieldDropdown<T>`:** wenige feste Werte im Formular als Feld
  statt als Segment, ohne Tippen und Suche, der Pfeil als schlichtes
  Symbol. `dropdownMenuTheme` gibt auch einem eigenen `DropdownMenu`
  Feldhöhe und Feldschrift.
- Ein Widget-Test misst alle Feldarten auf macOS, Windows (28), iOS und
  Android (44).

### Heben

- Apps: `ref: v0.8.0`. Jedes `TextField` in Fließtext bekommt `style:
  HorizontTheme.of(context).field`, sonst ist es 4 höher als die übrigen.
  Eigene Helfer für Feldhöhe, Symbolknöpfe im Feld und Auswahlfelder
  entfallen. Wer im Theme `constraints` für Felder gesetzt hat, nimmt sie
  heraus.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.8.0`; nichts
  sonst.

## 0.7.9

Eine ruhige Stufe der Bewegung, vorgeschlagen mit KNX Monitor, und die
Busklemme in Farbe auf der Horizontlinie.

### Neu

- **`calm` (560 ms) mit der Kurve `settle`** (`cubic-bezier(0.16, 1, 0.3,
  1)`, läuft weich aus, ohne Überschwingen) für Bewegung, die niemand
  ausgelöst hat oder die etwas bestätigt: ein Wert, der sich ändert, ein
  Diagramm, das sich aufbaut, ein Haken nach dem Speichern, ein Zähler, der
  hochläuft. Nie für Navigation, Blätter oder Tippen; dort bleiben `fast`
  bis `slow`. Unter reduzierter Bewegung 0 wie alle Dauern.
  - Flutter: `HzMotion.calm`, `HzMotion.settle`; mit `resolveMotion`
    wie die anderen Dauern.
  - Web: `--motion-calm`, `--ease-settle`.
- Die Doku zeigt `calm` als vierte Bahn mit ihrer Kurve.
- **Wanderer von KNX Monitor:** Auf der Horizontlinie steht die Busklemme
  in den Farben des App-Icons (rot für Plus, dunkelgrau für Minus) statt
  der Strich-Glyphe, für mehr Wiedererkennung. `mark.html` bekommt dafür
  `object true`; Produkte ohne farbiges Objekt zeichnen weiter ihre
  Glyphe. Überall sonst (Lockup, Kopf, Fuß, Favicon) bleibt die Glyphe.
- Der Wanderer steht auf ganzen Pixeln (`round()`), damit die Kanten einer
  gefüllten Marke scharf bleiben.

### Heben

- Apps: `ref` auf den neuen Tag, sobald es ihn gibt; nichts sonst. Wer
  bisher eigene, längere Dauern für Werte oder Diagramme hatte, nimmt
  `calm` mit `settle`.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.7.9`; nichts
  sonst.

## 0.7.8

Die breiten Bilder von Panzergefecht kommen aus Horizont. Keine Farbe, kein
Maß, kein Widget ändert sich.

### Neu

- `tool/export_icons.py` zeichnet für Panzergefecht aus Boden und Panzer
  der TV-Ebenen (`scene()`, als Vektor über Chrome, daher scharf in jeder
  Größe):
  - `tvos/topshelf-*.png`: Top Shelf 1920×720 und breit 2320×720, je
    @1x und @2x, der Name in Mona Sans Display Expanded mit der Grundlinie
    auf dem Horizont wie im Lockup
  - `tvos/launch-tank-*.png`: der Panzer allein fürs Startbild des
    Apple TV
  - `android/tv-banner-*.png`: das Banner von Android TV, Google TV und
    Fire TV, 320×180 und 640×360, ohne Namen
  - `imessage/icon-1024x768.png`: das 4:3-Icon der Nachrichten-App
  - `launch/ground-1200.png` und `launch/tank-*.png`: Boden mit dem
    Horizont in der Mitte und der Panzer, der darauf steht, wenn beide
    zentriert liegen (Startbildschirm von iOS, Android und Web)
- Headless Chrome startet bis zu dreimal: auf macOS bricht er gelegentlich
  vor dem Zeichnen ab.

### Heben

- Panzergefecht: `store/tool/horizont_icons.py` kopiert die neuen Bilder.
  Andere Apps: nichts zu tun.

## 0.7.7

### Geändert

- In `tokens/flur.yaml` steht Horizont als erstes Projekt. Jagdaufseher, KNX
  Monitor und Panzergefecht tragen `status: Vorschau`, solange sie nicht
  erschienen sind; die Flurkarte setzt das Wort vor ihre Zeile.

### Heben

- `hugo mod get github.com/regetskcob/horizont@v0.7.7`; nichts sonst.

## 0.7.6

### Neu

- Jedes Projekt in `tokens/flur.yaml` trägt einen Satz (`text`), etwa für
  die Abzweige der Landingpage im Blog.

### Geändert

- Die Doku verliert den Abschnitt „Was danach käme“; was noch offen ist,
  steht in den Umstellungs-Issues der Apps und in #5.

### Heben

- `hugo mod get github.com/regetskcob/horizont@v0.7.6`; nichts sonst.

## 0.7.5

Die Doku ist kein Feld der Familie.

### Neu

- `horizont/nav/horizon.html` nimmt `link` (`url`, `hint`) statt `karte`:
  das Zeichen ist dann ein einfacher Link, eine Flurkarte gibt es nicht.
  Der Hinweis beim Zeigen kommt aus `data-hint` („Karte“ oder der `hint`).
- Die Doku nutzt das: die Sonne führt zurück auf regetskcob.de.

### Heben

- `hugo mod get github.com/regetskcob/horizont@v0.7.5`; nichts sonst.

## 0.7.4

Der Sprachschalter ist zu sehen.

### Geändert

- **Sprachschalter am Ende der Linie:** beide Sprachen in einem kleinen
  Rahmen („DE | EN“), die aktuelle mit der Akzentlinie, die andere als Link;
  auf Touch 32 px hoch. Die Linie und ihre Striche enden davor. `lang` nimmt
  dafür `current` (die Sprache der Seite).

### Heben

- `hugo mod get github.com/regetskcob/horizont@v0.7.4`, in `lang` das Feld
  `current` ergänzen. Wer `.hz-horizon-lang` selbst anspricht: das ist jetzt
  der Rahmen, der Link liegt darin (`.hz-horizon-lang a`).

## 0.7.3

Zwei Zeichen mehr, und Horizont ist ein eigenes Projekt auf der Flurkarte.

### Neu

- **Glyphen „blog“ und „horizont“** in `mark.html`: das offene Buch auf der
  Linie für den Blog und die Sonne auf der Linie für Horizont. Nur als
  Glyphe, ohne App-Icon.
- `horizont/nav/horizon.html` nimmt `mark`: das Zeichen, das über die Linie
  wandert, wenn es nicht das des Produkts ist (im Blog das Buch).
- **Horizont als Projekt** in `tokens/flur.yaml`, hinter dem Feldweg neben
  den Apps; bei regetskcob übernimmt „Über“ seinen Platz. Felder und
  Gemarkungen können ein eigenes `mark` tragen.

### Heben

- `hugo mod get github.com/regetskcob/horizont@v0.7.3`; nichts sonst.

## 0.7.2

Der Horizont auf jeder Feldseite, und die Flurkarte stört sie nicht mehr.

### Behoben

- **Die Felder der Flurkarte heißen `.hz-parzelle`** (Liste
  `.hz-parzellen`, `.hz-parzelle-name`, `.hz-parzelle-count`). Seit 0.7.0
  hießen sie `.hz-feld` wie der Rahmen der Feldseite; dessen Seiten bekamen
  dadurch Schraffur, Rahmen und ein Flex-Layout, das auf schmalen
  Bildschirmen über den Rand lief.
- `body.hz` hat keinen Außenabstand mehr; eine Seite auf Horizont läuft von
  Rand zu Rand.

### Neu

- **`"marks" "auto"`** in `horizont/nav/horizon.html`: das Skript liest die
  Kapitel aus der Seite, auf einer Feldseite die nummerierten Abschnitte
  (`.hz-feld-section[id]`) mit ihrer Kennung als Titel. Ein anderer
  Selektor geht über `"auto"`.
- Auf einer Feldseite steht der Horizont direkt in `<body>` vor
  `.hz-feld` und hält deren Rahmen (Breite und Einzug).

### Heben

- `hugo mod get github.com/regetskcob/horizont@v0.7.2`. Wer die Klassen
  der Flurkarte im eigenen CSS anspricht, benennt sie um.

## 0.7.1

Die Flurkarte passt in jede Breite.

### Geändert

- **Flurkarte folgt ihrer eigenen Breite.** Sie richtet sich nach dem Platz,
  den sie hat (Container Query), nicht nach dem Fenster: im Dialog wie in
  einer Textspalte unter 760 px einspaltig, die Projekte darunter. Vorher
  liefen in schmalen Feldern Namen wie „Niederrhein.“ oder „Film-Rezepte“
  über den Feldrand.
- Schmale Felder (unter 150 px) setzen den Namen kleiner; lange Namen
  trennen mit Bindestrich (`lang="de"`, `hyphens: auto`).
- Die Horizontlinie richtet die Titel am Ende nach links aus und teilt sich
  den Platz mit dem Strich davor; eng stehende Striche zeigen keine Worte.

### Heben

- `hugo mod get github.com/regetskcob/horizont@v0.7.1`; nichts sonst.

## 0.7.0

Eine Navigation für alle Hugo-Seiten: der Horizont. Keine Farbe, kein Maß,
kein Widget der Apps ändert sich.

### Neu

- **Horizontlinie** (`horizont/nav/horizon.html`, `.hz-horizon`): keine
  Menüleiste, eine Linie mit dem Zeichen der Seite, das beim Lesen
  mitwandert; Kapitel als Striche an ihrer echten Stelle mit dem Titel
  darunter; mit Zeiger oben, auf Touch unten mit Streichen. Skript
  `web/js/horizon.js` (rund 3 KB, ohne Abhängigkeiten) über
  `horizont/nav/script.html`.
- **Flurkarte** (`horizont/nav/karte.html`, Shortcode `hz-karte`,
  `.hz-karte`): alle Seiten der Familie als Felder, Fläche nach Inhalt, die
  Produkte hinter einem Feldweg. Daten in `tokens/flur.yaml`.
- Die Doku nutzt beides; der Schalter Auto/Hell/Dunkel entfällt, die Seite
  folgt dem System.

### Heben

- Hugo-Seiten: neuer Mount `web/js` → `assets/js/horizont` (docs/web.md,
  „Einbinden“), dann den Kopf durch `horizont/nav/horizon.html` ersetzen und
  `horizont/nav/script.html` ans Ende der Seite setzen.
- `feld/head.html` bleibt bis 0.8.0, wird aber nicht mehr verwendet.
- Apps: nichts zu tun, `ref: v0.7.0` ist gleich 0.6.3.

## 0.6.3

Kleinere Schriften und die Symbole von Panzergefecht. Keine Farbe, kein Maß,
kein Widget ändert sich.

### Geändert

- **Schriften auf Latein gekürzt.** Literata, Mona Sans (auch Display
  Expanded) und Monaspace enthalten nur noch Latein mit seinen Erweiterungen,
  Satzzeichen, hoch- und tiefgestellte Ziffern, Pfeile, Rechenzeichen und die
  Zeichen, die die Produkte als Text setzen (✓, ★, ●, ▲, ⋯, ⏯), ohne
  Hinting; Layout-Features (Tabellenziffern, Texture Healing, Kerning)
  bleiben. Im Flutter-Paket 0,85 statt 2,3 MB (gzip 0,48 statt 1,28 MB), im
  Web 385 statt 930 KB WOFF2. Der Webbuild einer Flutter-App lädt jede Schrift
  vor dem ersten Bild; bei Panzergefecht war das über ein Megabyte Wartezeit.
  Geprüft gegen alle Texte von KNX Monitor, Jagdaufseher und Panzergefecht
  und gegen die Doku; kein Zeichen, das eine Schrift vorher hatte, fehlt dort.
  Gekürzt wird mit `tool/subset_fonts.py`, der Bereich steht im Kopf der
  Datei.

### Neu

- 65 Symbole für Panzergefecht: Modi, Fahrzeuge, Nachschub
  (`local_gas_station`, `inventory_2`, `local_fire_department`, `fort`,
  `military_tech` …), Gelände und Wetter (`landscape`, `terrain`, `park`,
  `waves`, `ac_unit`, `wb_sunny`, `nightlight_round`), Steuerung (`keyboard`,
  `mouse`, `settings_remote`, `qr_code_scanner`) und Menüs (`school`,
  `leaderboard`, `language`, `volume_up`, `volume_off`, `login`,
  `swap_horiz` …). Das Subset ist damit 31 KB als TTF und 15 KB als WOFF2
  (vorher 22 und 10).

### Heben

- Apps: `ref: v0.6.3`. Alle bisherigen Symbole behalten ihren Codepoint;
  Text, der Zeichen außerhalb des Bereichs nutzt (Griechisch, Kyrillisch),
  fällt auf die Systemschrift zurück.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.6.3`.

## 0.6.2

Zehn Symbole mehr, damit Jagdaufseher aufhören kann, vier verschiedene Dinge
mit demselben Zeichen zu benennen. Sonst ändert sich nichts: keine Farbe,
kein Maß, kein Widget.

### Neu

- Symbole für Jagdaufseher: `deck`, `cabin`, `tools_ladder`, `event_seat`
  (die vier Arten von Ansitzeinrichtung, an der Form unterscheidbar: Plattform
  auf Pfosten, geschlossene Kanzel, Leiter, Sitz am Boden), `grain`,
  `rice_bowl`, `diamond` (was eine Versorgungsstelle vorhält: gestreutes
  Korn, volle Schale, Salzblock), `yard` (Wildacker) und `gate` (Schranke).
- `undo` in den Aktionen. Es fehlte, und wer es brauchte, nahm `replay` -
  ein Kreispfeil, der „noch einmal abspielen“ heißt, nicht „zurücknehmen“.

Das Subset ist damit 22 KB als TTF und 10 KB als WOFF2 (vorher 20 und 10).

### Heben

- Apps: `ref: v0.6.2`. Nur nötig, wenn eines der neuen Symbole gebraucht
  wird; alles bisherige behält seinen Codepoint.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.6.2`.

## 0.6.1

Aufräumen nach der Umstellung von KNX Monitor: Code, Doku und gerenderte
Seite sagen wieder dasselbe, der Umriss hat genug Kontrast, und was KNX
Monitor gebaut hat, liegt jetzt im Paket.

### Geändert

- **`line-strong` ist dunkler** und hat jetzt mindestens 3:1 zu `bg`,
  `surface` und `sunken` (WCAG 1.4.11), in allen Neutralen. Seit 0.6.0 ist
  er der einzige Umriss von Feldern, Knöpfen, Karten und Dialogen und lag bei
  1,5 bis 2,3:1. Entschieden: eine Umrissfarbe bleibt, sie wird kräftiger.

  | Neutrale | vorher | jetzt | zu `bg` |
  | --- | --- | --- | --- |
  | hell | `#C8C9C0` | `#8A8B84` | 1,60 → 3,29 |
  | dunkel | `#42453E` | `#656760` | 1,91 → 3,25 |
  | Gelände dunkel | `#4A5838` | `#667154` | 2,32 → 3,43 |
  | Home Assistant hell | `#BDBDBD` | `#8B8B8B` | 1,80 → 3,26 |
  | Home Assistant dunkel | `#474747` | `#676767` | 2,03 → 3,34 |

- `onError` im `ColorScheme` ist jetzt `on-critical` (hell `#FFFFFF`, dunkel
  `#121311`); vorher hing es an `surface` bzw. `bg` und damit am Gastgeber.
- `HorizontRail` ist standardmäßig `HzSize.sidebar` breit (unverändert 240).
- Symbolgrößen im Paket kommen aus `HzIconSize` (Werte unverändert).

### Neu

- Tokens: `color.status.*.on-critical`; `color.data` (sequenzielle Rampe in
  fünf Stufen für Heatmaps, ein Ton, weder Akzent noch Status);
  `size.sidebar` 240, `size.inspector` 300, `size.grid-card` 240,
  `size.form` 400, `size.search` 320; `icon-size` (badge 14, inline 16, row
  18, bar 22, tab 24). Im CSS als `--on-critical`, `--data-1` bis `--data-5`,
  `--size-*` und `--icon-*`.
- Symbole: gefüllt `star_fill` und `push_pin_fill` (Codepoint 0xF0000 + der
  umrissene). `tool/build_symbols.py` kennt dafür die Zeile `name:fill`.
- Flutter, aus KNX Monitor übernommen:
  - `Kennung(text, count:, oneLine:)`: einzeilig kürzt der Begriff mit „…“,
    der Zähler bleibt; `horizontMetaSeparator` („ · “).
  - `HorizontSectionHeader`: Kennung mit Zähler und leise Aktionen rechts.
  - `HorizontMetric` und `HorizontMetricRow`.
  - `HorizontStatusLine`: Zustand im Fließtext, Zeichen und Wort in der
    Statusfarbe.
  - `HorizontLetterBadge`: Kürzel als quadratisches Kennzeichen.
  - `HorizontEmptyHint`.
  - `horizontDialogAction` mit `destructive`, und
    `HorizontTheme.of(context).criticalButton` für den `FilledButton` einer
    unumkehrbaren Aktion. KNX nutzte dafür bisher zwei verschiedene
    Vordergründe (`bg` und `onAccent`).
  - `HorizontColors.onCritical` und `HorizontColors.dataRamp`.
  - `package:horizont/testing.dart` mit `loadHorizontFonts()` für Goldens.
- Tests: `line-strong` 3:1 auf allen Flächen, `accent-text` auf
  `accent-tint`, `on-critical` auf `critical`, Statusfarben auf `bg` und
  `surface`, die Datenrampe (monoton, letzte Stufe 3:1).
- Showcase-Goldens mit `HorizontField`, FAB, Tablet (Seitenleiste, FAB mit
  Wort) und KNX in Home Assistant hell und dunkel.

### Doku

- Eine FAB-Regel statt zwei: unter 600 quadratisch mit Symbol und Tooltip,
  ab 600 mit Wort, auf iOS wie auf Android.
- Die bewussten Abweichungen von der Plattform nennen jetzt auch die getönte
  Tab-Bar und den FAB auf iOS.
- Tab-Bar überall gleich beschrieben und im Entwurf gleich gezeichnet: die
  Tönung umschließt Icon und Wort, Icon in `accent-text`, Wort halbfett in
  `text`.
- Felder mit `HorizontField` (Beschriftung darüber), „Ansichten unten, Menü
  links“ statt „ab 600 Seitenleiste“, Radius 6 für Kästen neben Feldern, ein
  Umriss in `line-strong`, Gastgeber nur in Flutter, gemessene Größe des
  Symbol-Subsets, der Blog hängt an einem Tag.

### Heben

- Apps: `ref: v0.6.1`. Eigene Zahlen für Formular, Suche, Seitenleiste,
  Inspektor und Kartenraster durch `HzSize.*` ersetzen, `critical`-Knöpfe auf
  `criticalButton` bzw. `horizontDialogAction(…, destructive: true)`,
  Heatmaps auf `colors.dataRamp`, eigene Kopien von SectionLabel, Metric,
  TypeBadge, EmptyHint und dem Schriftladen in Tests durch die Paket-Widgets.
  Goldens neu erzeugen: alle Umrisse sind dunkler.
- Seiten: `hugo mod get github.com/regetskcob/horizont@v0.6.1`.

## 0.6.0

KNX Monitor ist die erste App auf Horizont; was dort am Gerät entschieden
wurde, gilt für alle Apps.

- Hauptaktion als FAB auf jeder Touch-Plattform, auch iOS; mit Zeiger in der
  Werkzeugleiste.
- `HorizontField`: die Beschriftung über dem Feld, Feld und Beschriftung als
  eine Gruppe für den Screenreader.
- Ein Umriss für alles mit Rahmen: `line-strong`. `line` trennt nur Zeilen.
- Tab-Bar unten mit Tönung statt Linie, die Tönung umschließt Icon und Wort,
  die Leiste ist nur so hoch wie ihre Tabs.
- Kästen zwischen Feldern und Knöpfen nehmen deren Radius 6.
- Knöpfe behalten mit Zeiger die Steuerhöhe 28.
- Gastgeber-Neutrale für Home Assistant (`HorizontHost.homeAssistant`).
- Symbole für KNX Monitor, darunter Wetter, Seitenleiste auf und zu.
- Showcase-Goldens.
