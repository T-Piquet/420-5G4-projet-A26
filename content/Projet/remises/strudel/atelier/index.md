+++
title = "Atelier"
weight = 3
+++

## Objectifs

À la fin de l'atelier, vous saurez :

- écrire et modifier un rythme en direct dans le REPL Strudel ;
- lire et composer avec la mini-notation ;
- utiliser des notes, des gammes, des échantillons et des effets ;
- construire un morceau à plusieurs couches avec une structure de huit cycles ;
- expliquer ce qui se passe entre l'appui sur `Ctrl` + `Entrée` et le son qui sort des haut-parleurs.

## Partie 1 — La batterie interactive (30 min)

Cette partie se fait directement dans cette page, sans Docker. Clique sur les éléments de la batterie pour construire une séquence : le code s'écrit sous l'image et se joue avec le bouton **Écouter**. Le REPL reste modifiable comme n'importe quel éditeur Strudel.

{{< labo-batterie >}}

1. Clique trois fois sur la grosse caisse (`bd`), puis une fois sur la caisse claire (`sd`) : le code devient `s("bd bd bd sd")`.
2. Ajoute le charley (`hh`). La séquence se resserre dans le cycle : plus il y a d'éléments, plus chacun est court.
3. Maintiens `Maj` et clique sur la caisse claire : c'est `rim` qui s'écrit. Même principe pour `hh` → `oh` et `rd` → `cr`.
4. Clique sur **Espace** pour insérer un silence (`~`). Le cycle garde la même durée, mais les frappes suivantes sont décalées : c'est ce qui crée de l'espace dans le rythme.
5. Change le champ **BPM** (120 par défaut) et réécoute. Pendant la lecture, le nouveau tempo s'applique sans arrêter la musique.
6. Écoute, puis retire des sons avec `↶ Retirer`. Une fois la lecture lancée, chaque clic met à jour le son en direct.
7. Quand la séquence te plaît, ajoute une banque de batterie à la fin du code : `.bank("RolandTR909")`.

> [!tip] Aide setcpm() et BPM
> `setcpm()` donne le tempo global en cycles par minute. Exemple : `setcpm(60)` exécute 1 cycle par seconde.
>
> Le champ **BPM** du pad écrit `setcpm(BPM/4)` : à 120 BPM en 4/4, un cycle de 4 temps dure 2 secondes, donc `setcpm(30)`.

> [!warning] Le pad régénère le code
> Chaque clic sur la batterie réécrit entièrement le motif. Les modifications faites à la main dans l'éditeur (comme `.bank(...)`) sont perdues au clic suivant : termine les clics avant de personnaliser le code.

> [!tip] Ce que tu viens d'écrire
> `s` choisit un son par son nom (`bd`, `sd`, `hh`, `cp`, `rim`, `oh`, `rd`, `cr`). `bank` choisit une machine à rythmes complète, `n` sélectionne un échantillon dans une série. Le nombre après `:` fait la même chose dans la chaîne, par exemple `hh:2`.

### À faire — Partie 1

Construis et vérifie ces quatre motifs dans le pad. Pour chaque ligne, le code affiché dans l'éditeur doit correspondre exactement.

1. **Rythme de base** : trois grosses caisses puis une caisse claire.
2. **Variantes** : ajoute un charley fermé, puis un charley ouvert (`Maj` + clic sur `hh`) et une caisse claire rimée (`Maj` + clic sur `sd`).
3. **Espace** : insère un silence entre deux frappes avec le bouton **Espace**, puis vérifie que le nombre d'éléments augmente sans changer la durée du cycle.
4. **Tempo** : règle le BPM sur 90, puis sur 140. Le code doit afficher `setcpm(22.5)` puis `setcpm(35)`.

{{% expand title="Solutionnaire — Partie 1" %}}

**1. Rythme de base**

```javascript
setcpm(30)
s("bd bd bd sd")
```

**2. Variantes**

`Maj` + clic sur `hh` écrit `oh` ; `Maj` + clic sur `sd` écrit `rim`.

```javascript
setcpm(30)
s("bd bd bd sd hh oh rim")
```

**3. Espace**

Un clic sur **Espace** ajoute un `~`. Le cycle dure toujours deux secondes, mais les frappes suivantes sont décalées d'un pas.

```javascript
setcpm(30)
s("bd bd ~ bd sd hh oh rim")
```

**4. Tempo**

Le pad écrit `setcpm(BPM / 4)` :

| BPM | Code |
| --- | --- |
| 90 | `setcpm(22.5)` |
| 120 | `setcpm(30)` |
| 140 | `setcpm(35)` |

Pour finir, ajoute la banque à la main, sans recliquer sur la batterie :

```javascript
setcpm(35)
s("bd bd ~ bd sd hh oh rim").bank("RolandTR909")
```

{{% /expand %}}

## Partie 2 — Studio par sections (40 min)

Un morceau n'est pas simplement juste la boucle car il y a aussi des sections qui s'enchaînent en même temps, et à chaque section on peut ajouter ou retirer des instruments. Ici, tu choisis pour chaque section (intro, couplet, refrain, fin) sa durée en **cycles** et les couches qui jouent en même temps (batterie, basse, accords, mélodie). Le code strudel est interprété directement à partir du tableau, comme la batterie de la Partie 1.

{{< labo-studio >}}

1. Clique sur **Écouter**. Le morceau dure 12 cycles (24 secondes), puis il recommence. Écoute les couches arriver une à une.
2. Regarde le code. Les `const` sont les couches, `stack(...)` en joue plusieurs en même temps et `arrange` enchaîne les sections `[cycles, motif]`.
3. Pendant que ça joue, coche la basse dans l'intro. Le son change sans arrêter la musique.
4. Fais durer le refrain 8 cycles, puis 2 cycles. Quand est-ce que tu entends les quatre accords ?
5. Décoche toutes les couches de la fin : la section devient `silence`.
6. Défi : fais un morceau où la mélodie arrive seulement à la fin, et où l'intro n'a que les accords.

> [!tip] Chaque section repart du début
> Les accords sont écrits `<[c3,eb3,g3] [ab2,c3,eb3] [eb3,g3,bb3] [bb2,d3,f3]>` : un accord par cycle (Do mineur, La♭, Mi♭, Si♭). À chaque section, la suite repart du premier accord. Une section de 4 cycles joue les quatre accords, une section de 2 cycles s'arrête après Do mineur et La♭.

> [!info] Pourquoi tout sonne bien ensemble
> Les quatre couches ont le même tempo, la même gamme (do mineur) et les mêmes accords. On peut donc les mélanger comme on veut sans fausse note.

> Si tu entends deux musiques en même temps, clique sur **Arrêter** dans la Partie 1 : chaque partie a son propre lecteur.

### À faire — Partie 2

1. **État de départ** : lance la lecture et vérifie dans le code que l'intro joue `stack(drums)`, le couplet `stack(drums, bass)`, le refrain `stack(drums, bass, chords, melody)` et la fin `stack(chords)`.
2. **Ajout en direct** : coche la basse dans l'intro. La première section doit devenir `[2, stack(drums, bass)]`.
3. **Durée des sections** : passe le refrain à 8 cycles, puis à 2 cycles. Combien de fois la suite complète des quatre accords est-elle jouée dans chaque cas ?
4. **Section vide** : décoche toutes les couches de la fin. La section doit devenir `[2, silence]`.
5. **Défi** : construis un morceau de 14 cycles où l'intro ne contient que les accords, où la mélodie n'arrive qu'à la fin, et où chaque section dure 4 cycles sauf la fin (2 cycles).

{{% expand title="Solutionnaire — Partie 2" %}}

**1. État de départ**

```javascript
$: arrange(
  [2, stack(drums)],
  [4, stack(drums, bass)],
  [4, stack(drums, bass, chords, melody)],
  [2, stack(chords)]
)
```

**2. Ajout en direct**

L'intro devient `[2, stack(drums, bass)]` ; le reste ne change pas. Le code est réévalué sans arrêter la lecture.

**3. Durée des sections**

Les accords sont une boucle de quatre accords, un par cycle. Chaque section repart du premier accord :

| Refrain | Accords entendus |
| --- | --- |
| 8 cycles | la suite complète deux fois (8 accords) |
| 2 cycles | seulement les deux premiers (Do mineur, La♭) |

Avec 2 cycles, les quatre accords ne sont donc jamais tous entendus dans le refrain.

**4. Section vide**

`[2, silence]` quand aucune couche n'est cochée.

**5. Défi**

| Section | Cycles | Couches cochées |
| --- | --- | --- |
| Intro | 4 | Accords |
| Couplet | 4 | Batterie, Basse |
| Refrain | 4 | Batterie, Basse, Accords |
| Fin | 2 | Accords, Mélodie |

Code obtenu :

```javascript
setcpm(30)

const drums  = s("bd*4, ~ sd ~ sd, hh*8").bank("RolandTR909")
const bass   = note("<c2 ab1 eb2 bb1>").struct("x*4").s("sawtooth").lpf(500)
const chords = note("<[c3,eb3,g3] [ab2,c3,eb3] [eb3,g3,bb3] [bb2,d3,f3]>").s("sawtooth").lpf(900).gain(.4)
const melody = n("0 2 4 5 7 4 2 0").scale("C4:minor:pentatonic").s("triangle")

$: arrange(
  [4, stack(chords)],
  [4, stack(drums, bass)],
  [4, stack(drums, bass, chords)],
  [2, stack(chords, melody)]
)
```

{{% /expand %}}

## Partie 3 — Le studio multipiste (50 min)

Ici, tu travailles comme dans un vrai logiciel de musique (un DAW). Chaque instrument a sa **piste**, et chaque piste a quatre **motifs** : A, B, C et D. Tu dessines un motif dans la grille, puis tu changes de motif en appuyant sur sa lettre. Le code Strudel est écrit en dessous, tu peux le lire quand tu veux.

> [!info] Vocabulaire
>
> - **Piste** : un instrument (batterie, basse, accords ou mélodie) avec son volume, son filtre et sa réverbe.
> - **Motif** : ce que la piste joue sur une mesure de 16 pas. La lettre allumée est celle qui joue.
> - **Mesure** : un cycle Strudel. À 120 BPM, ça dure 2 secondes et ça se répète en boucle.

{{< labo-daw >}}

1. Clique sur **Écouter**. Le morceau d'exemple joue en boucle. La case entourée dans la grille suit le rythme.
2. Appuie sur **B** pour les accords (bouton ou touche du clavier). Le motif change tout de suite, sans arrêter la musique. Fais pareil avec la basse et la mélodie, puis reviens sur **A**.
3. Clique sur le nom d'une piste pour voir sa grille. Clique ou glisse sur la grille pour ajouter ou retirer des notes pendant que ça joue.
4. Change l'instrument de la mélodie (Triangle, Scie, Carré…) et le volume de chaque piste.
5. Clique sur **M** (muet) pour la batterie, puis sur **S** (solo) pour les accords. Regarde ce qui change dans le code.
6. Le motif D de la batterie est vide. Dessine un break (par exemple juste la grosse caisse), puis passe de **B** à **D** pendant que ça joue.
7. Ouvre **Réglages du son** pour les accords. Mets la durée des notes à 16 pas et retire les trois derniers accords du motif A : Do mineur devient une nappe qui dure toute la mesure.
8. Lis le code. Chaque piste tient sur une ligne : retrouve `stack(...)`, `n(...).scale(...)` et les effets `.bank(...)`, `.lpf(...)`, `.gain(...)`.
9. Défi : clique sur **Tout effacer**, fais une boucle avec les quatre pistes, puis écris un deuxième motif (B) pour chaque piste. Passe de l'un à l'autre en direct.

> [!tip] Durée des notes
> `.clip(n)` multiplie la durée des notes. Avec 1 pas, la note est très courte. Avec 16 pas, elle dure toute la mesure. C'est ce qui change une basse sèche en nappe d'accords.

> [!tip] Gagner du temps
> Glisse sur plusieurs cases pour les poser d'un coup (si la première est déjà allumée, tu les retires). **Copier vers** copie le motif dans le suivant pour faire une variante. La barre d'espace lance et arrête la lecture.

> [!warning] Le studio réécrit le code
> Comme avant, chaque changement réécrit tout le code. Si tu modifies le code à la main, tu le perds au changement suivant. Quand tu cliques sur **Écouter**, le studio arrête les autres lecteurs de la page.

### À faire — Partie 3

1. **Changer de motif en direct** : lance la lecture, sélectionne la mélodie, appuie sur `B`, puis reviens sur `A`. Repère dans le code ce qui a changé.
2. **Break batterie** : sur la piste Batterie, ouvre le motif `D` et dessine uniquement la grosse caisse sur les temps (pas 1, 5, 9, 13). Passe de `B` à `D` pendant la lecture.
3. **Instrument et volume** : mets la mélodie sur `Carré` (`square`) et son volume à 0,4. Vérifie la ligne `melodie`.
4. **Muet et solo** : clique sur `M` pour la batterie, puis sur `S` pour les accords. Que deviennent les préfixes des lignes ?
5. **Nappe d'accords** : sur les accords, ouvre **Réglages du son**, règle la durée des notes sur 16 pas et garde un seul accord (Do mineur au pas 1). Vérifie `n(...)`, `.clip(16)` et la ligne obtenue.
6. **Défi** : clique sur **Tout effacer**, écris une boucle avec les quatre pistes, puis crée un motif `B` différent pour chaque piste et alterne `A`/`B` en direct.

{{% expand title="Solutionnaire — Partie 3" %}}

**1. Changer de motif**

Chaque piste a quatre motifs ; la lettre active change la ligne correspondante dans le code. Exemple pour la mélodie :

- motif `A` : `n("4 ~ 2 ~ 0 ~ 2 ~ 5 ~ 7 ~ 2 ~ ~ ~").scale("C4:minor")...`
- motif `B` : `n("4 ~ 6 ~ 4 ~ 2 ~ 6 ~ 3 ~ 1 ~ ~ ~").scale("C4:minor")...`

La lecture continue : seul le motif de la piste change au clic ou à la touche.

**2. Break batterie**

Dans le motif `D` de la batterie, allume `bd` aux pas 1, 5, 9 et 13 (un temps sur quatre) et rien d'autre. Le code contient alors une seule couche pour la batterie :

```javascript
batterie: stack(s("bd ~ ~ ~ bd ~ ~ ~ bd ~ ~ ~ bd ~ ~ ~")).bank("RolandTR909").gain(0.9)
```

Passe de `B` à `D` avec le bouton `D` ou la touche `D` : le motif de batterie est remplacé en direct.

**3. Instrument et volume**

La ligne de la mélodie devient :

```javascript
melodie: n("4 ~ 2 ~ 0 ~ 2 ~ 5 ~ 7 ~ 2 ~ ~ ~").scale("C4:minor").s("square").clip(2).lpf(5000).room(0.3).gain(0.4)
```

**4. Muet et solo**

- `M` sur la batterie préfixe sa ligne par `_` : `_batterie: ...`.
- `S` sur les accords préfixe aussi `batterie`, `basse` et `melodie` par `_` ; seule `accords: ...` reste active. Un préfixe `_` est la façon dont le code coupe une piste.

**5. Nappe d'accords**

Un seul accord (`0,2,4` au pas 1, silences ailleurs) avec une durée de note de 16 pas donne :

```javascript
accords: n("0,2,4 ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~").scale("C3:minor").s("sawtooth").clip(16).lpf(1200).room(0.3).gain(0.35)
```

Avec `.clip(16)`, la note dure les 16 pas de la mesure : l'accord devient une nappe.

**6. Défi**

Une solution possible est le morceau d'exemple fourni par le bouton **Morceau d'exemple** : chaque piste y a déjà un motif `A` et un motif `B`. Pour reproduire le motif `B` de la batterie :

- `bd` aux pas 1, 5, 9, 13 ;
- `sd` aux pas 5 et 13 ;
- `hh` aux pas 1 et 3 ;
- `oh` au pas 15.

Le code généré pour ce motif (réglages par défaut, piste audible) est :

```javascript
batterie: stack(s("bd ~ ~ ~ bd ~ ~ ~ bd ~ ~ ~ bd ~ ~ ~"), s("~ ~ ~ ~ sd ~ ~ ~ ~ ~ ~ ~ sd ~ ~ ~"), s("hh ~ hh ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~"), s("~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ oh ~")).bank("RolandTR909").gain(0.9)
```

Le défi est réussi quand la lecture continue pendant que tu passes de `A` à `B` sur chaque piste et que chaque changement s'entend immédiatement.

{{% /expand %}}
