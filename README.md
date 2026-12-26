# DL9MSR – Rufzeichen-Schild für den Shack

3D-druckbares Schild mit meinem Amateurfunkrufzeichen **DL9MSR**, Locator **JO43IE** und DOK **I14**. Darunter steht das Rufzeichen in Morsezeichen.
Es steht in einem Standfuß oder hängt über zwei Schlüssellöcher an der Wand.

![Das gedruckte Schild im Standfuß](foto.jpg)

**Du willst ein Schild mit deinem Rufzeichen?** Dann geht es hier weiter: [Eigenes Rufzeichen](#eigenes-rufzeichen).

![Vorschau des Schilds von vier Seiten](DL9MSR_Vorschau.png)

Mehr zu meinem 3D-Druck: <https://www.dl9msr.de/3d-druck/>

## Dateien

| Datei | Inhalt |
|---|---|
| `rufzeichen_schild.scad` | **Anpassbare Vorlage für jedes Rufzeichen** (OpenSCAD) |
| `DL9MSR_Schild.stl` | Schild mit erhabener Schrift, in einem Stück |
| `DL9MSR_Standfuss.stl` | Standfuß |
| `DL9MSR_Standfuss.3mf` | Standfuß als PrusaSlicer-Projekt (Prusa MK4, PLA) |
| `foto.jpg`, `DL9MSR_Vorschau.png`, `vorschau_beispiel.png` | Foto und Ansichten |
| `quelle/` | Ursprüngliche Konstruktion meines Schilds im Textformat Partdown (Claude, 3D Builds), zum Anpassen nicht nötig |

## Maße

- Schild: 200 × 106 mm, Platte 5 mm, Schrift 1,2 mm erhaben. Mit den vier Haftscheiben ist es 228 mm breit.
- Standfuß: 130 × 73 × 14 mm, das Schild steht 12° nach hinten geneigt. Der Schlitz hat 0,4 mm Spiel.
- Schlüssellöcher: 140 mm Abstand, für Nägel oder Schrauben mit höchstens 4 mm Schaft und einem Kopf bis 8 mm Durchmesser und 2,4 mm Höhe.

## Drucken

Gedruckt auf einem Prusa MK4 mit 0,4-mm-Düse in PLA.

| | Schild | Standfuß |
|---|---|---|
| Schichthöhe | 0,2 mm | 0,2 mm |
| Wände | 3 | 3 |
| Füllung | 15 % Gyroid | 30 % Gyroid |
| Rand (Brim) | 5 mm, Schürze 0 | 5 mm |
| Stützen | keine | keine |
| Farbe | Schwarz, ab 5,20 mm Orange | Schwarz |

- **Farbwechsel:** In PrusaSlicer in der Vorschau bei 5,20 mm Höhe einen Farbwechsel einfügen.
- **Warping:** Die große, flache Platte löst sich leicht vom Druckbett, dann werden Schrift und Oberfläche unsauber. Dagegen helfen die Haftscheiben an den Ecken und der Rand. Das Druckblech vorher entfetten und das Gehäuse des Druckers bei PLA offen lassen.
- **Nach dem Druck:** Haftscheiben und Rand abschneiden. Die Unterkante muss glatt sein, damit das Schild in den Schlitz passt.

- **Aufstellen:** Die lange, flache Rampe des Standfußes gehört nach hinten, dann lehnt das Schild leicht zurück. Es passt auch andersherum in den Schlitz, neigt sich dann aber nach vorn.
- **Aufhängen:** Am besten mit zwei Nägeln im Abstand von 140 mm. Die Köpfe sollen etwa 4 mm aus der Wand stehen, dann liegt das Schild flach an. Bilderhaken sind weniger geeignet, damit steht es etwas von der Wand ab.

Standfuß und Schild sind gedruckt und passen zusammen. Das Aufhängen ist auch ausprobiert.

## Eigenes Rufzeichen

Du brauchst nur das kostenlose Programm [OpenSCAD](https://openscad.org/downloads.html) (getestet mit Version 2021.01) und die Datei `rufzeichen_schild.scad`. Programmieren musst du nicht.

![Beispiel mit einem anderen Rufzeichen](vorschau_beispiel.png)

### 1. Vorlage öffnen

1. Oben auf dieser Seite **Code → Download ZIP** wählen und die ZIP-Datei entpacken.
2. `rufzeichen_schild.scad` mit OpenSCAD öffnen.
3. Rechts erscheint der **Customizer** mit den Eingabefeldern. Fehlt er, im Menü **Window** (Fenster) den Haken bei **Hide Customizer** entfernen.

### 2. Texte ändern

| Feld | Bedeutung | Beispiel |
|---|---|---|
| `rufzeichen` | Dein Rufzeichen: Buchstaben, Ziffern und `/` | `DL9MSR` |
| `text_links` | Text oben links, zum Beispiel der Locator | `JO43IE` |
| `text_rechts` | Text oben rechts, zum Beispiel der DOK | `DOK I14` |
| `morse` | Morsezeichen unter dem Rufzeichen an oder aus | an |

Die Morsezeichen entstehen automatisch aus dem Rufzeichen. Lange Rufzeichen werden schmaler, damit sie auf das Schild passen. Ein leeres Textfeld lässt den Text weg.

Mit **F5** siehst du die Vorschau. Du kannst die Werte auch direkt oben im Text der Datei ändern, dann bleiben die Anführungszeichen stehen: `rufzeichen = "DL1ABC";`

### 3. STL-Dateien erzeugen

Schild und Standfuß werden nacheinander erzeugt:

1. Bei `teil` den Wert **schild** wählen.
2. **F6** drücken (Rendern) und warten, bis unten „Rendering finished“ steht. Das Schild braucht etwa ein bis zwei Minuten.
3. **F7** drücken und die Datei als STL speichern, zum Beispiel `schild.stl`.
4. Bei `teil` den Wert **fuss** wählen und mit F6 und F7 genauso als `fuss.stl` speichern.

| `teil` | Ergebnis |
|---|---|
| `ansicht` | Zusammenbau zum Anschauen, nicht zum Drucken |
| `schild` | Schild mit Schrift in einem Stück |
| `fuss` | Standfuß |
| `platte`, `schrift` | Platte und Schrift getrennt, für Drucker mit mehreren Filamenten |

Ohne Oberfläche geht es auch über die Kommandozeile, hier unter Windows in PowerShell:

```powershell
$scad = "C:\Program Files\OpenSCAD\openscad.com"
Set-Content werte.json '{"fileFormatVersion":"1","parameterSets":{
  "schild":{"teil":"schild","rufzeichen":"DL1ABC","text_links":"JO31AA","text_rechts":"DOK X99"},
  "fuss":{"teil":"fuss"}}}'
& $scad -p werte.json -P schild -o schild.stl rufzeichen_schild.scad
& $scad -p werte.json -P fuss -o fuss.stl rufzeichen_schild.scad
```

### 4. Drucken

Es gelten die Einstellungen unter [Drucken](#drucken). Der Farbwechsel liegt immer eine Schicht über der Platte, also bei `dicke` + 0,2 mm. Bei 5 mm Plattendicke sind das 5,20 mm.

### Weitere Maße

- `breite`: Mit Haftscheiben und 5 mm Rand kommen insgesamt 38 mm dazu. Bei 200 mm braucht das Druckbett also mindestens 238 mm Breite.
- `haftscheiben`: Lässt sich abschalten. Das Schild löst sich dann leichter vom Druckbett.
- `dicke` und `spiel`: Beide bestimmen die Schlitzbreite. Nach einer Änderung auch den Standfuß neu erzeugen. Sitzt das Schild zu stramm, `spiel` erhöhen.
- `loch_abstand`: Abstand der beiden Schlüssellöcher für die Wandmontage.

Die Vorlage nutzt die Schrift Liberation Sans, die OpenSCAD mitbringt. Die Buchstaben sehen deshalb etwas anders aus als auf meinem Schild. Die Maße sind gleich, mein Standfuß passt also auch. Mit der Vorlage erzeugte Schilder habe ich im Slicer geprüft, aber noch nicht gedruckt.

## Lizenz

[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.de) – DL9MSR. Volltext in [LICENSE](LICENSE).
Nachbauen, verändern und weitergeben ist erlaubt, wenn du den Urheber nennst und Änderungen unter derselben Lizenz weitergibst.
