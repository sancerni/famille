// Compilation depuis ce dossier (Windows), avec les polices du projet Latex :
// typst compile --font-path "D:/Latex/Font" Surjeteuse-prise-en-main.typ

#set document(title: "Surjeteuse Juki MO-654DEN — prise en main")
#set page(paper: "a4", margin: 20mm, numbering: "1")
#set text(font: "Source Sans 3", size: 11pt, lang: "fr")
#set par(leading: 0.75em, spacing: 0.8em)
#show math.equation: set text(font: ("STIX Two Math", "Cambria Math", "New Computer Modern Math"))
#show math.frac: math.display
#show raw: set text(font: "DejaVu Sans Mono", size: 1em)
#show raw.where(block: true): set text(size: 0.9em)
#show heading: it => block(above: 1.5em, below: 1em)[#it]

// ============================================================================
// Outils : photos légendées et vignettes de vidéos
// ============================================================================
// Photo avec légende ; `reperes` : étiquettes ((x, y, texte), …) placées en % de l’image.
#let photo(fichier, legende, largeur: 100%, reperes: ()) = block(width: largeur, breakable: false, above: 0pt, below: 0pt)[
  #set par(leading: 0.5em)
  #block(above: 0pt, below: 1.5mm, radius: 1.5mm, clip: true)[
    #image(fichier, width: 100%)
    #for (x, y, texte) in reperes {
      place(top + left, dx: x, dy: y, box(fill: rgb("#C62828"), radius: 1mm, inset: (x: 1.2mm, y: 0.9mm),
        text(fill: white, size: 8pt, weight: "bold", texte)))
    }
  ]
  #align(center, text(size: 8.5pt, fill: luma(70), legende))
]

// Vignette cliquable : ouvre la vidéo du sous-dossier « Videos », placé à côté du PDF.
#let video(fichier, vignette, titre, duree) = block(breakable: false, above: 0pt, below: 0pt)[
  #set par(leading: 0.5em)
  #link(fichier, block(above: 0pt, below: 1.5mm, radius: 1.5mm, clip: true)[
    #image(vignette, width: 100%)
    #place(center + horizon, circle(radius: 4.5mm, fill: rgb("#C62828"), stroke: white + 1pt,
      align(center + horizon, move(dx: 0.5mm, polygon(fill: white, (0mm, 0mm), (3.6mm, 2.1mm), (0mm, 4.2mm))))))
  ])
  #align(center, text(size: 8.5pt)[#link(fichier, text(fill: rgb("#0B57A4"), underline(titre)))\ #duree])
]

#grid(columns: (1fr, 62mm), column-gutter: 6mm, align: horizon + center,
  text(size: 21pt, weight: "bold")[Surjeteuse Juki MO-654DEN\ Prise en main],
  photo("Photos/00_Cours.jpg", [Le cours du 12 novembre 2026]),
)

// ============================================================================
// 1. Généralités
// ============================================================================
= #underline[– Généralités]

- Déployer entièrement la tige porte-fils télescopique.
- Chaque fil possède sa propre molette de tension.
- Deux griffes d’entraînement font avancer le tissu sous le pied.
- Bouton blanc à gauche sous la plaque (il faut ouvrir) → largeur de coupe.

#block(above: 1em, below: 1em, width: 100%, align(center, photo("Photos/01_Machine-ouverte.jpg", [Machine ouverte],
  largeur: 80mm, reperes: ((22%, 83%, [Largeur de coupe]), (77%, 87%, [Étiquette]), (72%, 25%, [Molettes])))))

// Trois boutons côté droit
#grid(columns: (1fr, 25mm), column-gutter: 6mm, align: horizon)[
#block(above: 1em, below: 0.8em)[
  *Trois boutons côté droit*

  #grid(
    columns: (8mm, 1fr),
    column-gutter: 3mm,
    row-gutter: 4mm,
    align: horizon,
    circle(radius: 1.7mm, stroke: 0.7pt), [Longueur de point],
    circle(radius: 1.7mm, stroke: 0.7pt), [Différentiel],
    circle(radius: 3mm, stroke: 0.7pt),
    [Volant → tourner toujours #underline[vers soi], dans le sens indiqué.],
  )
]
#block(inset: (left: 8mm), above: 0.6em, below: 1em)[
  ⚠ *Attention : pas de marche arrière sur une surjeteuse.*
]
][
  #photo("Photos/02_Boutons-cote-droit.jpg", [Côté droit],
    reperes: ((3%, 21%, [Longueur]), (3%, 50%, [Différentiel]), (3%, 88%, [Volant])))
]

Laisser environ 10 cm de chaînette avant et après la couture pour pouvoir rentrer les fils.

// ============================================================================
// 2. Enfilage
// ============================================================================
#pagebreak(weak: true)
= #underline[– Enfilage]

*4 fils* — c’est pour assembler.

Machine éteinte, suivre l’ordre de l’étiquette et les guides colorés.

#let repere(numero, couleur: black) = circle(
  radius: 4mm, stroke: couleur + 0.9pt,
  align(center + horizon, text(fill: couleur, weight: "bold", str(numero))),
)

#grid(
  columns: (1fr, 24mm),
  column-gutter: 7mm,
  align: horizon,
  [
    #grid(
      columns: (1fr, auto, auto),
      column-gutter: 2mm,
      row-gutter: 3mm,
      align: horizon,
      grid.cell(colspan: 3)[*1.* #text(fill: blue)[Bleu] — boucleur supérieur],
      grid.cell(colspan: 3)[*2.* #text(fill: red)[Rouge] — boucleur inférieur],
      [*3.* Aiguille droite],
      grid.cell(rowspan: 2)[#text(size: 30pt, "}")],
      grid.cell(rowspan: 2)[Talon plat\ vers l’arrière],
      [*4.* Aiguille gauche],
    )
  ],
  grid(
    columns: (auto, auto),
    column-gutter: 4mm,
    row-gutter: 4mm,
    repere(4, couleur: rgb("#A67C00")), repere(3, couleur: rgb("#178030")),
    repere(1, couleur: blue), repere(2, couleur: red),
  ),
)

#block(above: 1em, below: 0.8em)[
  ⚠ *Enfilage* → détendre les fils pour les placer correctement entre les disques. Le réglage à 1 est le repère utilisé pendant la séance. *Rétablir les tensions de couture avant l’essai.*
]

- Suivre l’ordre des gommettes.
- Utiliser la pince.

#block(above: 1em, below: 1em, breakable: false, width: 100%, align(center, grid(
  columns: (90mm, 44mm), column-gutter: 8mm, align: horizon + center,
  photo("Photos/03_Etiquette-enfilage.jpg", [L’étiquette d’enfilage, à l’intérieur du capot : une couleur par fil.]),
  photo("Photos/04_Boucleurs-enfiles.jpg", [Trajets des fils bleu et rouge, boucleurs enfilés.]),
)))

// Vidéos de la séance — cliquer sur une vignette
#block(above: 1.2em, below: 1.2em, breakable: false)[
  *Vidéos de l’enfilage, dans l’ordre* #text(size: 8.5pt, fill: luma(70))[— cliquer sur une image pour lancer la vidéo (dossier « Videos » à côté de ce document).]

  #grid(
    columns: (1fr,) * 6, column-gutter: 3mm, align: top,
    video("Videos/Video1_Boucleur-superieur_Fil-bleu.mp4", "Photos/Vignette-video1.jpg", [1\. Bleu], [Boucleur supérieur\ 1 min 12]),
    video("Videos/Video2_Boucleur-inferieur_Fil-rouge.mp4", "Photos/Vignette-video2.jpg", [2\. Rouge], [Boucleur inférieur\ 1 min 38]),
    video("Videos/Video3a_Aiguille-droite_Fil-vert_Guides.mp4", "Photos/Vignette-video3a.jpg", [3\. Vert (début)], [Aiguille droite\ 22 s]),
    video("Videos/Video3b_Aiguille-droite_Fil-vert_Chas.mp4", "Photos/Vignette-video3b.jpg", [3\. Vert (fin)], [Aiguille droite\ 54 s]),
    video("Videos/Video4_Aiguille-gauche_Fil-jaune.mp4", "Photos/Vignette-video4.jpg", [4\. Jaune], [Aiguille gauche\ 43 s]),
    video("Videos/Video5_Essai-de-couture.mp4", "Photos/Vignette-video5.jpg", [Essai], [Sur une chute\ 13 s]),
  )
]

Pour assembler deux pièces, en maille ou en tissu tissé → *4 fils* comme point de départ.

// Trois fils — surfilage
#v(1em)
*3 fils* — c’est pour surfiler.

Surjet étroit → retirer le fil jaune et l’aiguille gauche. Pour un surjet plus large, conserver l’aiguille gauche et retirer la droite.

Pour surfiler un bord → travailler généralement sur une seule épaisseur.

// ============================================================================
// 3. Régler la longueur de point
// ============================================================================
#pagebreak(weak: true)
= #underline[– Régler la longueur de point :]

*Repères de départ pour un surjet standard*

#grid(
  columns: (4mm, 20mm, 1fr),
  column-gutter: 0mm,
  row-gutter: 4mm,
  align: horizon,
  circle(radius: 1.7mm, stroke: 0.7pt), [], [*2 à 3* #h(2mm) Longueur de point (mm)],
  circle(radius: 1.7mm, stroke: 0.7pt), [], [*N* #h(2mm) Différentiel],
  circle(radius: 1.7mm, stroke: 0.7pt), [], [*2* #h(2mm) Largeur de coupe (repère de séance, à ajuster)],
)

// ============================================================================
// 4. Régler le différentiel
// ============================================================================
= #underline[– Régler le différentiel :]
// But du réglage du différentiel
Le différentiel ajuste l’avance relative des deux griffes pour obtenir un bord plat, sans étirement ni fronces.

// Réglage du différentiel
#block(above: 1em, breakable: false)[
  → Pour corriger un bord qui gondole, agir d’abord sur le différentiel.

  #block(above: 5mm)[
    #grid(
      columns: (auto, 27mm, 27mm),
      column-gutter: 5mm,
      align: horizon,
      [2 griffes d’entraînement :],
      line(length: 27mm, stroke: 1.2pt),
      line(length: 27mm, stroke: 1.2pt),
    )

     #pad(left: 3cm)[N (= 1) → même avance pour les deux griffes.]
  ]
  #pad(left: 3cm)[
  Si besoin, on règle →

  #grid(
    columns: (8mm, 36mm, 18mm, 36mm),
    column-gutter: 5mm,
    align: center + horizon,
    grid(
      columns: 1,
      row-gutter: 4mm,
      circle(radius: 1.7mm, stroke: 0.7pt),
      circle(radius: 1.7mm, stroke: 0.7pt),
      circle(radius: 1.7mm, stroke: 0.7pt),
    ),
    [
      #curve(
        stroke: 0.9pt,
        curve.move((0mm, 0mm)),
        ..range(1, 9).map(i => curve.line((
          if calc.odd(i) { 3mm } else { 0mm },
          i * 0.65mm,
        ))),
      )
      #v(2mm)
      ↓\ On resserre\ *1,5 à 2*
    ],
    [#text(size: 24pt)[↔]],
    [
      #curve(
        stroke: 0.9pt,
        // Deux arcs de cercle identiques superposés.
        curve.move((2mm, 2mm)),
        ..range(1, 49).map(i => curve.line((
          2mm + i * 0.5mm,
          (37 - calc.sqrt(1369 - calc.pow(i * 0.5 - 12, 2))) * 1mm,
        ))),
        // Côté droit rentrant.
        ..range(1, 33).map(i => curve.line((
          (29 - calc.sqrt(25 - calc.pow(i * 0.25 - 4, 2))) * 1mm,
          (2 + i * 0.25) * 1mm,
        ))),
        ..range(1, 49).map(i => curve.line((
          26mm - i * 0.5mm,
          (45 - calc.sqrt(1369 - calc.pow(12 - i * 0.5, 2))) * 1mm,
        ))),
        // Côté gauche rentrant.
        ..range(1, 33).map(i => curve.line((
          (calc.sqrt(25 - calc.pow(4 - i * 0.25, 2)) - 1) * 1mm,
          (10 - i * 0.25) * 1mm,
        ))),
        curve.close(),
      )
      #v(2mm)
      ↓\ On étire\ *0,7*
    ],
  )
  ]
]

#block(above: 1em, breakable: false, grid(columns: (1fr, 43mm), column-gutter: 8mm, align: horizon)[
#pad(left: 3cm)[
// Repère pour photo — effet du différentiel
#block(above: 1em, breakable: false)[
  *Repère pour la photo :*

  #grid(
    columns: (15mm, auto),
    column-gutter: 4mm,
    row-gutter: 5mm,
    align: left + horizon,
    line(length: 15mm, stroke: 0.9pt), [1,5],
    curve(
      stroke: 0.9pt,
      curve.move((0mm, 1mm)),
      ..range(1, 61).map(i => curve.line((
        i * 0.25mm,
        1mm + 0.6mm * calc.sin(i / 60 * 4 * calc.pi * 1rad),
      ))),
    ), [N],
    curve(
      stroke: 0.9pt,
      curve.move((0mm, 2mm)),
      ..range(1, 61).map(i => curve.line((
        i * 0.25mm,
        2mm + 1.5mm * calc.sin(i / 60 * 4 * calc.pi * 1rad),
      ))),
    ), [0,7],
  )
]
]
][
  #photo("Photos/05_Differentiel.jpg", [Même tissu, trois réglages],
    reperes: ((20%, 40%, [0,7]), (46%, 40%, [N]), (67%, 40%, [1,5])))
])

// ============================================================================
// 5. Maille / Chaîne et trame
// ============================================================================
= #block(width: 100%)[
  #place(left + top)[#underline[–]]
  #place(center + top)[#underline[/]]
  #grid(
    columns: (1fr, 1fr),
    column-gutter: 4cm,
    align: center,
    underline[Maille],
    move(dx: -5mm, underline[Chaîne et trame]),
  )
]

#grid(
  columns: (1fr, 1fr),
  column-gutter: 4cm,
  row-gutter: 4mm,
  align: center,
  [Stretch (extensible)], move(dx: -5mm)[Stretch en biais],
  [Boucles entrelacées], [Fils de chaîne et de trame croisés],
  // Maille — boucles entrelacées en rangées.
  box(width: 40mm, height: 28mm)[
    #for rangee in range(3) {
      for colonne in range(4) {
        place(top + left, dx: colonne * 9mm, dy: rangee * 7mm)[
          #curve(
            stroke: rgb("#245B83") + 0.8pt,
            curve.move((0mm, 9mm)),
            curve.line((3mm, 6mm)),
            ..range(0, 41).map(i => {
              let angle = i / 40 * 360deg
              curve.line((
                4.5mm - 2mm * calc.cos(angle),
                4mm + 4mm * calc.sin(angle),
              ))
            }),
            curve.line((6mm, 6mm)),
            curve.line((9mm, 9mm)),
          )
        ]
      }
    }
  ],
  // Chaîne et trame — fils perpendiculaires, croisements alternés.
  box(width: 32mm, height: 28mm)[
    #for colonne in range(7) {
      place(top + left, dx: colonne * 4mm, dy: 0mm)[
        #line(start: (0mm, 0mm), end: (0mm, 26mm), stroke: rgb("#245B83") + 1.3pt)
      ]
    }
    #for rangee in range(7) {
      place(top + left, dx: 0mm, dy: rangee * 4mm)[
        #line(length: 26mm, stroke: rgb("#A66A36") + 1.3pt)
      ]
      for colonne in range(7) {
        if calc.even(rangee + colonne) {
          place(top + left, dx: colonne * 4mm, dy: rangee * 4mm)[
            #line(start: (0mm, -1.2mm), end: (0mm, 1.2mm), stroke: white + 2.4pt)
            #place(top + left)[#line(start: (0mm, -1.2mm), end: (0mm, 1.2mm), stroke: rgb("#245B83") + 1.3pt)]
          ]
        }
      }
    }
  ],
)

#align(center)[La maille est extensible par sa structure. Le tissu tissé se déforme davantage en biais. L’élasthanne peut aussi le rendre extensible.]

// ============================================================================
// 6. Régler les tensions
// ============================================================================
#pagebreak(weak: true)
= #underline[– Régler les tensions]

Quand changer les tensions ?

#grid(
  columns: (37mm, 37mm, 7mm, 1fr),
  column-gutter: 4mm,
  row-gutter: 8mm,
  align: center + horizon,
  [
    Aiguille gauche
    #v(2mm)
    #repere(4, couleur: rgb("#A67C00"))
  ],
  [
    Aiguille droite
    #v(2mm)
    #repere(3, couleur: rgb("#178030"))
    ],
  [#text(size: 36pt, "}")],
  [→ Fils d’aiguilles\ (lignes de couture)],
  [
    #repere(1, couleur: blue)
    #v(2mm)
    Boucleur supérieur
  ],
  [
    #repere(2, couleur: red)
    #v(2mm)
    Boucleur inférieur
  ],
  [#text(size: 36pt, "}")],
  [→ Boucleurs\ supérieur sur l’endroit,\ inférieur sur l’envers],
)

#block(above: 1.2em, below: 1.2em, breakable: false, width: 100%, align(center, grid(
  columns: (92mm, 47mm), column-gutter: 8mm, align: horizon + center,
  photo("Photos/06_Molettes-de-tension.jpg", [Les quatre molettes, repérées par les gommettes de couleur.],
    reperes: ((3%, 37%, [4\. Aiguille gauche]), (42%, 39%, [3\. Aiguille droite]), (22%, 91%, [1\. Boucleur sup.]), (64%, 96%, [2\. Boucleur inf.]))),
  photo("Photos/07_Surjet-4-fils.jpg", [Surjet 4 fils : aiguilles en jaune et vert, boucleurs en bleu et rouge.]),
)))

// Quand et comment modifier les tensions
*Quand et comment ?*

Après un changement de tissu, de fil ou de point, essayer sur une chute avec le même nombre d’épaisseurs que l’ouvrage. Ajuster si les fils restent lâches ou si la couture est trop serrée. Les fils des boucleurs doivent se rejoindre au bord du tissu.

- Vérifier l’enfilage. Pour un surjet standard, essayer les quatre tensions à *4*, puis ajuster.
- Modifier une seule molette à la fois, par petits pas (environ un demi-numéro), puis refaire un essai. Un numéro plus élevé tend davantage le fil ; un numéro plus bas le détend.
- Si un fil d’aiguille forme des boucles sous le tissu, augmenter légèrement sa tension. Si la couture fronce parce que les fils sont trop tendus, diminuer leur tension.
- Fil bleu tiré sur l’envers → augmenter un peu sa tension ou diminuer celle du rouge. Fil rouge tiré sur l’endroit → faire l’inverse. Ne modifier qu’une molette à chaque essai.


// ============================================================================
// 7. Changer de fil, de point
// ============================================================================
= #underline[– Changer de fil, de point]

Pour changer de bobine, couper l’ancien fil près de la bobine et y nouer le nouveau. Noter les tensions, les détendre, puis tirer doucement les fils à la main. Rétablir ensuite les réglages.

Changer de point peut aussi demander de retirer une aiguille et de modifier les réglages.

⚠ *Ne pas faire passer le nœud dans le chas des aiguilles de couture.* Couper le nœud avant l’aiguille, puis enfiler le nouveau fil dans le chas. Le nœud peut passer dans les boucleurs s’il coulisse librement.

#block(above: 1em, below: 1em, breakable: false, width: 100%, align(center, grid(
  columns: (44mm, 47mm), column-gutter: 14mm, align: top + center,
  photo("Photos/08_Noeud.jpg", [Le nouveau fil (mauve) noué à l’ancien (orange)], reperes: ((36%, 21%, [Nœud]),)),
  photo("Photos/09_Fil-mousse.jpg", [Le fil mousse mauve, passé dans le guide bleu]),
)))

// Fils — fil mousse et repères de choix
*Fil « mousse »*

Fil vaporeux → plus couvrant et plus confortable.

*Trois repères pour choisir*

1. → Fil classique lisse, généralement en polyester → couture courante, moins volumineux qu’un fil mousse.
2. → Fil mousse texturé → volumineux, doux et couvrant → lingerie, maillots. Son élasticité varie selon le produit.
3. → Fil décoratif métallisé, éventuellement *Lurex* (nom de la séance à confirmer) → rendu brillant, couverture selon le fil et le point.


// ============================================================================
// 8. Roulotté
// ============================================================================
= #underline[– Roulotté]

Le *doigt mailleur* soutient les boucles du surjet. Le petit bouton blanc près des deux repères rouges commande sa position.

// Repère schématique dicté — position retirée du doigt mailleur.
#grid(
  columns: (15mm, 8mm, 1fr),
  column-gutter: 3mm,
  row-gutter: 4mm,
  align: horizon,
  line(length: 15mm, stroke: red + 1pt), [], [],
  line(length: 15mm, stroke: red + 1pt),
  curve(
    fill: white, stroke: 0.8pt,
    curve.move((0mm, 0mm)),
    ..range(1, 33).map(i => curve.line((
      3mm * calc.sin(i / 32 * 180deg),
      3mm - 3mm * calc.cos(i / 32 * 180deg),
    ))),
    curve.close(),
  ),
  [Schéma de séance, à comparer aux photos ci-dessous. Pour le roulotté, placer le bouton sur le repère rouge avant, vers soi.],
)

#block(above: 1em, below: 1em, breakable: false, width: 100%, align(center, grid(
  columns: (60mm, 60mm), column-gutter: 8mm, align: top + center,
  photo("Photos/10_Doigt-mailleur_arriere.jpg", [Bouton au repère arrière → surjet normal]),
  photo("Photos/11_Doigt-mailleur_avant.jpg", [Bouton au repère avant, vers soi → roulotté]),
)))

Surjet normal → doigt mailleur en position de travail. Roulotté → doigt mailleur escamoté. Déplacer le bouton avec les aiguilles en position haute.

*Roulotté à 3 fils* → conserver l’aiguille droite. Régler la longueur vers *1 à 1,5* et la coupe vers *1 à 2*. Le fil supérieur enveloppe le bord roulé.

Pour un essai, régler le *boucleur supérieur à 3* et le *boucleur inférieur à 7*, puis ajuster sur une chute. Les valeurs dépendent du fil et du tissu. La notice Juki indique notamment 3 à 5 pour le supérieur et 7 à 9 pour l’inférieur avec du fil filé n° 80.

#block(above: 1em, breakable: false, grid(columns: (1fr, 50mm), column-gutter: 8mm, align: horizon)[
Repère de l’essai → 3 + 7 = 10. Cette somme sert à mémoriser cet essai.

- Rendu fin et rond → doigt mailleur escamoté.
- Rendu plat → doigt mailleur en position de travail.

Diminuer la longueur rapproche les points et rend le bord plus couvrant. Sur la photo, le fil mauve est donc plus présent sur l’essai de droite, aux points plus serrés.
][
  #photo("Photos/12_Roulotte.jpg", [Deux essais de roulotté au fil mousse mauve])
])


// ============================================================================
// 9. Les aiguilles
// ============================================================================
= #underline[– Les aiguilles]

#grid(columns: (1fr, 15mm), column-gutter: 6mm, align: horizon)[
*HA×1* → référence d’un système d’aiguilles domestiques à talon plat, aussi désigné *130/705 H*. Le numéro 75 ou 90 indique la grosseur. Monter chaque aiguille à fond, talon plat vers l’arrière. Pour les fortes épaisseurs, la notice Juki mentionne aussi une aiguille *JL×2 à gauche*.
][
  #photo("Photos/13_Etiquette-aiguilles.jpg", [Étiquette])
]

*Sweat → 90/14.* Pour un sweat épais ou plusieurs épaisseurs de molleton, une aiguille de taille 90 est un bon point de départ. Elle est plus robuste qu’une 75. Choisir une pointe adaptée à la maille, de type jersey ou stretch selon le tissu, puis essayer sur une chute.

*Tissus plus fins → 75/11.* Une aiguille de 75 convient comme point de départ pour une maille fine ou légère. Le choix dépend de l’épaisseur, de l’élasticité du tissu et du fil utilisé.


// ============================================================================
// 10. Stabilisateur
// ============================================================================
= #underline[– Stabilisateur]

*Stabilisateur → pour que le fil reste dessus.* En broderie sur un tissu à relief (éponge, polaire, maille…), un film hydrosoluble posé *sur le tissu* empêche les points de s’enfoncer dans les boucles ou les fibres. Le motif reste visible et net. Après la broderie, retirer l’excédent puis dissoudre les restes avec de l’eau, selon les indications du produit et du tissu.

Un renfort placé sous le tissu sert aussi à maintenir l’ouvrage et à limiter les déformations pendant la broderie.


// ============================================================================
// 11. L’entretien
// ============================================================================
= #underline[– L’entretien]

Machine éteinte et débranchée → enlever régulièrement la poussière et les peluches au *pinceau*, puis avec un *soufflet manuel* en dirigeant les déchets vers l’extérieur.

Ensuite, utiliser la burette d’huile pour machine à coudre → lubrifier très légèrement les points de rotation et de glissement *repérés dans la notice*. La Juki demande peu d’huile. Essuyer l’excédent et faire un essai sur une chute.


// ============================================================================
// 12. Terminer le surjet
// ============================================================================
= #underline[– Terminer le surjet]

*Utiliser un remailleur* → glisser son crochet sous quelques centimètres de surjet, attraper la chaînette et la rentrer dans les points. Couper ensuite le fil qui dépasse.

#block(above: 1em, breakable: false, grid(
  columns: (1fr,) * 3, column-gutter: 5mm, align: top + center,
  photo("Photos/14_Remailleur.jpg", [1\. Le remailleur, crochet vers le haut]),
  photo("Photos/15_Chainette.jpg", [2\. Le glisser sous le surjet, près de la chaînette]),
  photo("Photos/16_Remailleur-chainette.jpg", [3\. Attraper la chaînette et la tirer dans les points]),
))

// Références techniques
#block(above: 1em)[
  #text(size: 8pt)[Références — #link("https://www.jukihome.com/media/catalog/product/m/o/mo-654_654de_instruction_manual_hq_1.pdf")[Notice Juki MO-654DEN] · #link("https://schmetz.com/en/household-needles/knowledge/needle-systems-for-overlock-machines/")[SCHMETZ] · #link("https://www.amann-mettler.com/en/products/seraflock/")[Mettler] · #link("https://www.madeira.com/embroidery-solutions/service/support/embroidery-best-practice/how-to-use-water-soluble-embroidery-toppings")[Madeira].]
]
