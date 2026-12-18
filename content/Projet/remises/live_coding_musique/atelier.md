+++
title = "Atelier"
weight = 3
[params]
  author = 'Anne-Sophie Kauffmann'
+++

## Objectif

Les notes de cours présentent un exemple complet : la mélodie de « Frère Jacques » accompagnée d'un ciel étoilé animé. Cet atelier a pour but d'apprendre à le construire étape par étape.

Les exercices 1 à 7 utilisent d'autres exemples (la chanson « Au clair de la lune » et un coucher de soleil). Chaque exercice présente une notion, un court exemple et des tâches à réaliser. Des corrigés sont fournis pour chaque exercice, mais il est recommandé d'essayer d'abord seul. L'exercice 8 est le projet final permettant de recréer l'exemple des notes de cours.

| # | Notion | Utilité dans le projet final |
|---|---|---|
| 1 | Cycle, séquence, silence, tempo | Rythme de la percussion et vitesse |
| 2 | Mini-notation | Lecture et écriture de motifs |
| 3 | Notes, gamme, instrument, effet | Mélodie |
| 4 | Variables, `stack`, transformations | Combinaison de la mélodie et de la percussion |
| 5 | Hydra : sources et couleurs | Ciel |
| 6 | Hydra : superposer et déplacer | Étoiles et lune |
| 7 | Lier le son et l'image avec `H(...)` | Lune qui change avec la musique |
| 8 | Projet final | Exemple des notes de cours |

---

## Préparation

1. Ouvrir **[https://strudel.cc](https://strudel.cc)** dans un navigateur récent (Chrome, Edge ou Firefox)
2. Effacer le code d'exemple (`Ctrl + A`, puis `Del` ou `Delete`)
3. Retenir les deux raccourcis suivants :
   - `Ctrl + Entrée` : exécuter le code (ou le réévaluer)
   - `Ctrl + .` : arrêter le son

---

## Exercice 1 : Le cycle, la séquence et le silence

**Notion :** un cycle est une boucle de temps. Les éléments d'une séquence se partagent le cycle de façon égale. Le symbole `~` représente un silence.

**Exemple :**

```
s("hh hh hh hh")
```

La fonction `s(...)` joue des sons. Ici, `hh` est un  hi-hat, et quatre sons sont joués par cycle. Le tempo se règle avec `setcps(...)` (cycles par seconde), à écrire avant le motif :

```
setcps(0.5)
s("hh hh hh hh")
```

**À faire :**

1. Jouer trois `hh` suivis d'un silence
2. Jouer en alternance une grosse caisse (`bd`) et un claquement de mains (`cp`) sur quatre temps
3. Régler le tempo pour qu'un cycle dure 2 secondes, puis 8 secondes

{{% expand title="**Corrigé de l'exercice 1**" %}}
```
s("hh hh hh ~")
```

```
s("bd cp bd cp")
```
{{% /expand %}}

---

## Exercice 2 : La mini-notation

**Notion :** la mini-notation est l'écriture entre guillemets qui décrit un motif.

| Symbole | Rôle | Exemple |
|---|---|---|
| `[ ]` | Sous-séquence : des sons se partagent un seul temps | `s("bd [cp cp] bd cp")` |
| `*` | Accélère : l'élément se répète dans son temps | `s("bd cp*3")` |
| `!` | Répète l'élément, chaque copie gardant sa durée | `s("bd!2 cp")` |
| `< >` | Alternance : un seul élément par cycle | `s("<bd cp>")` |
| `,` | Parallèle : deux séquences en même temps | `s("bd cp, hh*4")` |

**À faire :** écrire un motif qui contient :

1. un `bd` à chaque temps (4 par cycle)
2. un `cp` seulement sur les temps 2 et 4
3. un `hh` joué 8 fois par cycle

Ensuite, créer un motif où le premier cycle joue `bd` et le deuxième cycle joue `cp` en alternance.

{{% expand title="**Corrigé de l'exercice 2**" %}}
```
s("bd*4, ~ cp ~ cp, hh*8")
```

```
s("<bd cp>")
```
{{% /expand %}}

---

## Exercice 3 : Notes, gamme, instrument et effet

**Notion :** la fonction `n(...)` permet d'écrire des numéros de notes (des degrés). La fonction `.scale(...)` les transforme en vraies notes. La fonction `.s(...)` choisit l'instrument. Un effet comme `.room(...)` ajoute de la réverbération.

Dans la gamme de do majeur (`"C:major"`) :

| do | ré | mi | fa | sol | la | si |
|---|---|---|---|---|---|---|
| 0 | 1 | 2 | 3 | 4 | 5 | 6 |

**Exemple :**

```
n("0 2 4 2").scale("A:minor").s("triangle")
```

**À faire :** jouer le début de « Au clair de la lune », au piano, en do majeur, avec un peu de réverbération :

> do do do ré mi ré | do mi ré ré do (et un silence pour finir)

1. Traduire les notes en numéros
2. Utiliser `.s("piano")` comme instrument et `"C:major"` comme gamme
3. Ajouter `.room(.5)`
4. Régler le tempo pour que la mélodie ne soit pas trop rapide (essayer `setcps(0.3)`)
5. Changer la gamme (`"C:minor"`, `"D:major"`) sans arrêter le son

{{% expand title="**Corrigé de l'exercice 3**" %}}
```
setcps(0.3)
n("0 0 0 1 2 1 0 2 1 1 0 ~").scale("C:major").s("piano").room(.5)
```
{{% /expand %}}

---

## Exercice 4 : Variables, `stack` et transformations

**Notions :**

- une variable donne un nom à un motif pour le réutiliser (`let nom = "..."`)
- `stack(a, b)` joue plusieurs motifs en même temps
- `.fast(n)`, `.slow(n)` et `.rev()` transforment un motif

**Exemple :**

```
let riff = "0 2 4 7"

stack(
  n(riff).scale("E:minor").s("sawtooth").fast(2),
  s("bd ~ ~ bd")
)
```

**À faire :** reprendre la mélodie de l'exercice 3.

1. La mettre dans une variable nommée `chanson`
2. La combiner avec un `hh` joué 8 fois par cycle, à l'aide de `stack`
3. Régler le tempo pour qu'un cycle dure exactement 6 secondes
4. Pendant la lecture, essayer `.rev()` sur la mélodie, puis `.fast(2)`. Les retirer ensuite

{{% expand title="**Corrigé de l'exercice 4**" %}}
```
let chanson = "0 0 0 1 2 1 0 2 1 1 0 ~"

setcps(1/6)

stack(
  n(chanson).scale("C:major").s("piano").room(.5),
  s("hh*8")
)
```
{{% /expand %}}

---

## Exercice 5 : Hydra, sources et couleurs

**Notion :** Hydra génère des images à partir de sources (couleur unie, ondes, bruit), auxquelles on ajoute des transformations. Le résultat s'affiche avec `.out(o0)`. Dans Strudel, il faut d'abord démarrer Hydra avec `await initHydra()`.

Les trois valeurs de `solid(r, g, b)` et de `.color(r, g, b)` correspondent au rouge, au vert et au bleu, entre 0 et 1.

**Exemple :**

```
await initHydra()

osc(10, 0.1, 1)
  .out(o0)
```

La fonction `osc(fréquence, synchronisation, décalage)` crée des bandes colorées en mouvement. Changer la fréquence (le premier nombre) et observer le résultat.

**À faire :**

1. Afficher un fond bordeaux foncé avec `solid(...)`
2. Le remplacer par des bandes en mouvement (`osc`) de couleur orange, avec `.color(...)`
3. Utiliser `noise(...)` comme source, puis ajouter `.thresh(0.7, 0.05)`. Le bruit devient des points blancs sur fond noir. Plus le seuil (le premier nombre) augmente, moins il y a de points

{{% expand title="**Corrigé de l'exercice 5**" %}}
```
await initHydra()

solid(0.3, 0.05, 0.1)
  .out(o0)
```

```
await initHydra()

osc(15, 0.05, 0.8)
  .color(1, 0.5, 0.1)
  .out(o0)
```

```
await initHydra()

noise(30, 0.05)
  .thresh(0.7, 0.05)
  .out(o0)
```
{{% /expand %}}

---

## Exercice 6 : Hydra, superposer et déplacer

**Notions :**

- `.add(source, intensité)` superpose une autre image à la première
- `shape(côtés, rayon, flou)` dessine une forme géométrique (avec beaucoup de côtés, elle ressemble à un cercle)
- `.scrollX(...)` et `.scrollY(...)` déplacent l'image : `scrollX(position, vitesse)`

**Exemple :** un carré bleu sur un fond vert.

```
await initHydra()

solid(0, 0.3, 0.1)
  .add(
    shape(4, 0.2, 0.01)
      .color(0, 0.4, 1),
    1
  )
  .out(o0)
```

**À faire :** créer un coucher de soleil en trois couches.

1. Fond : un violet foncé avec `solid(...)`
2. Soleil : une forme à 60 côtés, orange, de rayon environ `0.2`, déplacée vers le bas avec `.scrollY(...)` (valeur négative)
3. Nuages : du bruit (`noise`) passé dans un `.thresh` pour garder les zones claires, qui défile lentement avec `.scrollX(0, ...)`. Les superposer avec une intensité de `0.5` pour qu'ils restent discrets

{{% expand title="**Corrigé de l'exercice 6**" %}}
```
await initHydra()

solid(0.15, 0.02, 0.2)            // ciel violet
  .add(                           // soleil
    shape(60, 0.2, 0.01)
      .color(1, 0.5, 0.1)
      .scrollY(-0.15),
    1
  )
  .add(                           // nuages
    noise(4, 0.05)
      .thresh(0.7, 0.1)
      .scrollX(0, 0.02),
    0.5
  )
  .out(o0)
```
{{% /expand %}}

---

## Exercice 7 : Lier le son et l'image avec `H(...)`

**Notion :** dans Strudel, `H(...)` transforme un motif en valeur utilisable par Hydra. Un même cycle peut donc faire évoluer l'image au rythme de la musique.

**Exemple :** un carré dont la taille change pendant le cycle.

```
await initHydra()

let tailles = "0.1 0.2 0.3"

shape(4, H(tailles))
  .out(o0)
```

**À faire :** réunir le coucher de soleil de l'exercice 6 et la mélodie de l'exercice 4.

1. Mettre dans une variable `tailles` une suite de quatre rayons croissants (par exemple de `0.1` à `0.25`)
2. Utiliser `H(tailles)` à la place du rayon du soleil
3. Ajouter la mélodie avec `stack(...)` à la fin du code, avec le tempo de votre choix
4. Pendant l'exécution, modifier les valeurs de `tailles`

{{% expand title="**Corrigé de l'exercice 7**" %}}
```
await initHydra()

let chanson = "0 0 0 1 2 1 0 2 1 1 0 ~"
let tailles = "0.1 0.15 0.2 0.25"

setcps(1/6)

solid(0.15, 0.02, 0.2)
  .add(
    shape(60, H(tailles), 0.01)
      .color(1, 0.5, 0.1)
      .scrollY(-0.15),
    1
  )
  .add(
    noise(4, 0.05)
      .thresh(0.7, 0.1)
      .scrollX(0, 0.02),
    0.5
  )
  .out(o0)

stack(
  n(chanson).scale("C:major").s("piano").room(.5),
  s("hh*8")
)
```
{{% /expand %}}

---

## Projet final : construire l'exemple des notes de cours

Tous les outils nécessaires ont maintenant été vus. Sans copier le code des notes de cours, créez l'exemple suivant : « Frère Jacques » avec un ciel étoilé.

### Cahier des charges

**Audio**

- La mélodie, en do majeur, jouée au piano avec de la réverbération :

  > do ré mi do | do ré mi do | mi fa sol (silence) | mi fa sol (silence)

- Une percussion en parallèle : une grosse caisse (`bd`) sur le temps 1 et une caisse claire (`sd`) sur le temps 3, sur 4 temps.
- Un cycle d'une durée de 4 secondes.

**Visuel**

- Un ciel bleu nuit.
- Des étoiles qui défilent lentement de gauche à droite (du bruit dont on ne garde que les points les plus brillants).
- Une lune jaune pâle, en haut de l'écran, qui est une forme géométrique dont le nombre de côtés change au rythme du cycle : 3, 4, 5, puis 6.

{{% expand title="**Corrigé du projet final (exemple des notes de cours)**" %}}

Votre code peut être différent (autres couleurs, autres valeurs). L'important est que les points du cahier des charges soient respectés.

```
// Visuel
// Initialisation du moteur visuel d’Hydra de manière asynchrone
await initHydra()

// Instanciation des variables (mélodie en notation et séquence du # de côtés de la forme)
let melody = "0 1 2 0 0 1 2 0 2 3 4 ~ 2 3 4 ~"
let sides = "3 4 5 6"

// Attribution d’une valeur pour représenter le tempo (cycles/s)
setcps(0.25)

// Visuel : ciel foncé, étoiles en mouvement et « lune » lumineuse (représenter par une forme géométrique)
solid(0.02, 0.03, 0.15)         // ciel foncé
  .add(                         // superposition des étoiles
    noise(60, 0.02)             // bruit : base des étoiles
      .thresh(0.9, 0.02)        // val limite afin de conserver les étoiles + brillantes
      .scrollX(0, 0.01),        // déplacement de la forme sur l’axe X
    1                           // intensité de l’apparence des étoiles
  )
  .add(                         // superposition de la lune
    shape(H(sides), 0.15, 0.3)  // forme géométrique qui change
      .color(1, 0.95, 0.7)      // couleur de la forme géométrique
      .scrollY(0.25),           // décalage de la forme vers le haut
    0.9                         // intensité de l’apparence de la lune
  )
  .out(o0)                      // rendu final en sortie vidéo


// Audio
// Exécution du code (piano+percussion) pour jouer une mélodie similaire à « Frère Jacques »
stack(
  n(melody).scale("C:major").piano().room(.5),
  s("bd ~ sd ~")
)
```

{{% /expand %}}