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

Durée estimée : **2 h 45** pour une personne qui découvre l'outil, corrigé non regardé.

## Prérequis

- Un navigateur récent (Chrome, Firefox, Edge ou Safari).
- Docker installé et démarré, pour l'option locale.
- Un casque ou des haut-parleurs. Le son peut être fort : commencez par baisser le volume.
- Aucune connaissance musicale n'est nécessaire. La notation des hauteurs (`c`, `eb`, `g4`) et les gammes sont expliquées au fur et à mesure.

> [!info] Un pattern, c'est quoi ?
> Un pattern est une fonction du temps : on lui demande « quels événements se produisent entre les secondes 12 et 12,5 ? » et il répond. Strudel découpe le temps en **cycles** (2 secondes par défaut, soit 30 cycles par minute). Toutes les transformations (`fast`, `rev`, `mask`…) sont des fonctions appliquées à ce motif, pas des modifications du fichier audio.

## Partie 0 — Mise en route

### Option A — REPL officiel, sans installation

Ouvrez [strudel.cc](https://strudel.cc/) dans le navigateur. C'est la version de référence, avec la barre d'outils complète, l'onglet de référence des fonctions et l'onglet des sons.

### Option B — Copie locale dans Docker

Le conteneur sert une page qui charge le paquet officiel `@strudel/repl` épinglé à la version 1.4.0. L'éditeur et le moteur audio sont donc locaux ; seuls les échantillons par défaut sont téléchargés depuis GitHub au moment où ils sont joués.

Créez un répertoire de travail, puis deux fichiers.

**`Dockerfile`**

```dockerfile
FROM nginx:alpine

# Bundle autonome du REPL Strudel, épinglé sur une version précise.
RUN wget -q -O /usr/share/nginx/html/strudel-repl.js \
      https://unpkg.com/@strudel/repl@1.4.0/dist/index.js

COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
```

**`index.html`**

```html
<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Atelier Strudel</title>
  <style>
    :root { color-scheme: dark; }
    html, body { margin: 0; height: 100%; background: #101014; color: #e8e8ef;
                 font-family: system-ui, sans-serif; }
    header { display: flex; align-items: center; gap: 12px; height: 56px;
             padding: 0 16px; border-bottom: 1px solid #2a2a33; box-sizing: border-box; }
    header h1 { font-size: 16px; margin: 0 auto 0 0; font-weight: 600; }
    header kbd { font: 12px monospace; background: #22222b; border: 1px solid #3a3a45;
                 border-radius: 4px; padding: 1px 5px; }
    button { font: inherit; font-size: 14px; padding: 6px 14px; border-radius: 6px;
             border: 1px solid #3a3a45; background: #22222b; color: #e8e8ef; cursor: pointer; }
    button:hover { background: #2c2c37; }
    #app { height: calc(100vh - 56px); overflow: hidden; }
    #app > div { height: 100%; }
    #app .cm-editor { height: 100%; }
  </style>
</head>
<body>
  <header>
    <h1>Atelier Strudel</h1>
    <span><kbd>Ctrl</kbd> + <kbd>Entrée</kbd> jouer / mettre à jour</span>
    <span><kbd>Ctrl</kbd> + <kbd>.</kbd> arrêter</span>
    <button id="play">▶ Jouer</button>
    <button id="stop">■ Arrêter</button>
  </header>

  <div id="app">
    <strudel-editor>
      <!--
setcpm(30)
s("bd*4, ~ sd, hh*8")
-->
    </strudel-editor>
  </div>

  <script src="strudel-repl.js"></script>
  <script>
    const repl = document.querySelector('strudel-editor');
    document.querySelector('#play').onclick = () => repl.editor.evaluate();
    document.querySelector('#stop').onclick = () => repl.editor.stop();
  </script>
</body>
</html>
```

Construisez puis lancez :

```bash
$ docker build -t strudel .
$ docker run --rm -p 8080:80 strudel
```

Ouvrez ensuite <http://127.0.0.1:8080/>. Vous devez voir l'éditeur avec le rythme de départ.

![Le REPL Strudel servi par le conteneur Docker, rythme de départ en cours de lecture](repl.png?width=100%25)

> [!warning] Différence avec le site officiel
> Cette page minimale n'affiche pas la barre d'outils du site `strudel.cc` (référence des fonctions, gestion des sons, export). C'est pour cela que la page ajoute deux boutons et rappelle les raccourcis. Le langage, lui, est identique.

### Les deux gestes à connaître

| Action | Raccourci | Effet |
| --- | --- | --- |
| Jouer / mettre à jour | `Ctrl` + `Entrée` | évalue tout le code et remplace ce qui joue, sans coupure |
| Arrêter | `Ctrl` + `.` | coupe le son |

Le REPL ne rejoue pas le morceau depuis le début : il remplace le motif en cours d'exécution. C'est le principe du live coding.

## Partie 1 — Un premier rythme (10 min)

1. Effacez le code de départ et écrivez `s("bd sd hh sd")`, puis `Ctrl` + `Entrée`.
2. Remplacez `sd` par `cp` et réévaluez. Écoutez la différence.
3. Ajoutez une banque de batterie : `s("bd sd hh sd").bank("RolandTR909")`.
4. Essayez `s("hh*8").bank("RolandTR808").n("0 1 2 3")`.

> [!tip] Indice
> `s` choisit un son par son nom (`bd`, `sd`, `hh`, `cp`, `rim`, `oh`, `rd`, `cr`). `bank` choisit une machine à rythmes complète, `n` sélectionne un échantillon dans une série. Le nombre après `:` fait la même chose dans la chaîne, par exemple `hh:2`.

## Partie 2 — La mini-notation (25 min)

Écrivez **un seul cycle** de quatre temps contenant :

- une grosse caisse sur chaque temps ;
- une caisse claire sur les temps 2 et 4 ;
- un charley fermé en croches ;
- une charley ouverte sur le dernier contretemps ;
- un fill de trois toms sur le dernier temps.

Contraintes : utiliser `,` pour jouer les couches en parallèle, `*` pour multiplier, `[ ]` pour les sous-séquences, `~` pour les silences et `[ht mt lt]` pour le fill.

> [!tip] Indice
> `s("bd*4")` donne quatre grosses caisses. `s("~ sd ~ sd")` décale la caisse claire. Pour le fill, le dernier temps du cycle peut contenir `[ht mt lt]` à la place d'un coup.

Tableau de référence de la notation :

| Symbole | Sens | Exemple |
| --- | --- | --- |
| espace | séquence dans le cycle | `s("bd sd hh")` |
| `~` ou `-` | silence | `s("bd ~ sd")` |
| `[ ]` | sous-séquence | `s("bd [hh hh] sd")` |
| `*` | répéter, accélérer | `s("bd*4")` |
| `/` | ralentir | `s("[bd sd]/2")` |
| `< >` | un élément par cycle | `s("<bd sd>")` |
| `@` | allonger | `s("bd@3 sd")` |
| `!` | répéter sans accélérer | `s("bd!3 sd")` |
| `,` | jouer en parallèle | `s("bd*4, hh*8")` |

## Partie 3 — Notes, gammes et timbres (25 min)

1. Jouez une note : `note("c2 eb2 g2 bb2").s("sawtooth")`, puis ajoutez `.lpf(600)`.
2. Rejouez la même chose avec des degrés de gamme : `n("0 2 4 6").scale("C:minor").s("piano")`.
3. Écrivez une basse de deux cycles avec `note("<c2 c2 eb2 bb1>").s("gm_acoustic_bass")` et `slow(2)`.
4. Changez la gamme pour entendre l'effet : `scale("C:major")`, puis `scale("A2:minor:pentatonic")`.

> [!info] `note` ou `n` + `scale` ?
> `note` donne une hauteur absolue (`c2`, `eb3`, `48`). `n` donne un **degré** dans une gamme, et `scale` traduit ce degré en hauteur. La deuxième forme est plus facile à transposer et à faire varier.

## Partie 4 — Effets et transformations (25 min)

1. Ajoutez de l'espace : `s("bd sd hh sd").room(.4)`.
2. Ajoutez un écho : `.delay(.3)` et baissez le volume : `.gain(.8)`.
3. Répartissez le charley de gauche à droite : `s("hh*16").pan("0 1")`.
4. Comparez `s("bd*4").fast(2)` et `s("bd*4").ply(2)`. Les deux accélèrent, mais pas de la même façon.
5. Écoutez un effet stéréo : `note("c3 e3 g3").s("sawtooth").jux(rev)`.
6. Automatisez un filtre : `note("c2 c2 eb2 g2").s("sawtooth").lpf(sine.range(300, 3000).slow(4))`.

> [!tip] Indice
> `fast` accélère tout le motif, donc le cycle se remplit et se répète. `ply` répète chaque événement sans déplacer les autres. `jux(f)` applique `f` à la copie de droite seulement.

## Partie 5 — Rythmes algorithmiques (30 min)

1. `s("bd*4").euclid(3, 8)` : trois frappes réparties sur huit pas.
2. `s("hh*8").degradeBy(.5)` : retire aléatoirement la moitié des frappes.
3. `s("sd*4").sometimesBy(.3, x => x.fast(2))` : une chance sur trois environ de doubler un coup.
4. `s("cp*8").mask("1 0 1 1")` : active ou coupe les frappes de façon déterministe.
5. Écoutez plusieurs fois les exercices 1 à 4 : ce qui est aléatoire change à chaque cycle, ce qui est déterministe ne change pas.

> [!info] Pourquoi `euclid` ?
> La répartition euclidienne place *k* frappes le plus régulièrement possible sur *n* pas. C'est la base de nombreux rythmes africains, de la techno et de la house. `euclid(3, 8)` donne le motif `x..x..x.`.

## Partie 6 — Structure d'un morceau (25 min)

1. Séparez les couches avec les étiquettes :

```javascript
$: s("bd*4").bank("RolandTR909")
$: s("~ sd ~ sd").bank("RolandTR909")
$: s("hh*8").bank("RolandTR909").gain(.5)
```

2. Coupez une couche sans effacer son code en préfixant l'étiquette d'un souligné : `_$: ...`.
3. Faites entrer la basse après deux cycles avec `mask("<0 0 1 1>")`.
4. Définissez des motifs dans des constantes et arrangez-les :

```javascript
const a = s("bd*4").bank("RolandTR909")
const b = s("bd*4, hh*8").bank("RolandTR909")
$: arrange([4, a], [4, b])
```

> [!tip] Indice
> `mask` prend un motif de 0 et de 1 : 0 coupe, 1 laisse passer. Avec `<0 0 1 1>`, chaque valeur dure un cycle, donc la couche est muette deux cycles puis joue deux cycles.

## Défi final — Huit cycles (20 min)

Composez un mini-set de huit cycles (environ 16 secondes à 30 cycles par minute) avec :

- au moins trois couches (`$:`) ;
- un rythme euclidien ;
- une entrée progressive avec `mask` ou `arrange` ;
- au moins un effet (`room`, `delay`, `lpf` ou `pan`) ;
- une fin : coupez les couches ou utilisez `Ctrl` + `.`.

Le corrigé propose une version ; la vôtre n'a pas besoin d'être identique.

## Corrigé

### Exercice 1

```javascript
s("bd sd hh sd")
s("bd cp hh cp").bank("RolandTR909")
s("hh*8").bank("RolandTR808").n("0 1 2 3")
```

`n` sélectionne l'échantillon numéroté dans la série ; les nombres trop grands reviennent au début.

### Exercice 2

```javascript
s("bd*4, ~ sd ~ sd, hh*8, ~ ~ ~ [ht mt lt]")
```

Une variante avec un charley ouvert sur le dernier contretemps :

```javascript
s("bd*4, ~ sd ~ sd, [hh hh hh oh], ~ ~ ~ [ht mt lt]")
```

### Exercice 3

```javascript
note("c2 eb2 g2 bb2").s("sawtooth").lpf(600)
n("0 2 4 6").scale("C:minor").s("piano")
note("<c2 c2 eb2 bb1>").s("gm_acoustic_bass").slow(2)
n("0 2 4 6").scale("A2:minor:pentatonic").s("piano")
```

### Exercice 4

```javascript
s("bd sd hh sd").gain(.8).room(.4).delay(.3)
s("hh*16").pan("0 1")
s("bd*4").fast(2)
s("bd*4").ply(2)
note("c3 e3 g3").s("sawtooth").jux(rev)
note("c2 c2 eb2 g2").s("sawtooth").lpf(sine.range(300, 3000).slow(4))
```

### Exercice 5

```javascript
s("bd*4").euclid(3, 8)
s("hh*8").degradeBy(.5)
s("sd*4").sometimesBy(.3, x => x.fast(2))
s("cp*8").mask("1 0 1 1")
```

`degradeBy` et `sometimesBy` sont aléatoires : le résultat change à chaque cycle. `mask` et `euclid` sont déterministes.

### Exercice 6

```javascript
const a = s("bd*4").bank("RolandTR909")
const b = s("bd*4, hh*8").bank("RolandTR909")

$: a
$: s("~ sd ~ sd").bank("RolandTR909")
$: s("hh*8").bank("RolandTR909").gain(.5)
_$: s("cp*4").bank("RolandTR909")

$: b.mask("<0 0 1 1>")
```

`_$:` garde le code mais coupe la couche. `mask` fait entrer `b` après deux cycles.

### Défi final

```javascript
setcpm(30)

const drums = s("bd*4, ~ sd, hh*16").bank("RolandTR909")
const bass  = note("<c2 c2 eb2 bb1>").s("gm_acoustic_bass").lpf(600)
const lead  = n("<0 2 4 6>").scale("C:minor").s("sawtooth").room(.6).delay(.3)

$: drums
$: bass.mask("<0 0 1 1 1 1 1 1>")
$: lead.mask("<0 0 0 1 1 1 1 1>").fast(2)
$: s("hh*16").bank("RolandTR909").gain(.4).euclid(7, 16)
```

Les motifs `mask` durent huit cycles : la basse entre au cycle 3, le lead au cycle 4. La couche euclidienne est présente du début à la fin ; le contraste vient des entrées successives.

## Dépannage

| Symptôme | Cause probable | Solution |
| --- | --- | --- |
| Aucun son | le navigateur exige une interaction avant de démarrer l'audio | cliquez une fois dans la page, puis `Ctrl` + `Entrée` |
| Le premier coup est muet | les échantillons sont chargés paresseusement | relancez la lecture ; le deuxième passage est complet |
| Le port 8080 est occupé | un autre service écoute déjà | `docker run --rm -p 8081:80 strudel` puis ouvrez le port 8081 |
| `docker build` échoue au téléchargement | accès réseau ou proxy | vérifiez la connexion, relancez la construction |
| Erreur de syntaxe | parenthèse, guillemet ou point-virgule manquant | ouvrez la console du navigateur (`F12`) : l'erreur y est affichée avec la ligne |
| La page est blanche | le bundle n'a pas été téléchargé | vérifiez que `strudel-repl.js` fait environ 2,1 Mo dans l'image |
| Le son grésille | trop de couches ou `hh*32` | réduisez le nombre d'événements par cycle |

> [!warning] Les échantillons viennent du réseau
> Le REPL local charge la carte des échantillons par défaut depuis GitHub (`felixroos/dough-samples`, `tidalcycles/uzu-drumkit`). Sans connexion, l'éditeur fonctionne mais les sons peuvent manquer. Le site officiel propose aussi un mode hors-ligne (PWA) ; ce n'est pas couvert par cet atelier.

## Pour aller plus loin

- Charger ses propres échantillons : `samples('github:utilisateur/depot')` ou l'onglet « import sounds folder » du site officiel.
- Sortir le son vers un autre logiciel : MIDI, OSC et SuperDirt sont documentés dans la page *Input/Output*.
- Ajouter des visuels : le paquet `@strudel/hydra` est inclus dans le bundle.
- Lire le manuel technique pour comprendre l'ordonnanceur et la transpilation.
- Écouter des improvisations : la page *Showcase* du site officiel et les tutoriels de la chaîne Switch Angel.

## Sources

- Atelier officiel : <https://strudel.cc/workshop/getting-started/> et <https://strudel.cc/workshop/recap/>
- Manuel technique, page REPL : <https://strudel.cc/technical-manual/repl/>
- Échantillons : <https://strudel.cc/learn/samples/>
- FAQ : <https://strudel.cc/learn/faq/>
- Intégration dans un projet : <https://strudel.cc/technical-manual/project-start/>
- Paquet utilisé par le Dockerfile : <https://www.npmjs.com/package/@strudel/repl>
- Dépôt et versions : <https://codeberg.org/uzu/strudel>
