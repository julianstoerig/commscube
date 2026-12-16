#let rot = rgb("#FC5555")
#let grau = luma(100)

#set document(title: "CommsCube")
#set page("a0", margin: 3cm)
#set grid(gutter: 3cm)
#set text(38pt, lang: "de", hyphenate: true, costs: (hyphenation: 300%))
#show regex("\b(\p{L}{1,10}|CommsCubes?|Meshtastic)\b"): set text(hyphenate: false)
#set par(leading: 0.55em, spacing: 0.9em, linebreaks: "optimized")
#set line(stroke: 2pt)

// überschriften
#show title: set text(120pt)
#show title: set block(below: 1.2cm)
#show heading: set text(38pt, hyphenate: false)
#show heading.where(level: 1): set text(60pt)
#show heading.where(level: 1): set block(width: 100%, stroke: (bottom: 2pt), inset: (bottom: 0.4cm), below: 0.8cm)
#set heading(numbering: n => text(rot)[#n])
#show heading.where(level: 2): set heading(numbering: none)

// listen und bilder
#set list(marker: text(rot)[▶])
#show figure.caption: set text(32pt)
#let rahmen = rect.with(width: 100%, inset: 0.6cm, stroke: 1pt + gray)

// kernaussage unter der überschrift
#let kern(inhalt) = block(
  stroke: (left: 10pt + rot),
  inset: (left: 1.2cm, y: 0.2cm),
  text(48pt, hyphenate: false, strong(inhalt)),
)

// funkgeräte an einem ausgefallenen mast
#let ausfall = box(width: 18cm, height: 9.4cm, {
  for (x, y) in ((0.3cm, 1.3cm), (0.3cm, 5.9cm), (16.2cm, 1.3cm), (16.2cm, 5.9cm)) {
    place(line(start: (x + 0.75cm, y + 1.3cm), end: (9cm, 4.9cm), stroke: (paint: gray, thickness: 4pt, dash: (0.4cm, 0.35cm))))
    place(dx: x + 0.2cm, dy: y - 1.2cm, rect(width: 0.3cm, height: 1.2cm, fill: black))
    place(dx: x, dy: y, rect(width: 1.5cm, height: 2.6cm, fill: white, stroke: 5pt, inset: 0.35cm, rect(width: 100%, height: 0.6cm, fill: black)))
  }
  place(polygon(fill: white, stroke: 5pt, (7.3cm, 9.2cm), (10.3cm, 6.9cm), (8.2cm, 4.7cm), (9.4cm, 2.5cm), (9cm, 0.3cm), (10.7cm, 9.2cm), (7.7cm, 6.9cm), (9.8cm, 4.7cm), (8.6cm, 2.5cm), (9cm, 0.3cm)))
  place(line(start: (7.5cm, 3.4cm), end: (10.5cm, 6.4cm), stroke: 13pt + rot))
  place(line(start: (7.5cm, 6.4cm), end: (10.5cm, 3.4cm), stroke: 13pt + rot))
})

// weg einer nachricht durch das mesh
#let mesh = {
  let knoten = ((1cm, 6cm), (3.5cm, 1.8cm), (4.4cm, 7.5cm), (7cm, 4cm), (9.2cm, 8.4cm), (10.6cm, 1.3cm), (12.3cm, 5.3cm), (15cm, 2.6cm), (14.5cm, 7.9cm))
  let weg(stift, ..nummern) = place(polygon(stroke: stift, ..nummern.pos().map(n => knoten.at(n))))
  let kreis(n, farbe, name) = place(dx: knoten.at(n).at(0) - 0.7cm, dy: knoten.at(n).at(1) - 0.7cm, circle(radius: 0.7cm, fill: farbe, inset: 0cm, align(center + horizon, text(32pt, white, strong(name)))))
  box(width: 15.8cm, height: 9cm, {
    weg(3pt + gray, 0, 1, 3, 5, 7, 6, 8, 4, 6, 3, 2, 4, 2)
    weg(10pt + rot, 0, 2, 3, 6, 8, 6, 3, 2)
    for n in range(1, 8) { kreis(n, rot, none) }
    kreis(0, black)[A]
    kreis(8, black)[B]
  })
}

// explosionszeichnung mit nummerierten teilen
#let explosion = box(width: 100%, height: 18.3cm, {
  place(image("bilder/explosionszeichnung.png", width: 10cm))
  let teile = (
    (9.2cm, 3.3cm, [Gehäuse vorn]),
    (6.6cm, 6.3cm, [E-Paper, 4,2 Zoll]),
    (4.2cm, 9.6cm, [Basisplatine]),
    (7.1cm, 9.7cm, [Tastenfeld]),
    (4.4cm, 11.2cm, [Funkmodul RAK4631]),
    (4.9cm, 11.4cm, [Summer]),
    (3.2cm, 11.8cm, [Satellitenortung (GPS)]),
    (7.4cm, 14.2cm, [Drehrad]),
    (8.7cm, 14.2cm, [Gehäuse hinten]),
    (3.1cm, 14.5cm, [Notfall-Taster]),
    (9.5cm, 16.9cm, [Akku, 10~000~mAh]),
  )
  for (i, (x, y, name)) in teile.enumerate() {
    let mitte = (i + 0.5) * 1.66cm
    place(line(start: (x, y), end: (11cm, mitte)))
    place(dx: x - 0.15cm, dy: y - 0.15cm, circle(radius: 0.15cm, fill: black))
    place(dx: 10.9cm, dy: mitte - 0.7cm, circle(radius: 0.7cm, fill: rot, inset: 0cm, align(center + horizon, text(28pt)[*#(i + 1)*])))
    place(dx: 12.7cm, dy: mitte - 0.35cm, text(32pt, name))
  }
})

// kopf
#grid(
  columns: (1fr, auto, auto),
  align: horizon,
  [
    #title()
    #text(58pt, hyphenate: false)[_Infrastruktur-unabhängiger Textfunk als Ersatzsystem für den Ernstfall_]

    #text(36pt, grau)[Dominik~Dethleffsen · Fabian~Fahmüller · Florian~Rößler · Julian~Störig \ Hochschule München]
  ],
  image("bilder/logo.svg", width: 14cm),
  image("bilder/hm_logo.svg", height: 9cm),
)
#line(length: 100%, stroke: 7pt)

// drei spalten
#grid(
  columns: (1fr, 1fr, 1fr),
  [
    = Motivation
    #kern[Helfer müssen sich auch dann verständigen, wenn Handynetz und Behördenfunk ausfallen.]

    Handynetz und Behördenfunk brauchen Funkmasten. Fallen diese aus, etwa bei Stromausfall, erreichen Helfer einander nicht mehr über größere Entfernungen.

    #figure(
      rahmen(ausfall),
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
  ],
  [
    = Lösungsansatz
    #kern[Jedes Gerät leitet Nachrichten für andere weiter. So entsteht ein Netz ohne Masten und Zentrale.]

    == Mesh-Netz
    #figure(
      rahmen(mesh),
      caption: [Weg einer Nachricht von A nach B],
    ) <abb-mesh>

    - Das "Mesh" (englisch für Netz) wächst mit jedem weiteren Gerät.
    - Fällt ein Gerät aus, nimmt die Nachricht einen anderen Weg.
    - Alle Nachrichten sind mit AES verschlüsselt @meshtastic-enc.

    == Aufbau des Geräts
    #figure(
      explosion,
      caption: [Explosionszeichnung der einzelnen Module. 3D-Modelle der Platinen: RAKwireless @rak-3d, WeAct @weact-3d],
    ) <abb-explosion>

    - Funk: LoRa bei 868~MHz, lizenzfrei. Überträgt wenig Daten, dafür weit und energiesparend @lora-wiki.
  ],
  [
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
      columns: (1fr, 10.5cm),
      gutter: 0.5cm,
      align: horizon,
      [Ein Mesh aus mehreren CommsCubes eignet sich als redundantes Funksystem für Textnachrichten. Es kommt ohne Infrastruktur aus und der Akku reicht für mehrere Tage.],
      image("bilder/commscube_foto.png"),
    )
  ],
)

// graue kästen und literatur am unteren rand
#v(1fr)
#let interessierte = text(grau, weight: "regular")[Für Interessierte:]
#set text(32pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  inset: 1cm,
  fill: luma(242),
  [
    == #interessierte Behördenfunk
    Polizei, Feuerwehr und Rettungsdienst nutzen den BOS-Digitalfunk, der auf dem Funkstandard TETRA beruht. BOS steht für Behörden und Organisationen mit Sicherheitsaufgaben.

    Der Digitalfunk kann bei Großschadenslagen ausfallen oder überlastet sein. Der CommsCube ersetzt ihn nicht im Regelbetrieb, sondern springt ein, wenn gewohnte Wege ausfallen.
  ],
  [
    == #interessierte Software
    - Meshtastic: quelloffene Software, von uns um eine eigene Anzeige und Standardnachrichten erweitert @meshtastic-intro.
    - Managed Flooding: Geräte mit schwachem Empfang senden zuerst, denn sie liegen meist am Rand der Reichweite. Wer eine Nachricht schon von anderen weitergeleitet hört, sendet sie nicht noch einmal @meshtastic-algo.
    - Hop-Limit: Eine Nachricht wird bis zu dreimal weitergeleitet @meshtastic-lora.
  ],
  [
    == #interessierte Akkulaufzeit
    Laufzeit $T$ aus nutzbarem Anteil $eta$, Ladung $C$ und mittlerem Strom $I$ im Dauerbetrieb:

    $ T &= (eta dot C) / I = (0","85 dot 10 thin 000 "mAh") / (49 "mA") \
        &approx 173 "h" approx 7 "Tage" $

    Von den 49~mA braucht die Ortung 27~mA und der Funk 19~mA, berechnet aus Datenblättern @l76k @rak4631. Die 85~% sind eine Annahme für Kälte und Alterung.
  ],
)
#set text(21pt, grau)
#bibliography("refs.bib", title: none)
