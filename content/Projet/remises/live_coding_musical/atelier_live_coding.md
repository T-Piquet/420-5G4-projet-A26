---
title: "Atelier pratique"
---

<style>
details summary {
  color: red;
  cursor: pointer;
  font-weight: bold;
  list-style: none;
}

details summary::-webkit-details-marker {
  display: none;
}

details summary::before {
  content: "▶ ";
  display: inline-block;
  transition: transform 0.2s;
}

details[open] summary::before {
  content: "▼ ";
}
</style>

#hydra-canvas {
  width: 360px !important;
  height: 220px !important;
  top: auto !important;
  left: auto !important;
  right: 16px;
  bottom: 16px;
  z-index: 1000;
}

<script src="https://unpkg.com/@strudel/repl@1.3.0"></script>
<script>
document.addEventListener('DOMContentLoaded', () => {
  document.querySelectorAll('strudel-editor').forEach((el) => {
    const bouton = (texte, action) => {
      const b = document.createElement('button');
      b.type = 'button';
      b.textContent = texte;
      b.onclick = action;
      b.style.marginRight = '10px';
      return b;
    };
    el.before(
      bouton('▶ Jouer', () => el.editor.evaluate()),
      ' | ',
      bouton('■ Arrêter', () => {
  el.editor.stop();                                  // le son
  window.clearHydra?.();                             // Hydra
  document.getElementById('hydra-canvas')?.remove(); // la fenêtre des visuels, au cas où
  window.a?.hide?.();                                // le graphique de a.show()
})
    );
  });
});
</script>

## Objectifs pédagogiques

- Comprendre le fonctionnement général du live coding musical avec Strudel et du live coding visuel avec Hydra.

- Utiliser la syntaxe de Strudel pour créer des séquences musicales et la syntaxe de Hydra pour les séquences visuelles.

- Créer/modifier des patterns rythmiques et visuels.

- Composer des séquences musicales et des compositions visuelles.

- Manipuler plusieurs patterns afin de produire des sons simultanément.

- Utiliser des effets audio pour modifier la séquence musicale.

- Utiliser Hydra pour générer des formes, des motifs et des compositions visuelles animées.

- Modifier les couleurs, les formes et les mouvements de la composition visuelle.

- Combiner Strudel et Hydra afin de réaliser une création audiovisuelle complète.

- Expérimenter du code en temps réel pour développer sa créativité.

## Prérequis

- Avoir des connaissances informatiques de base.

- Ouvrir le site Web de Strudel : https://strudel.cc/.

- Ouvrir le site Web de Hydra : https://hydra.ojack.xyz/.

**Aucune connaissance approfondie en théorie musicale ou en programmation visuelle n'est nécessaire.** Les exercices permettront de découvrir et vous améliorer durant la création musicale et visuelle.

**Note :** Des solutions seront proposées après chaque exercice, mais cela ne signifie pas que votre propre pratique est incorrecte. Plusieurs solutions sont possibles pour chaque exercice, car ceux-ci laissent place à votre créativité. Les solutions présentées ici ne sont que des exemples parmi plusieurs possibilités.

## **Exercices Strudel** 
## Exercice 1 - Premier pattern

### Notions nécessaires
    sound() : permet de jouer des sons.

    bd : grosse caisse (Bass Drum).

    sd : caisse claire (Snare Drum).

    hh : charleston (Hi-Hat).

    Les espaces : séparent les événements d'une séquence.

    ~ : représente un silence.

    , : permet de jouer plusieurs séquences simultanément.

### Exemple :
<strudel-editor>
<!--
sound("bd, hh sd ~")
-->
</strudel-editor>

### Consignes

- Utiliser au moins trois sons différents.

- Créer deux séquences d'au moins quatre événements chacune.

- Ajouter au moins deux silences avec ~.

- Faire jouer les deux séquences simultanément avec une virgule.

- Tester votre résultat dans Strudel.

**Objectif :** créer un premier rythme en utilisant les sons, les séquences et les silences.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

### Solution exercice 1

<strudel-editor>
<!--
sound("bd ~ sd ~, hh hh bd hh")
-->
</strudel-editor>

#### Explication

bd : grosse caisse.

sd : caisse claire.

hh : charleston.

~ : silence.

, : joue les deux séquences simultanément.

</div>
</details>

## Exercice 2 - Création d'un rythme

### Notions nécessaires
    * : permet de répéter un son plusieurs fois dans un cycle.

    *2 : répète le son deux fois.

    *4 : répète le son quatre fois.

    Les valeurs peuvent être différentes pour chaque son.

### Exemple :
<strudel-editor>
<!--
sound("bd*2, sd, hh*4")
-->
</strudel-editor>

### Consignes

- Utiliser au moins trois sons différents.

- Utiliser la virgule , pour jouer deux séquences simultanément.

- Utiliser * sur au moins deux sons différents.

- Utiliser deux valeurs de répétition différentes (ex. *2 et *4).

- Tester votre résultat dans Strudel.

**Objectif :** apprendre à répéter des sons et à varier leur vitesse pour créer un rythme plus dynamique.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

### Solution exercice 2

<strudel-editor>
<!--
sound("bd*2, sd*2, hh*4")
-->
</strudel-editor>

#### Explication

bd*2 : répète la grosse caisse deux fois.

sd*2 : répète la caisse claire deux fois.

hh*4 : répète le charleston quatre fois.

</div>
</details>


## Exercice 3 - Création d'une basse

### Notions nécessaires
    note() : permet de jouer des notes musicales.

    c2, g1, f2 : représentent des notes graves.

    .sound() : permet de choisir le son utilisé.

    gm_acoustic_bass : son de basse acoustique.

    ~ : représente un silence.

### Exemple :
<strudel-editor>
<!--
note("c2 ~ g1 ~")
.sound("gm_acoustic_bass")
-->
</strudel-editor>

### Consignes

- Utiliser au moins quatre notes.

- Utiliser des notes graves (ex. c2, g1, f2).

- Ajouter au moins deux silences avec ~.

- Utiliser le son gm_acoustic_bass.

- Tester le résultat dans Strudel.

**Objectif :** créer une ligne de basse en utilisant des notes graves et des silences.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

### Solution exercice 3

<strudel-editor>
<!--
note("c2 ~ g1 ~ f2 ~ g1 ~")
.sound("gm_acoustic_bass")
-->
</strudel-editor>

#### Explication

c2, g1, f2 g1 : Joue quatre notes graves.

~ : Utilise des silences entre les notes.

gm_acoustic_bass : Utilise le son de basse acoustique.

</div>
</details>


## Exercice 4 - Création d'une mélodie

### Notions nécessaires
    .lpf() : permet d'appliquer un filtre passe-bas.

    200 : produit un son plus sourd.

    800 : produit un son plus aiguës.

    .sound() : permet de choisir le son utilisé.

    note() : permet de jouer des notes musicales.

### Exemple :
<strudel-editor>
<!--
note("e3 e3")
.sound("sawtooth")
.lpf(200)
-->
</strudel-editor>

### Consignes

- Utiliser au moins quatre notes différentes.

- Utiliser le son sawtooth.

- Ajouter un filtre passe-bas avec .lpf().

- Tester au moins deux valeurs différentes pour le filtre (ex. 200 et 800).

**Objectif :** découvrir les effets sonores et comprendre comment un filtre peut modifier le son d'un pattern musical.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

### Solution exercice 4

<strudel-editor>
<!--
note("c3 e3 g3 b3")
.sound("sawtooth")
.lpf(800)
-->
</strudel-editor>

#### Explication

.lpf() : permet d'appliquer un filtre aux notes.

</div>
</details>


## Exercice 5 - Effets audio

### Notions nécessaires
    .room() : permet d'ajouter de la réverbération.

    0 : aucune réverbération.

    0.5 : réverbération moyenne.

    1 : réverbération forte.

    .delay() : permet d'ajouter un effet d'écho.

### Exemple :
<strudel-editor>
<!--
sound("bd hh")
.room(0.5)
-->
</strudel-editor>

### Consignes

- Utiliser au moins deux sons différents.

- Ajouter un effet de réverbération avec .room().

- Ajouter un effet d'écho avec .delay().

**Objectif :** apprendre à utiliser la réverbération et l'écho pour donner plus de profondeur à un pattern musical.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

## Solution exercice 5

<strudel-editor>
<!--
sound("bd sd hh*4")
.room(0.5)
.delay(0.25)
-->
</strudel-editor>

#### Explication

.room(0.5) : ajoute de la réverbération.

.delay(0.25) : ajoute un effet d'écho.

</div>
</details>


## Exercice 6 - Composition musicale complète

### Notions nécessaires
    .pan() : permet de positionner un son dans l'espace stéréo.

    0 : place le son complètement à gauche.

    0.5 : place le son au centre.

    1 : place le son complètement à droite.

    .gain() : permet de modifier le volume d'un son.

    ~ : représente un silence.

    , : permet de jouer plusieurs séquences simultanément.

    * : permet de répéter un son plusieurs fois.

    .room() : ajoute de la réverbération.

    .delay() : ajoute un effet d'écho.

## Exemple :
<strudel-editor>
<!--
sound("bd ~ bd ~, sd ~ sd ~, hh*4")
.pan("0 0.5 1")
.gain(0.8)
.room(0.3)
-->
</strudel-editor>

## Consignes

- Utiliser au moins quatre sons différents.

- Créer au moins trois séquences qui jouent simultanément.

- Utiliser * pour répéter au moins deux sons.

- Ajouter des silences avec ~ dans au moins une séquence.

- Utiliser .pan() pour répartir les sons dans l'espace stéréo.

- Placer au moins un son à gauche (0).

- Placer au moins un son au centre (0.5).

- Placer au moins un son à droite (1).

- Utiliser .gain() pour modifier le volume d'au moins une séquence.

- Ajouter un effet .room() pour donner de la profondeur au rythme.

- Ajouter un effet .delay() sur une séquence pour créer un effet d'écho.

- S'assurer que les différentes séquences fonctionnent bien ensemble.

**Objectif :** créer un pattern musical complet et équilibré en combinant plusieurs séquences, le panoramique stéréo, le contrôle du volume et différents effets sonores.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

## Solution exercice 6

<strudel-editor>
<!--
stack(
  sound("bd ~ bd ~")
    .pan(0.5)
    .gain(1)
    .room(0.2),
  sound("sd ~ sd ~")
    .pan(1)
    .gain(0.7)
    .delay(0.25),
  sound("hh*4")
    .pan(0)
    .gain(0.4)
    .room(0.3),
  sound("oh*2 ~")
    .pan(0.5)
    .gain(0.5)
    .delay(0.3)
)
-->
</strudel-editor>

#### Explication

Première séquence : la grosse caisse (bd) joue au centre avec un volume normal avec une légère réverbération.

Deuxième séquence : la caisse claire (sd) est placée à droite avec un volume réduit avec un effet d'écho.

Troisième séquence : le charleston (hh) joue quatre fois et est placé à gauche avec un volume plus faible.

Quatrième séquence : le charleston ouvert (oh) est répété deux fois, placé au centre et est accompagné d'un effet d'écho.

</div>
</details>


## **Exercices Hydra** 
## Exercice 7 - Découverte des formes

### Notions nécessaires
    osc() : génère un motif visuel composé d'ondes.

    .color() : permet de modifier les couleurs.

    .out() : affiche le résultat à l'écran.

### Exemple :
<strudel-editor>
<!--
await initHydra()
osc(10, 0.1, 1)
  .color(1, 0.2, 0.5)
  .out()
silence
-->
</strudel-editor>

### Consignes

- Utiliser osc() pour générer un motif.

- Utiliser .color() pour changer les couleurs.

- Afficher le résultat avec .out().

**Objectif :** découvrir comment générer des formes et modifier leur apparence avec Hydra.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

## Solution exercice 7

<strudel-editor>
<!--
await initHydra()
osc(20, 0.15, 1.2)
  .color(0.2, 0.5, 1)
  .out()
silence
-->
</strudel-editor>

#### Explication

osc(20, 0.15, 1.2) : génère un motif d'ondes avec une fréquence de 20.

.color(0.2, 0.5, 1) : modifie les couleurs du motif.

.out() : affiche le résultat à l'écran.

</div>
</details>


## Exercice 8 - Couleurs et mouvements

### Notions nécessaires
    shape() : génère des formes géométriques.

    .rotate() : permet de faire pivoter une forme.

    .scale() : permet de modifier la taille d'une forme.

    .color() : permet de modifier les couleurs.

    .out() : affiche le résultat visuel.

### Exemple :
<strudel-editor>
<!--
await initHydra()
shape(5, 0.4, 0.01)
  .rotate(0.5)
  .scale(1.2)
  .color(0.2, 0.8, 1)
  .out()
silence
-->
</strudel-editor>

### Consignes

- Utiliser shape() pour créer une forme géométrique.

- Utiliser .rotate() pour choisir son orientation.

- Utiliser .scale() pour choisir sa taille.

- Choisir une couleur avec .color().

**Objectif :** apprendre à transformer des formes géométriques et à créer des compositions colorées.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

## Solution exercice 8

<strudel-editor>
<!--
await initHydra()
shape(8, 0.5, 0.02)
  .rotate(0.8)
  .scale(1.5)
  .color(0.2, 0.8, 1)
  .out()
silence
-->
</strudel-editor>

#### Explication

shape(8, 0.5, 0.02) : crée une forme géométrique à huit côtés.

.rotate(0.8) : fait pivoter la forme.

.scale(1.5) : agrandit la forme.

.color(0.2, 0.8, 1) : applique une couleur bleutée.

.out() : affiche le résultat.

</div>
</details>


## Exercice 9 - Création d'une composition visuelle animée

### Notions nécessaires
    osc() : génère des motifs à partir d'ondes.

    shape() : génère des formes géométriques.

    noise() : génère des motifs aléatoires.

    .color() : modifie les couleurs.

    .rotate() : fait pivoter un motif.

    .scale() : modifie la taille d'un motif.

    .blend() : permet de mélanger deux sources visuelles.

    .modulate() : permet de déformer une source à l'aide d'une autre.

    .out() : affiche le résultat visuel.

### Exemple :
<strudel-editor>
<!--
await initHydra()
osc(10, 0.1, 1)
  .color(1, 0.2, 0.5)
  .blend(
    shape(6, 0.4, 0.01)
      .rotate(0.5)
      .scale(1.5)
  )
  .modulate(noise(3, 0.2), 0.2)
  .out()
silence
-->
</strudel-editor>

### Consignes

- Utiliser au moins deux sources visuelles différentes.

- Combiner osc() et shape() dans la composition.

- Ajouter noise() pour produire une texture ou une déformation.

- Utiliser .blend() pour mélanger deux sources visuelles.

- Utiliser .modulate() pour déformer une source.

- Utiliser .color() pour ajouter une couleur.

- Ajouter une rotation avec .rotate().

- Modifier la taille d'au moins une source avec .scale().

- Afficher la composition finale avec .out().

**Objectif :** créer une composition visuelle animée et originale en combinant plusieurs sources, transformations et effets dans Hydra.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

## Solution exercice 9

<strudel-editor>
<!--
await initHydra()
osc(15, 0.1, 1)
  .color(1, 0.2, 0.5)
  .blend(
    shape(6, 0.4, 0.01)
      .rotate(0.5)
      .scale(1.5)
  )
  .modulate(noise(3, 0.2), 0.3)
  .out()
silence
-->
</strudel-editor>

#### Explication

osc(15, 0.1, 1) : génère un motif d'ondes animé.

.color(1, 0.2, 0.5) : donne une couleur rose au motif.

shape(6, 0.4, 0.01) : crée une forme géométrique à six côtés.

.rotate(0.5) : fait pivoter la forme.

.scale(1.5) : agrandit la forme.

.blend() : mélange le motif d'ondes et la forme géométrique.

.modulate(noise(3, 0.2), 0.3) : utilise le bruit pour déformer le résultat.

.out() : affiche la composition finale.

</div>
</details>


## **Exercice récapitulatif**

### Informations supplémentaires
Pour faire fonctionner Strudel et Hydra dans le même éditeur :

Commencez par initialiser Hydra en ajoutant cette ligne au début de votre code :

```javascript
await initHydra()
```

Ajoutez ensuite votre code Hydra pour créer les visuels.

Ajoutez finalement votre code Strudel pour créer la musique.

Exécutez le code afin de faire fonctionner les deux en même temps.

**Important :** Respectez cet ordre : initialisation d'Hydra, code Hydra, puis code Strudel.


## Exercice 10 - Création d'une expérience audiovisuelle

### Notions nécessaires

#### Strudel :
    sound() : permet de jouer des sons.

    note() : permet de jouer des notes musicales.

    * : permet de répéter des sons.

    ~ : représente un silence.

    .gain() : permet de modifier le volume.

    .room() et .delay() : permettent d'ajouter des effets sonores.

#### Hydra :
    osc() : génère des motifs visuels.

    shape() : génère des formes géométriques.

    noise() : génère des motifs aléatoires.

    .color() : permet de modifier les couleurs.

    .rotate() : permet de faire pivoter un motif.

    .scale() : permet de modifier la taille d'un motif.

    .blend() : permet de mélanger des sources visuelles.

    a.fft : permet d'utiliser les données de fréquence audio pour influencer les visuels.

    .out() : affiche le résultat visuel.

### Exemple :

#### Code Strudel :
<strudel-editor>
<!--
sound("bd*2, sd, hh*4")
  .room(0.3)
  .gain(0.8)
-->
</strudel-editor>

#### Code Hydra :
<strudel-editor>
<!--
await initHydra()
osc(10, 0.1, 1)
  .color(1, 0.2, 0.5)
  .modulate(
    noise(3),
    () => a.fft[0] * 0.5
  )
  .out()
silence
-->
</strudel-editor>

### Consignes

Partie musicale (Strudel) :

- Créer un rythme contenant au moins trois sons différents.

- Utiliser au moins deux séquences simultanées.

- Ajouter des répétitions et des silences.

- Utiliser au moins un effet sonore (ex : .room() ou .delay()).

- Ajuster le volume avec .gain().

Partie visuelle (Hydra) :

- Utiliser au moins deux sources visuelles différentes.

- Modifier les couleurs et les formes.

- Ajouter au moins une transformation (ex : .rotate() ou .scale()).

- Utiliser .blend() ou .modulate() pour combiner ou déformer les visuels.

- Faire réagir les visuels aux données audio avec a.fft.

**Objectif :** réutiliser les notions apprises dans Strudel et Hydra afin de créer une expérience audiovisuelle originale qui combine musique et visuels réactifs au son.

<details>
<summary>
    Cliquez pour voir une solution possible
</summary>

<div style="background-color: #eeeeee; padding: 15px; border-radius: 8px;">

## Solution exercice 10

### Code Strudel

<strudel-editor>
<!--
sound("bd*2 ~ sd ~, hh*4, oh*2 ~")
  .room(0.4)
  .delay(0.2)
  .gain(0.8)
-->
</strudel-editor>

#### Explication

bd*2 : répète la grosse caisse deux fois.

sd : ajoute la caisse claire.

hh*4 : répète le charleston quatre fois.

oh*2 : répète le charleston ouvert deux fois.

~ : ajoute des silences.

.room(0.4) : ajoute de la réverbération.

.delay(0.2) : ajoute un effet d'écho.

.gain(0.8) : réduit le volume.

### Code Hydra

<strudel-editor>
<!--
await initHydra()
await initHydra({ detectAudio: true })
a.setBins(4)
a.setSmooth(0.8)
a.show()
osc(12, 0.1, 1)
  .color(1, 0.2, 0.5)
  .blend(
    shape(6, 0.4, 0.01)
      .rotate(0.5)
      .scale(1.5)
  )
  .modulate(
    noise(3, 0.2),
    () => a.fft[0] * 0.5
  )
  .out()
silence
-->
</strudel-editor>

#### Explication

a.setBins(4) : divise le signal audio en quatre bandes de fréquences.

a.setSmooth(0.8) : rend les réactions visuelles plus fluides.

a.show() : affiche les informations audio détectées.

osc(12, 0.1, 1) : génère un motif d'ondes animé.

.color(1, 0.2, 0.5) : modifie les couleurs.

shape(6, 0.4, 0.01) : ajoute une forme géométrique.

.rotate(0.5) et .scale(1.5) : transforment la forme.

.blend() : mélange les deux sources visuelles.

.modulate() : déforme le résultat à l'aide de noise().

a.fft[0] : récupère les données de la première bande de fréquence audio pour influencer la déformation.

.out() : affiche le résultat final.

</div>
</details>