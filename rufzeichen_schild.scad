// Rufzeichen-Schild für den Shack – anpassbare Vorlage
// DL9MSR, https://github.com/dl9msr/dl9msr-shack-schild, Lizenz CC BY-SA 4.0
// Anleitung: README.md, Abschnitt "Eigenes Rufzeichen"

/* [Dein Schild] */
// Rufzeichen (A-Z, 0-9 und /)
rufzeichen = "DL9MSR";
// Text oben links, zum Beispiel der Locator (leer = nichts)
text_links = "JO43IE";
// Text oben rechts, zum Beispiel der DOK (leer = nichts)
text_rechts = "DOK I14";
// Rufzeichen in Morsezeichen unter der Schrift
morse = true;

/* [Was wird erzeugt] */
// ansicht = Zusammenbau, schild und fuss = zum Drucken, platte und schrift = getrennt für Mehrfarbdrucker
teil = "ansicht"; // [ansicht, schild, fuss, platte, schrift]
// Scheiben an den Ecken gegen Ablösen vom Druckbett, nach dem Druck abschneiden
haftscheiben = true;

/* [Maße in mm] */
// Breite des Schilds (mit Haftscheiben 28 mm mehr)
breite = 200; // [180:1:210]
// Dicke der Platte
dicke = 5; // [5:0.2:8]
// Höhe der erhabenen Schrift
schrift_hoch = 1.2; // [0.6:0.2:3]
// Abstand der Schlüssellöcher
loch_abstand = 140; // [100:1:150]
// Luft im Schlitz des Standfußes
spiel = 0.4; // [0.2:0.1:0.8]
// Neigung nach hinten in Grad
neigung = 12; // [5:1:20]

/* [Hidden] */
$fn = 48;
fuss_laenge = 130;
schriftart = "Liberation Sans:style=Bold"; // wird mit OpenSCAD installiert
rand = 10;                                  // freier Rand links und rechts

// ---------- Zeichentabellen ----------
zeichen = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789/ ";
klein   = "abcdefghijklmnopqrstuvwxyz";
morse_code = [".-","-...","-.-.","-..",".","..-.","--.","....","..",".---","-.-",".-..","--","-.","---",".--.","--.-",".-.","...","-","..-","...-",".--","-..-","-.--","--..",
    "-----",".----","..---","...--","....-",".....","-....","--...","---..","----.","-..-.",""];
// Laufweite jedes Zeichens in Tausendstel der Schriftgröße (Liberation Sans Bold)
laufweite = [722,722,722,722,667,611,778,722,278,556,722,611,833,722,778,667,778,722,667,611,722,667,944,667,667,611,
    556,556,556,556,556,556,556,556,556,556,278,278];

function nr(z) = let(k = search(z, klein), g = search(z, zeichen)) len(k) > 0 ? k[0] : len(g) > 0 ? g[0] : undef;
function gross(t) = [for (z = t) nr(z) == undef ? z : zeichen[nr(z)]];
function verbinde(a, i = 0) = i >= len(a) ? "" : str(a[i], verbinde(a, i + 1));
function summe(a, i = 0) = i >= len(a) ? 0 : a[i] + summe(a, i + 1);
function breite_text(t, h, ab) = h * 1.3889 / 1000 * ab * summe([for (z = t) nr(z) == undef ? 800 : laufweite[nr(z)]]);

ruf = verbinde(gross(rufzeichen));
for (z = ruf) assert(nr(z) != undef, str("Zeichen nicht erlaubt im Rufzeichen: ", z));

// ---------- Schrift ----------
// Schreibt t mit Versalhöhe h und staucht den Text in der Breite, wenn er nicht in max_b passt
module zeile(t, h, max_b, ab, ausrichtung) {
    b = breite_text(t, h, ab);
    scale([min(1, max_b / max(b, 1)), 1])
        text(t, size = h, font = schriftart, halign = ausrichtung, spacing = ab, $fn = 16);
}

// Morse-Raster: Punkt 1, Strich 3, Lücke im Zeichen 1, Lücke zwischen Zeichen 3
function code(i) = morse_code[nr(ruf[i])];
function laenge(c) = len(c) == 0 ? 0 : summe([for (s = c) s == "-" ? 3 : 1]) + len(c) - 1;
function start(i) = i == 0 ? 0 : start(i - 1) + laenge(code(i - 1)) + 3;
function start_in(c, j) = j == 0 ? 0 : start_in(c, j - 1) + (c[j - 1] == "-" ? 4 : 2);
einheiten = start(len(ruf) - 1) + laenge(code(len(ruf) - 1));
raster = min(2.7, (breite - 2 * rand + 1) / einheiten);
if (morse && raster < 1.8)
    echo(str("HINWEIS: Die Morsezeichen werden sehr klein (Raster ", raster, " mm). Besser morse = false setzen."));

module morsezeile() {
    d = raster * 4 / 3;
    for (i = [0 : len(ruf) - 1]) let (c = code(i))
        for (j = [0 : 1 : len(c) - 1]) {
            x = (start(i) + start_in(c, j) - einheiten / 2 + 0.5) * raster;
            hull() {
                translate([x, 17]) circle(d = d, $fn = 20);
                if (c[j] == "-") translate([x + 2 * raster, 17]) circle(d = d, $fn = 20);
            }
        }
}

module bogen(r) {
    difference() {
        circle(r = r + 1.2);
        circle(r = r - 1.2);
        polygon([[0, 0], [100 * cos(28), 100 * sin(28)], [100, -100], [-100, -100], [-100 * cos(28), 100 * sin(28)]]);
    }
    for (s = [-1, 1]) translate([s * r * cos(28), r * sin(28)]) circle(d = 2.4, $fn = 20);
}

module schrift() {
    linear_extrude(schrift_hoch) {
        translate([0, morse ? 25 : 20]) zeile(ruf, 32, breite - 2 * rand, 1, "center");
        // Kleine Schrift etwas kräftiger und weiter gesetzt, damit sie sauber druckt
        translate([-breite / 2 + rand + 1, 61.5]) offset(r = 0.15) zeile(text_links, 9, breite / 2 - rand - 26, 1.08, "left");
        translate([breite / 2 - rand - 1, 61.5]) offset(r = 0.15) zeile(text_rechts, 9, breite / 2 - rand - 26, 1.08, "right");
        if (morse) morsezeile();
        translate([-1.2, 61]) square([2.4, 9]);
        translate([0, 70]) { circle(d = 6.5); for (r = [11, 20, 29]) bogen(r); }
    }
}

// ---------- Platte ----------
module umriss() {
    offset(r = -9) offset(r = 9) {
        translate([-breite / 2 + 10, 10]) offset(r = 10) square([breite - 20, 56]);
        translate([0, 68]) circle(r = 38);
    }
}

// Schlüssellöcher: hinten Schlüsselform, innen ein breiter Schlitz, der den Schraubenkopf hält
module loecher(innen) {
    for (x = [-1, 1]) translate([x * loch_abstand / 2, 0]) {
        translate([0, 42]) circle(d = 9);
        hull() for (y = [42, 52]) translate([0, y]) circle(d = innen ? 9 : 4.6);
    }
}

// Eine Scheibe der Platte von z = von bis z = bis
module lage(von, bis) { translate([0, 0, von]) linear_extrude(bis - von) children(); }

module platte() {
    lage(0, 0.4) difference() {
        union() {
            umriss();
            if (haftscheiben) for (x = [-1, 1], y = [9, 67]) translate([x * (breite / 2 + 2), y]) circle(d = 24);
        }
        loecher(false);
    }
    lage(0.4, 1.6) difference() { umriss(); loecher(false); }
    lage(1.6, 4) difference() { umriss(); loecher(true); }
    lage(4, dicke - 0.8) umriss();
    // gebrochene Vorderkante in zwei Stufen
    for (i = [1, 2]) lage(dicke - 1.2 + 0.4 * i, dicke - 0.8 + 0.4 * i) offset(delta = -0.4 * i) umriss();
}

module schild() { platte(); translate([0, 0, dicke]) schrift(); }

// ---------- Standfuß ----------
module fuss() {
    m = [57.98, 112.97]; // Mittelpunkt der Rampe, Radius 110
    difference() {
        intersection() {
            rotate([90, 0, 90]) translate([0, 0, -fuss_laenge / 2]) linear_extrude(fuss_laenge)
                difference() {
                    polygon([[-17, 0], [56, 0], [56, 3], [10, 14], [-10, 14]]);
                    translate(m) circle(r = 110, $fn = 720);
                }
            translate([-fuss_laenge / 2 + 8, -9, -1]) linear_extrude(30) offset(r = 8) square([fuss_laenge - 16, 57]);
        }
        translate([0, 0, 4]) rotate([-neigung, 0, 0])
            translate([-fuss_laenge, -(dicke + spiel) / 2, 0]) cube([2 * fuss_laenge, dicke + spiel, 40]);
    }
}

// ---------- Ausgabe ----------
if (teil == "schild") schild();
else if (teil == "fuss") fuss();
else if (teil == "platte") platte();
else if (teil == "schrift") translate([0, 0, dicke]) schrift();
else {
    color("#1f1f21") fuss();
    translate([0, 0, 4]) rotate([90 - neigung, 0, 0]) translate([0, 0, -dicke / 2]) {
        color("#1f1f21") platte();
        color("#ff6a13") translate([0, 0, dicke]) schrift();
    }
}
