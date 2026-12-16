// Poster A0 hochkant, Variante 6: Aufbau wie Variante 3, Inhalt wie Variante 5
#let dunkel = black
// Rot aus dem Logo der Hochschule München
#let akzent = rgb("#FC5555")
#let grau = rgb("#5b6675")
#let linie = luma(215)

#let hm-logo = image("bilder/hm_logo.svg", height: 9cm)

#set page(paper: "a0", margin: (x: 3.5cm, top: 3cm, bottom: 3.5cm), fill: white)

// Deutsche Silbentrennung auch im Flattersatz, aber sparsam:
// hohe Kosten je Trennung, kurze Wörter und Namen bleiben ganz
#set text(lang: "de", region: "DE", hyphenate: true, costs: (hyphenation: 300%), size: 38pt, font: "Libertinus Serif", fill: dunkel)
#set par(leading: 0.55em, spacing: 0.9em, linebreaks: "optimized")
#show regex("\b(\p{L}{1,10}|CommsCubes?|Meshtastic)\b"): set text(hyphenate: false)

// Überschriften: Nummer in Akzentfarbe, feine Linie darunter
#set heading(numbering: "1")
#show heading.where(level: 1): set text(size: 60pt, hyphenate: false)
#show heading.where(level: 1): it => block(
  above: 2cm,
  below: 1cm,
  width: 100%,
  stroke: (bottom: 0.06cm + dunkel),
  inset: (bottom: 0.4cm),
  [#text(fill: akzent, counter(heading).display(it.numbering)) #h(0.4em) #it.body],
)

// Aufzählungszeichen: rotes Dreieck
#let dreieck = box(baseline: -0.12em, polygon(fill: akzent, (0em, 0em), (0.55em, 0.3em), (0em, 0.6em)))
#show title: set text(size: 120pt, weight: "bold")

// Zwischentitel innerhalb eines Teils, ohne Nummer
#show heading.where(level: 2): set text(size: 38pt, hyphenate: false)
#show heading.where(level: 2): it => block(above: 1.4cm, below: 0.6cm, it.body)

#set list(marker: dreieck, body-indent: 0.6em, spacing: 0.7em)

// Bildunterschrift mit fetter Kennung, z. B. „Abbildung 1:“
#set figure(gap: 0.8cm)
#show figure.caption: it => {
  set text(size: 32pt)
  show regex("10\s000-mAh-Akku"): box
  let inhalt = [#strong[#it.supplement #context it.counter.display(it.numbering):] #it.body]
  // Kurze Unterschriften mittig, mehrzeilige linksbündig
  layout(platz => block(width: platz.width, align(if measure(inhalt).width > platz.width { left } else { center }, inhalt)))
}

// Kernaussage eines Teils, steht direkt unter der Überschrift.
// Die drei Kernaussagen ergeben zusammen die Kurzfassung des Posters.
#let kern(inhalt) = block(
  width: 100%,
  below: 1.4cm,
  stroke: (left: 0.35cm + akzent),
  inset: (left: 1.2cm, y: 0.4cm),
  {
    set text(size: 48pt, weight: "bold", hyphenate: false)
    set par(leading: 0.5em)
    inhalt
  },
)

// Vertiefung am Fuß eines Teils, grau hinterlegt und kleiner gesetzt.
// Der Rest des Posters ist ohne sie verständlich.
#let vertiefung(titel, inhalt) = {
  set text(size: 32pt)
  heading(level: 2)[#text(fill: grau, weight: "regular")[Für Interessierte:] #titel]
  inhalt
}

// Kopf
#let kopf = stack(
  spacing: 1.5cm,
  grid(
    columns: (1fr, auto, auto),
    column-gutter: 3cm,
    align: horizon,
    {
      set text(hyphenate: false)
      stack(
        spacing: 1.2cm,
        title[CommsCube],
        text(size: 58pt, style: "italic")[Infrastruktur-unabhängiger Textfunk als Ersatzsystem für den Ernstfall],
        text(size: 36pt, fill: grau)[Dominik~Dethleffsen · Fabian~Fahmüller · Florian~Rößler · Julian~Störig \ Hochschule München],
      )
    },
    image("bilder/logo.svg", width: 14cm),
    hm-logo,
  ),
  line(length: 100%, stroke: 0.25cm + dunkel),
)

// Skizze: Funkgeräte an einem ausgefallenen Mast. Gezeichnet ist die linke Hälfte, die rechte ist gespiegelt.
#let zug(stift, start, ..punkte) = place(curve(stroke: stift, curve.move(start), ..punkte.pos().map(p => curve.line(p))))
#let haelfte = box(width: 9cm, height: 9.4cm, {
  for y in (1.3cm, 5.9cm) {
    place(dx: 0.6cm, dy: y - 1.2cm, rect(width: 0.3cm, height: 1.2cm, fill: dunkel)) // Antenne
    place(dx: 0.3cm, dy: y, rect(width: 1.5cm, height: 2.6cm, inset: 0.35cm, stroke: 0.18cm + dunkel, rect(width: 100%, height: 0.6cm, fill: dunkel)))
  }
  let funk = (paint: luma(150), thickness: 0.14cm, dash: (0.4cm, 0.35cm))
  zug(funk, (2cm, 2.6cm), (6.8cm, 4cm))
  zug(funk, (2cm, 7.2cm), (6.8cm, 5.8cm))
  zug(0.15cm + dunkel, (9cm, 0.3cm), (7.3cm, 9.2cm), (9cm, 7.9cm), (7.7cm, 6.9cm), (9cm, 5.7cm), (8.2cm, 4.7cm), (9cm, 3.5cm), (8.6cm, 2.5cm)) // Mast
  zug(0.45cm + akzent, (7.5cm, 3.4cm), (9cm, 4.9cm), (7.5cm, 6.4cm)) // Kreuz
})
#let ausfall = stack(dir: ltr, haelfte, scale(x: -100%, haelfte))

// Mesh-Skizze
#let mesh = {
  let knoten = (
    (2, 14), (8, 4), (10, 17), (16, 9), (21, 19), (24, 3), (28, 12), (34, 6), (33, 18),
  )
  let kanten = ((0, 1), (0, 2), (1, 3), (2, 3), (2, 4), (3, 5), (3, 6), (4, 6), (5, 7), (6, 7), (6, 8), (4, 8))
  let weg = ((0, 2), (2, 3), (3, 6), (6, 8))
  let e = 0.62cm
  box(width: 36 * e, height: 20 * e, {
    for (a, b) in kanten {
      let aktiv = weg.contains((a, b))
      place(line(
        start: (knoten.at(a).at(0) * e, knoten.at(a).at(1) * e),
        end: (knoten.at(b).at(0) * e, knoten.at(b).at(1) * e),
        stroke: if aktiv { 0.45cm + akzent } else { 0.12cm + luma(190) },
      ))
    }
    for (i, (x, y)) in knoten.enumerate() {
      let rand = if i == 0 or i == 8 { dunkel } else { akzent }
      place(dx: x * e - 0.7cm, dy: y * e - 0.7cm, circle(radius: 0.7cm, fill: white, stroke: 0.28cm + rand))
    }
    let (ax, ay) = knoten.first()
    let (bx, by) = knoten.last()
    place(dx: ax * e - 1.2cm, dy: ay * e + 1.2cm, text(size: 44pt, weight: "bold")[A])
    place(dx: bx * e + 1.1cm, dy: by * e - 0.5cm, text(size: 44pt, weight: "bold")[B])
  })
}

// Explosionszeichnung mit nummerierten Teilen, Beschriftung in gleichen Abständen.
// Je Teil: Punkt in der Zeichnung in Pixeln der Vorlage (596 × 1088) und Name
#let explosion(breite: 10cm) = {
  let teile = (
    (547, 199, [Gehäuse vorn]),
    (392, 377, [E-Paper, 4,2 Zoll]),
    (250, 573, [Basisplatine]),
    (425, 580, [Tastenfeld]),
    (261, 667, [Funkmodul RAK4631]),
    (293, 682, [Summer]),
    (191, 705, [Satellitenortung (GPS)]),
    (444, 848, [Drehrad]),
    (520, 849, [Gehäuse hinten]),
    (185, 862, [Notfall-Taster]),
    (564, 1007, [Akku, 10~000~mAh]),
  )
  let px = breite / 596
  let hoehe = 1088 * px
  let spalte = breite + 0.9cm
  set text(size: 32pt, hyphenate: false)
  block(width: 100%, height: hoehe, {
    place(image("bilder/explosionszeichnung.png", width: breite))
    for (i, (x, y, name)) in teile.enumerate() {
      let mitte = (i + 0.5) * hoehe / teile.len()
      let nummer = text(size: 28pt, weight: "bold")[#(i + 1)]
      place(line(start: (x * px, y * px), end: (spalte, mitte), stroke: 0.07cm + dunkel))
      place(dx: x * px - 0.15cm, dy: y * px - 0.15cm, circle(radius: 0.15cm, fill: dunkel))
      place(left + horizon, dx: spalte, dy: mitte - hoehe / 2, grid(
        columns: 2, column-gutter: 0.4cm, align: horizon,
        circle(radius: 0.7cm, fill: akzent, inset: 0cm, align(center + horizon, nummer)), name,
      ))
    }
  })
}

// Literatur, Einträge auf drei Spalten verteilt (dafür feste Höhe)
#let literatur = block(width: 100%, stroke: (top: 0.08cm + linie), inset: (top: 1cm))[
  #set text(size: 21pt, fill: grau)
  #block(height: 10.2cm, columns(3, gutter: 3cm, bibliography("refs.bib", title: none, style: "ieee")))
]


// Aufbau jedes Teils: Kernaussage, Einzelheiten unter Zwischentiteln, Vertiefung.

#let teil-1 = [
  = Motivation
  #kern[Helfer müssen sich auch dann verständigen, wenn Handynetz und Behördenfunk ausfallen.]

  Handynetz und Behördenfunk brauchen Funkmasten. Fallen diese aus, etwa bei Stromausfall, erreichen Helfer einander nicht mehr über größere Entfernungen.

  #figure(
    block(stroke: 0.05cm + linie, width: 100%, inset: 0.8cm, align(center, ausfall)),
    caption: [Behördenfunk: Ohne Mast kein Netz],
  ) <abb-ausfall>

  == Einsatzbeispiele
  - Blackout: Mit dem Strom fallen Handynetz und Behördenfunk aus. Hilfsstationen bleiben trotzdem in Kontakt.
  - Großeinsatz: Die Netze laufen, aber der Einsatzfunk ist überlastet. Material und Verpflegung werden über den CommsCube abgestimmt.

  == Anforderungen
  - Reicht mehrere Kilometer weit.
  - Sendet freie und gespeicherte Texte sowie Notfall-Meldungen.
  - Ist ohne Funkausbildung und mit Handschuhen bedienbar.
  - Bleibt bei Sonne und Dunkelheit lesbar.
  - Läuft mehrere Tage ohne Aufladen.
]

#let vertiefung-1 = vertiefung[Behördenfunk][
  Polizei, Feuerwehr und Rettungsdienst nutzen den BOS-Digitalfunk, der auf dem Funkstandard TETRA beruht. BOS steht für Behörden und Organisationen mit Sicherheitsaufgaben.

  Der Digitalfunk kann bei Großschadenslagen ausfallen oder überlastet sein. Der CommsCube ersetzt ihn nicht im Regelbetrieb, sondern springt ein, wenn gewohnte Wege ausfallen.
]

#let teil-2 = [
  = Lösungsansatz
  #kern[Jedes Gerät leitet Nachrichten für andere weiter. So entsteht ein Netz ohne Masten und Zentrale.]

  == Mesh-Netz
  #figure(
    block(stroke: 0.05cm + linie, width: 100%, inset: 0.8cm, align(center, scale(71%, reflow: true, mesh))),
    caption: [Weg einer Nachricht von A nach B],
  ) <abb-mesh>

  - Das "Mesh" (englisch für Netz) wächst mit jedem weiteren Gerät.
  - Fällt ein Gerät aus, nimmt die Nachricht einen anderen Weg.
  - Alle Nachrichten sind mit AES verschlüsselt @meshtastic-enc.

  == Aufbau des Geräts
  #figure(
    explosion(),
    caption: [Explosionszeichnung der einzelnen Module. 3D-Modelle der Platinen: RAKwireless @rak-3d, WeAct @weact-3d],
  ) <abb-explosion>

  - Funk: LoRa bei 868~MHz, lizenzfrei. Überträgt wenig Daten, dafür weit und energiesparend @lora-wiki.
]

#let vertiefung-2 = vertiefung[Software][
  - Meshtastic: quelloffene Software, von uns um eine eigene Anzeige und Standardnachrichten erweitert @meshtastic-intro.
  - Managed Flooding: Geräte mit schwachem Empfang senden zuerst, denn sie liegen meist am Rand der Reichweite. Wer eine Nachricht schon von anderen weitergeleitet hört, sendet sie nicht noch einmal @meshtastic-algo.
  - Hop-Limit: Eine Nachricht wird bis zu dreimal weitergeleitet @meshtastic-lora.
]

#let teil-3 = [
  = Ergebnis
  #kern[Eine Akkuladung reicht für rund 7~Tage Dauerbetrieb, in Bereitschaft für rund 20~Tage.]

  == Energiebedarf
  #figure(
    image("bilder/energie_laufzeit_rot_breit.svg"),
    caption: [Geschätzte Laufzeit je Akkuladung \ \* Leitet nur Nachrichten anderer weiter, ohne Anzeige und Ortung.],
  ) <abb-energie>

  == Szenarien
  - Bereitschaft: 12 gesendete Nachrichten pro Stunde, Ortung aus.
  - Einsatz: 42 Nachrichten pro Stunde, Ortung alle 15 Minuten.
  - Dauerbetrieb: 130 Nachrichten pro Stunde, Ortung läuft ständig.

  == Vergleich mit dem Handy
  Ein Handy hält etwa einen Tag. Der CommsCube hält im Dauerbetrieb rund siebenmal so lange, mit der Ladung von etwa zwei Handyakkus @handyakku.

  == Fazit
  #grid(
    columns: (1fr, 8.8cm),
    column-gutter: 1cm,
    align: horizon,
    [Ein Mesh aus mehreren #box[CommsCubes] eignet sich als redundantes Funksystem für Textnachrichten. Es kommt ohne Infrastruktur aus und der Akku reicht für mehrere Tage.],
    image("bilder/commscube_foto.png"),
  )
]

#let vertiefung-3 = vertiefung[Akkulaufzeit][
  Laufzeit $T$ aus nutzbarem Anteil $eta$, Ladung $C$ und mittlerem Strom $I$ im Dauerbetrieb:

  $ T &= (eta dot C) / I = (0","85 dot 10 thin 000 "mAh") / (49 "mA") \
      &approx 173 "h" approx 7 "Tage" $

  Von den 49~mA braucht die Ortung 27~mA und der Funk 19~mA, berechnet aus Datenblättern @l76k @rak4631. Die 85~% sind eine Annahme für Kälte und Alterung.
]

// Drei Teile von links nach rechts, getrennt durch senkrechte Linien.
// Darunter je eine Vertiefung, alle drei gleich hoch.
#let trennlinie = align(center, line(angle: 90deg, length: 100%, stroke: 0.06cm + linie))
#let teile = grid(
  columns: (1fr, 3cm, 1fr, 3cm, 1fr),
  rows: (1fr, auto),
  row-gutter: 1cm,
  inset: (x, y) => if y == 1 and calc.even(x) { 1.2cm } else { 0cm },
  fill: (x, y) => if y == 1 and calc.even(x) { luma(242) },
  teil-1, trennlinie, teil-2, trennlinie, teil-3,
  vertiefung-1, [], vertiefung-2, [], vertiefung-3,
)

// Ganze Seite als Raster mit fester Höhe
#block(height: 100%, grid(
  rows: (auto, 1fr, auto),
  row-gutter: 1.5cm,
  kopf,
  teile,
  literatur,
))
