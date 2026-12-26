# DL9MSR – Rufzeichen-Schild für den Shack

3D-druckbares Schild mit meinem Amateurfunkrufzeichen **DL9MSR**, Locator **JO43IE** und DOK **I14**. Darunter steht das Rufzeichen in Morsezeichen.
Es steht in einem Standfuß oder hängt über zwei Schlüssellöcher an der Wand.

![Vorschau des Schilds von vier Seiten](DL9MSR_Vorschau.png)

Mehr zu meinem 3D-Druck: <https://www.dl9msr.de/3d-druck/>

## Dateien

| Datei | Inhalt |
|---|---|
| `DL9MSR_Schild.stl` | Schild mit erhabener Schrift, in einem Stück |
| `DL9MSR_Standfuss.stl` | Standfuß |
| `DL9MSR_Standfuss.3mf` | Standfuß als PrusaSlicer-Projekt (Prusa MK4, PLA) |
| `DL9MSR_Vorschau.png` | Ansichten |
| `quelle/` | Konstruktion im Textformat Partdown (Claude, 3D Builds) mit allen Maßen |

## Maße

- Schild: 200 × 106 mm, Platte 5 mm, Schrift 1,2 mm erhaben. Mit den vier Haftscheiben ist es 228 mm breit.
- Standfuß: 130 × 73 × 14 mm, das Schild steht 12° nach hinten geneigt. Der Schlitz hat 0,4 mm Spiel.
- Schlüssellöcher: 140 mm Abstand, für Schrauben mit höchstens 4 mm Schaft und einem Kopf bis 8 mm Durchmesser und 2,4 mm Höhe.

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

Standfuß und Schild sind gedruckt und passen zusammen. Die Wandmontage habe ich noch nicht ausprobiert.

## Eigenes Rufzeichen

Die STL-Dateien enthalten mein Rufzeichen. Texte und Morsezeichen stehen in `quelle/lettering.part.txt`. Der Standfuß passt zu jeder 5 mm dicken Platte.

## Lizenz

[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/deed.de) – DL9MSR. Volltext in [LICENSE](LICENSE).
Nachbauen, verändern und weitergeben ist erlaubt, wenn du den Urheber nennst und Änderungen unter derselben Lizenz weitergibst.
