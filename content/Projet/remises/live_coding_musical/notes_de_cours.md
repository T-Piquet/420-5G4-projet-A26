---
title: "Notes de cours"
---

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

## 1. Introduction au live coding musical

### 1.1. Qu'est-ce que le live coding musical ?

Le live coding consiste à écrire ou à modifier un programme directement pendant son exécution. Le live coding peut notamment être utilisé dans les arts visuels, les performances audiovisuelles, l'art génératif, la danse, le théâtre, l'éducation et la robotique expérimentale.

Dans le cadre de notre cours, nous allons plutôt nous concentrer sur la partie musicale avec Strudel, tout en incluant une partie visuelle grâce à son intégration de Hydra.

Dans un environnement comme Strudel, chaque pattern peut représenter une séquence musicale qui se répète sur un intervalle de temps appelé cycle. On peut alors définir le tempo de notre composition en cycles par seconde, ou CPS pour faire plus court.

La personne derrière le code peut alors modifier les rythmes, les mélodies et les effets sonores en temps réel. Cette pratique permet donc une forme d'improvisation musicale grâce aux algorithmes.

Dans le mouvement Algorave, dont le nom provient de la combinaison des mots « algorithme » et « rave », le code est souvent projeté derrière l'artiste, permettant au public non seulement de profiter de la musique créée dans le programme, mais aussi de comprendre le processus créatif derrière celle-ci.

**Exemple de performance en direct :**

- [DJ_Dave Live Set | @beatport Live | Los Angeles](https://youtu.be/t9EWqVuI1nc?si=2JlpJ3A88VsSecsw)

### 1.2. Origine et évolution du live coding

**Années 1970**

La propagation du langage Forth dans les années 1970 a été un événement significatif dans le développement de la programmation interactive pour les applications en temps réel. Son architecture permettait aux opérations d'être redéfinies de manière interactive pendant l'exécution du programme. Son noyau était également particulièrement rapide et léger pour l'époque.

En 1979, Doug Collinge crée le langage Moxie, initialement développé sous la forme d'un package pour Forth. Ce langage permettait de programmer des opérations dont l'exécution était organisée dans le temps. Il a ensuite été réimplémenté en langage C par Roger Dannenberg sous le nom de Moxc. Ce dernier combinait la programmation procédurale avec des descriptions déclaratives semblables à des partitions musicales, permettant ainsi de définir des comportements interactifs en temps réel.

**Années 1990-2000**

En 1996, James McCartney crée SuperCollider, un environnement de programmation destiné à la synthèse sonore et à la création musicale. Dans son architecture client-serveur actuelle, le langage orienté objet `sclang` communique avec un moteur audio nommé `scsynth` à l'aide du protocole OSC (*Open Sound Control*). SuperCollider permet à l'utilisateur de créer ses propres synthétiseurs et de programmer des séquences musicales à l'aide de patterns. Tout comme Forth, SuperCollider permet également de modifier certaines parties du code pendant l'exécution du programme, ce qui favorise l'expérimentation et l'improvisation musicale.

Avant les années 2000, plusieurs versions de SuperCollider étaient déjà en circulation et certaines écoles utilisaient même ces versions. Un événement qui a toutefois eu un impact important sur le développement du live coding est l'atelier présenté par McCartney en 2000 lors de l'International Computer Music Conference (ICMC), où il a démontré comment programmer des synthétiseurs de manière fluide à l'aide d'un langage de programmation textuel. Bien qu'il s'agisse d'une démonstration logicielle et non d'une performance musicale, plusieurs participants ont réalisé qu'il était possible d'utiliser le code comme un instrument musical plutôt que comme un simple moyen de créer des instruments.

C'est également au sein de la communauté SuperCollider que les expressions « live programming » et « code live » commencent à être utilisées entre 2000 et 2001. En 2001, Fabrice Mogini réalise une performance de live coding dans une boîte de nuit à Londres, durant laquelle il programme des patterns musicaux avec SuperCollider tout en projetant son code sur un mur.

**2004 — TOPLAP**

En 2004, TOPLAP est fondée afin de rassembler une communauté autour du live coding et de promouvoir cette pratique artistique. L'un des principes fondamentaux de son manifeste est de rendre le processus de création visible au public, notamment en encourageant les artistes à projeter leur code durant leurs performances.

Pour en apprendre davantage sur l'organisation et sa philosophie :

- [Site officiel de TOPLAP](https://toplap.org/)
- [Manifeste officiel de TOPLAP (2004)](https://toplap.org/wiki/Read_me_paper.html)

**2006-2015 — TidalCycles**

Vers 2006, Alex McLean commence le développement de Tidal alors qu'il est étudiant à Goldsmiths, à Londres. Le projet débute avec la création d'un langage de programmation spécialisé permettant d'explorer et de manipuler des patterns rythmiques. Au départ, son objectif était principalement d'analyser les structures rythmiques, notamment dans la poésie sonore. Cependant, McLean décide rapidement d'utiliser cette technologie pour créer de nouvelles structures musicales plutôt que de simplement les analyser.

Entre 2007 et 2011, Tidal devient un élément important des recherches d'Alex McLean sur la programmation fonctionnelle et la création musicale. Dès le début, le code du projet est partagé sous une licence libre et open source, permettant à d'autres développeurs et artistes de contribuer à son évolution. En 2009, McLean présente publiquement Tidal lors d'une conférence consacrée au live coding musical avec Haskell.

En 2013, lors d'une résidence artistique à Barcelone, Alex McLean commence à documenter davantage TidalCycles et organise son premier véritable atelier consacré à cette technologie. Le projet commence ensuite à attirer davantage de membres de la communauté, notamment Mike Hodnick avec son projet *365 Tidal Patterns*. En 2015, Julian Rohrhuber commence également le développement de SuperDirt, un moteur sonore basé sur SuperCollider, afin d'améliorer les possibilités de traitement audio utilisées avec TidalCycles. 

- [Tidal History par Alex McLean](https://tidalcycles.org/docs/around_tidal/tidal_history)

**2011-2012 - Algorave**
Vers 2011, Alex McLean et Nick Collins introduisent le terme Algorave, une combinaison des mots *Algorithm* et *Rave* comme nous l'avons abordé précedemment. Ce mouvement vise à rassembler des artistes qui utilisent des algorithmes pour créer de la musique électronique dansante. Les premiers événements Algorave commencent à être organisés en 2012, permettant ainsi au live coding de rejoindre un public plus large en dehors du milieu universitaire.

Les événements Algorave reprennent notamment la philosophie de TOPLAP en encourageant les artistes à projeter leur code durant leurs performances. Au fil des années, le mouvement se développe à l'échelle internationale et contribue à la popularisation du live coding musical. Ces événements permettent également aux artistes de partager leurs connaissances, d'expérimenter avec différentes technologies et de développer de nouvelles formes de performances audiovisuelles.

- [Site officiel d'algorave](https://algorave.com)

**2012-Sonic Pi**
En 2012, Sam Aaron, chercheur à l'Université de Cambridge, commence le développement de Sonic Pi. L'objectif initial du projet est de faciliter l'apprentissage de la programmation auprès des jeunes en utilisant la création musicale. Sonic Pi est un environnement de programmation libre et gratuit qui utilise un langage basé sur Ruby, permettant de créer et de modifier des compositions musicales en temps réel.

Bien que Sonic Pi soit initialement développé dans un contexte éducatif, il devient également un outil de création musicale utilisé par des artistes lors de performances de live coding. Son accessibilité et sa simplicité permettent à des personnes ne possédant pas nécessairement de connaissances approfondies en informatique ou en théorie musicale de découvrir cette pratique.

- [Site officiel de Sonic Pi](https://sonic-pi.net/index.html)
- [Raspberry Pi Foundation — Sonic Pi: a free music and computing resource](https://www.raspberrypi.org/blog/sonic-pi-free-music-and-computing-resource)

**2022 - Strudel**

Strudel est une version de TidalCycles réécrite en JavaScript par Alex McLean et Felix Roos en 2022. Strudel devient rapidement un projet collaboratif, gratuit et open source. Comme mentionné précédemment, TidalCycles est un langage permettant de créer et de manipuler des patterns algorithmiques. Bien qu'il soit principalement utilisé pour la musique, il peut être utilisé pour n'importe quel genre de pattern, même le crochet.

Tidal était initialement implémenté sous la forme d'une bibliothèque écrite dans le langage de programmation fonctionnelle Haskell. Cette bibliothèque ne permet pas à elle seule de produire du son et doit donc être connectée à un moteur sonore. Par défaut, le moteur sonore utilisé est SuperDirt, un plug-in de SuperCollider. L'installation et la configuration de ces différentes technologies peuvent toutefois être complexes pour les nouveaux utilisateurs.

Strudel vient simplifier cette approche en permettant à l'utilisateur de créer de la musique directement dans son navigateur Web, sans avoir à installer de logiciels supplémentaires. Contrairement à TidalCycles, Strudel intègre directement un moteur sonore permettant de produire du son dans le navigateur.

### 1.3. Présentation de Strudel

Strudel est un environnement de live coding musical accessible directement à partir d'un navigateur Web. Contrairement à un environnement de développement traditionnel, Strudel permet à l'utilisateur d'écrire du code, de l'exécuter et d'entendre immédiatement le résultat de sa composition musicale, sans avoir à interrompre celle-ci pour apporter des modifications.

**Le REPL**

L'environnement principal de Strudel est appelé REPL (*Read-Eval-Print Loop*). Un REPL est un environnement de programmation interactif qui permet de lire le code saisi par l'utilisateur, de l'évaluer et de produire un résultat. Ce processus peut être répété continuellement, permettant ainsi à l'utilisateur d'expérimenter avec différentes instructions.

Dans le cas de Strudel, le résultat de l'évaluation du code est principalement une composition musicale. L'utilisateur peut modifier son code pendant que la musique joue, puis évaluer les nouvelles instructions afin de modifier la composition en cours.

Le REPL de Strudel est accessible à l'adresse suivante : [https://strudel.cc/](https://strudel.cc/).

**Premier exemple**

Afin de mieux comprendre le fonctionnement de Strudel, prenons l'exemple suivant :

```javascript
s("bd sd hh sd")
```

La fonction `s()` permet de sélectionner les sons qui seront joués. Dans cet exemple, nous utilisons trois sons de percussion différents :

- `bd` : Bass Drum (grosse caisse).
- `sd` : Snare Drum (caisse claire).
- `hh` : Hi-Hat (charleston).

Les quatre événements sonores sont répartis équitablement à l'intérieur d'un cycle. Une fois le code évalué, le pattern se répète continuellement jusqu'à ce que l'utilisateur arrête la lecture ou modifie sa composition.

Il est alors possible de modifier notre pattern en ajoutant de nouveaux sons ou en utilisant différentes fonctions. Par exemple :

```javascript
s("bd sd hh sd").fast(2)
```

La fonction `fast()` permet d'accélérer le pattern. Dans cet exemple, le pattern est joué deux fois à l'intérieur d'un même cycle.

Prenez bien en compte que Strudel fonctionne sur une base de cycles par seconde (CPS). Que vous ajoutiez davantage de sons à l'intérieur de la séquence passée à la fonction `s()` ou que vous utilisiez le modificateur `.fast()`, les événements sonores seront joués à une cadence plus rapide plutôt que d'allonger la durée du cycle. La durée de celui-ci reste donc la même tant que le tempo global de la composition n'est pas modifié.

L'une des particularités de Strudel est donc de permettre la manipulation de structures musicales à l'aide de fonctions. Plutôt que de placer manuellement chaque note ou chaque son sur une ligne du temps, comme dans un logiciel de production musicale traditionnel, l'utilisateur définit des patterns ainsi que les opérations qui leur seront appliquées.

Nous allons maintenant nous intéresser au fonctionnement interne de Strudel afin de comprendre comment ces instructions sont interprétées, transformées en événements musicaux, puis converties en signaux audio directement dans le navigateur.

## 2. Architecture et fonctionnement technique de Strudel

### 2.1. Vue d'ensemble de l'architecture

Strudel possède une architecture modulaire, c'est-à-dire que son fonctionnement repose sur plusieurs composants logiciels ayant chacun une responsabilité différente. Cette approche permet notamment de réutiliser certaines parties de Strudel dans d'autres applications JavaScript.

L'interface principale de Strudel, le REPL, utilise la bibliothèque CodeMirror comme éditeur de code. Lorsque l'utilisateur évalue son code, plusieurs opérations sont effectuées afin de transformer les instructions en événements musicaux.

Selon l'article scientifique *Strudel: Live Coding Patterns on the Web* de Felix Roos et Alex McLean, le fonctionnement du REPL peut être divisé en trois grandes étapes :

![Flux de contrôle du REPL de Strudel](/420-5G4/images/strudel-flux-repl-fr.png)

*Figure 1 — Flux de contrôle du REPL de Strudel.
Adaptation française de Roos et McLean (2023), p. 5.*

1. **Transpilation et évaluation du code :** lorsque l'utilisateur évalue son code, celui-ci est transpilé, puis exécuté afin de créer une instance de `Pattern`.
2. **Planification des événements :** pendant l'exécution du programme, le Scheduler interroge le pattern actif à intervalles réguliers afin de déterminer les événements à venir. Ces événements sont appelés `Haps` dans Strudel.
3. **Planification du déclenchement des événements :**
les événements générés sont transmis à la sortiesélectionnée à l'aide de la fonction `onSchedule()`,
qui reçoit notamment l'événement et son temps deplanification.

Par défaut, Strudel utilise SuperDough comme moteur sonore. Celui-ci permet de jouer des échantillons sonores, de générer des sons à l'aide de synthétiseurs et d'appliquer différents effets audio en utilisant la Web Audio API du navigateur.

L'architecture de Strudel ne se limite toutefois pas à la production de sons dans le navigateur. Il est également possible de transmettre les événements vers d'autres sorties, notamment à l'aide des protocoles MIDI et OSC.

Nous allons maintenant approfondir le fonctionnement de chacun de ces composants afin de mieux comprendre le processus de transformation du code en signal audio.

### 2.2. Transpilation et évaluation du code

Lorsque l'utilisateur écrit du code dans le REPL de Strudel, celui-ci n'est pas nécessairement directement interprétable par le moteur JavaScript du navigateur. En effet, Strudel utilise une syntaxe particulière appelée *mini-notation*, héritée de TidalCycles, permettant de représenter des patterns musicaux de manière concise. Une étape de transpilation est donc nécessaire afin de transformer certaines parties du code saisi par l'utilisateur en instructions JavaScript pouvant être exécutées.

Pour effectuer cette opération, Strudel utilise la bibliothèque Acorn, un analyseur syntaxique JavaScript permettant de représenter le code sous la forme d'un arbre syntaxique abstrait (AST, ou *Abstract Syntax Tree*). Strudel parcourt ensuite cet arbre afin de repérer les chaînes de caractères délimitées par des guillemets doubles et de les remplacer par des appels à la fonction `mini()`. La bibliothèque Escodegen permet ensuite de générer du code JavaScript à partir de l'arbre syntaxique modifié.

Prenons par exemple l'expression suivante :

```javascript
"c3 [e3 g3]*2"
```

Celle-ci sera transformée en une instruction semblable à celle-ci :

```javascript
mini("c3 [e3 g3]*2")
```

La fonction `mini()` utilise à son tour un analyseur syntaxique généré à l'aide de la bibliothèque Peggy. Celui-ci permet d'interpréter les différents symboles de la mini-notation et de les convertir en une structure à partir de laquelle Strudel construit un pattern. Dans notre exemple, les crochets permettent de regrouper les notes `e3` et `g3`, tandis que le symbole `*2` permet d'accélérer cette sous-séquence par un facteur de deux.

Une fois le code évalué, Strudel obtient une instance de `Pattern` qui pourra être interrogée par le Scheduler afin de déterminer les événements musicaux à déclencher. À cette étape, aucun signal audio n'a encore été généré par le pattern lui-même.

**Pour en apprendre davantage :**

- [Strudel: Live Coding Patterns on the Web — Roos et McLean (2023), section 7.1](https://zenodo.org/records/7842142)
- [Documentation officielle de Peggy](https://peggyjs.org/)

### 2.3. Représentation interne des patterns

Contrairement à ce que l'on pourrait penser, un pattern dans Strudel n'est pas simplement représenté par un tableau de notes ou de sons à jouer. Strudel repose plutôt sur une approche de programmation fonctionnelle, dans laquelle un pattern contient une fonction permettant de déterminer les événements musicaux présents dans un intervalle temporel donné.

Dans le code source de Strudel, cette représentation est définie par la classe `Pattern`. Son constructeur reçoit notamment une fonction `query`, qui prend en paramètre un objet `State` contenant un intervalle temporel et des paramètres de contrôle. Il est possible d'interroger un pattern sur un intervalle précis à l'aide de la méthode `queryArc()`.

Prenons par exemple le pattern suivant :

```javascript
const pattern = s("bd sd hh sd");

pattern.queryArc(0, 1);
```

Cette instruction permet de récupérer les quatre événements musicaux présents dans le premier cycle. Ces événements sont représentés par des instances de la classe `Hap`, qui contiennent entre autres les propriétés suivantes :

- `whole` : l'intervalle temporel complet de l'événement discret.
- `part` : la portion de l'événement comprise dans l'intervalle interrogé.
- `value` : la valeur associée à l'événement, par exemple les paramètres d'un son.
- `context` : les métadonnées associées à l'événement, telles que sa position dans le code source.

Afin de représenter les subdivisions temporelles avec précision, Strudel utilise la bibliothèque Fraction.js. Les intervalles temporels sont représentés par la classe `TimeSpan`, dont les bornes sont stockées sous forme de nombres rationnels. Cette approche permet notamment de représenter une subdivision de 1/3 de cycle sans devoir utiliser une approximation décimale.

L'approche fonctionnelle de Strudel permet également de transformer un pattern en créant un nouveau pattern à partir de sa fonction d'interrogation. Par exemple, une transformation temporelle peut être effectuée en modifiant l'intervalle interrogé plutôt qu'en déplaçant individuellement les événements d'une séquence.

Cette architecture permet donc de représenter des patterns pouvant se répéter indéfiniment sans avoir à générer et à stocker à l'avance l'ensemble des événements musicaux. Ceux-ci sont plutôt calculés au moment où le Scheduler interroge le pattern actif.

**Pour en apprendre davantage :**

- [Strudel: Live Coding Patterns on the Web — Roos et McLean (2023), section 3](https://zenodo.org/records/7842142)
- [Code source de Strudel — Package Pattern](https://codeberg.org/uzu/strudel/src/commit/263ce7c61d/packages/pattern)
- [Documentation officielle de Fraction.js](https://github.com/infusion/Fraction.js)

### 2.4. Gestion temporelle et Scheduler

Une fois le pattern obtenu à la suite de l'évaluation du code, celui-ci est transmis au Scheduler. Ce composant est responsable de déterminer les événements musicaux à venir et de planifier leur déclenchement au moment approprié.

Strudel possède deux implémentations du Scheduler : `Cyclist`, destiné à une seule instance de Strudel, et `NeoCyclist`, permettant la synchronisation entre plusieurs instances à l'aide d'un Shared Worker. Nous nous concentrerons principalement sur le fonctionnement de `Cyclist`.

Le Scheduler interroge régulièrement le pattern actif à l'aide de la méthode `queryArc()`. Les événements obtenus sont ensuite filtrés, notamment à l'aide de la méthode `hasOnset()`, afin d'éviter de déclencher plusieurs fois un événement ayant déjà commencé.

Pour assurer une lecture fluide, Strudel utilise un mécanisme de planification anticipée appelé *lookahead*. Celui-ci permet de compenser les irrégularités des minuteries JavaScript, telles que `setInterval()`. Dans le fichier `zyklus.mjs`, l'horloge utilise par défaut des fenêtres de planification de 50 millisecondes, un intervalle de rappel de 100 millisecondes et une marge supplémentaire de 100 millisecondes. Les événements peuvent ainsi être calculés à l'avance plutôt qu'au moment exact où ils doivent être joués.

Le Scheduler doit également convertir les positions temporelles des événements, exprimées en cycles, en secondes. Cette conversion dépend du tempo, exprimé en cycles par seconde (CPS).

Prenons par exemple le pattern suivant :

```javascript
setcps(0.5)
s("bd sd hh sd")
```

À un tempo de 0,5 CPS, un cycle dure deux secondes. Puisque ce pattern contient quatre événements répartis uniformément dans un cycle, ceux-ci sont espacés de 0,5 seconde.

Lorsqu'un changement de tempo survient, le Scheduler établit un nouveau point de référence temporel afin de recalculer les instants de déclenchement des événements suivants.

La représentation fonctionnelle des patterns permet également de remplacer le pattern actif pendant l'exécution sans redémarrer l'horloge. Cette caractéristique est particulièrement importante dans le contexte du live coding musical.

Finalement, chaque événement à planifier est transmis au mécanisme de sortie à l'aide de la fonction `onSchedule()` :

```javascript
onSchedule(hap, time, cps);
```

Le Scheduler ne produit donc pas directement de signal audio. Il détermine plutôt quels événements doivent être joués et à quel moment. La production du signal audio est ensuite confiée au moteur sonore, SuperDough dans le cas de la sortie audio par défaut de Strudel.

**Pour en apprendre davantage :**

- [Strudel: Live Coding Patterns on the Web — Roos et McLean (2023), section 7.2](https://zenodo.org/records/7842142)
- [Code source de Strudel — Cyclist](https://codeberg.org/uzu/strudel/src/branch/main/packages/core/cyclist.mjs)
- [Code source de Strudel — Zyklus](https://codeberg.org/uzu/strudel/src/branch/main/packages/core/zyklus.mjs)
- [Code source de Strudel — REPL](https://codeberg.org/uzu/strudel/src/branch/main/packages/core/repl.mjs)

### 2.5. SuperDough

SuperDough est une bibliothèque JavaScript de synthèse sonore et de lecture d'échantillons utilisant la Web Audio API. Elle constitue le moteur sonore utilisé par défaut dans Strudel, mais peut également être utilisée indépendamment dans d'autres applications JavaScript.

La communication entre le Scheduler et SuperDough est assurée par le package `@strudel/webaudio`. Celui-ci récupère les paramètres sonores de chaque événement, convertit sa durée en secondes et appelle la fonction principale de SuperDough :

```javascript
superdough(value, t, hapDuration, cps, cycle);
```

Cette fonction reçoit les paramètres sonores de l'événement, son instant de déclenchement, sa durée, le tempo ainsi que sa position dans le temps musical.

SuperDough possède un registre nommé `soundMap`, dans lequel sont enregistrées les différentes sources sonores disponibles. En fonction du son demandé, le moteur récupère la fonction de déclenchement correspondante. Deux principales méthodes de production sonore sont utilisées : la lecture d'échantillons et la synthèse sonore.

#### Lecture d'échantillons sonores

Un échantillon sonore (*sample*) est un enregistrement audio pouvant être réutilisé dans une composition musicale.

Lorsqu'un échantillon est demandé, SuperDough télécharge le fichier audio à l'aide de `fetch()`, récupère ses données binaires sous forme d'`ArrayBuffer`, puis les décode à l'aide de la méthode `decodeAudioData()` de la Web Audio API.

Les données audio décodées sont conservées en mémoire dans un `AudioBuffer`. SuperDough utilise également un système de mise en cache afin d'éviter de télécharger et de décoder plusieurs fois un même fichier.

Un `AudioBufferSourceNode` est ensuite créé afin de planifier la lecture de l'échantillon. Il est notamment possible de modifier sa vitesse de lecture, de l'inverser ou de sélectionner une portion du fichier audio.

```javascript
s("bd sd hh sd").speed(2)
```

Dans cet exemple, les échantillons sont joués à deux fois leur vitesse normale.

#### Synthèse sonore

Contrairement à la lecture d'échantillons, la synthèse sonore consiste à générer un signal audio plutôt qu'à utiliser un enregistrement existant.

SuperDough utilise notamment des oscillateurs permettant de générer différentes formes d'ondes :

- `sine` : onde sinusoïdale.
- `triangle` : onde triangulaire.
- `square` : onde carrée.
- `sawtooth` : onde en dents de scie.

La forme d'onde influence le timbre du son, tandis que sa fréquence détermine sa hauteur.

```javascript
note("c3 e3 g3").s("sawtooth")
```

SuperDough permet également de créer des formes d'ondes personnalisées en combinant différentes composantes harmoniques.

#### Enveloppes et effets audio

Les échantillons et les synthétiseurs peuvent être modifiés à l'aide d'une enveloppe ADSR, qui contrôle l'évolution de leur amplitude dans le temps :

- **Attack** : durée de la montée initiale de l'amplitude.
- **Decay** : durée de la diminution vers le niveau de maintien.
- **Sustain** : niveau d'amplitude maintenu.
- **Release** : durée de la diminution progressive jusqu'au silence.

SuperDough permet aussi d'appliquer différents traitements au signal audio, notamment des filtres fréquentiels, de la distorsion, du délai et de la réverbération.

```javascript
note("c3 e3 g3")
  .s("sawtooth")
  .lpf(800)
  .room(0.4)
```

En fonction des paramètres de chaque événement, SuperDough construit dynamiquement un graphe composé de différents nœuds audio. Ces nœuds sont connectés entre eux afin de générer, de modifier et d'acheminer le signal vers la sortie audio.

Ce mécanisme repose sur la Web Audio API du navigateur, dont nous approfondirons le fonctionnement dans la section suivante.

**Pour en apprendre davantage :**

- [Documentation de SuperDough](https://www.npmjs.com/package/superdough)
- [Code source de Strudel — WebAudio](https://codeberg.org/uzu/strudel/src/branch/main/packages/webaudio/webaudio.mjs)
- [Code source de SuperDough — Moteur sonore](https://codeberg.org/uzu/strudel/src/branch/main/packages/superdough/superdough.mjs)
- [Code source de SuperDough — Sampler](https://codeberg.org/uzu/strudel/src/branch/main/packages/superdough/sampler.mjs)
- [Code source de SuperDough — Synthétiseurs](https://codeberg.org/uzu/strudel/src/branch/main/packages/superdough/synth.mjs)

### 2.6. Web Audio API

La Web Audio API est une interface de programmation native des navigateurs Web permettant de générer, de manipuler et de reproduire des signaux audio à l'aide de JavaScript. Contrairement à l'élément HTML `<audio>`, principalement destiné à la lecture de fichiers audio, cette API offre un contrôle plus approfondi sur la génération et le traitement des sons.

#### Le contexte audio

Le fonctionnement de la Web Audio API repose sur un objet `AudioContext`, qui représente l'environnement dans lequel les opérations audio sont effectuées.

Dans SuperDough, le fichier `audioContext.mjs` centralise la gestion de ce contexte. Celui-ci est créé lorsqu'il est nécessaire, puis réutilisé par les différents composants du moteur sonore.

L'`AudioContext` possède également une propriété `currentTime`, qui représente le temps écoulé sur l'horloge audio en secondes. Strudel utilise cette propriété comme référence temporelle pour planifier le déclenchement des événements musicaux.

#### Le graphe audio

La Web Audio API repose sur une architecture modulaire dans laquelle les opérations audio sont représentées par des objets de type `AudioNode`. Ces objets sont connectés entre eux afin de former un graphe audio.

On retrouve notamment les types de nœuds suivants :

| Type de nœud | Responsabilité |
|---|---|
| `OscillatorNode` | Génération d'un signal périodique. |
| `AudioBufferSourceNode` | Lecture d'un échantillon sonore. |
| `GainNode` | Modification de l'amplitude du signal. |
| `BiquadFilterNode` | Filtrage des fréquences. |
| `StereoPannerNode` | Positionnement stéréo du signal. |
| `DelayNode` | Retardement du signal. |
| `ConvolverNode` | Traitement par convolution, notamment pour la réverbération. |
| `AudioDestinationNode` | Destination finale du signal audio. |

Les nœuds sont reliés à l'aide de la méthode `connect()`. Certains de leurs paramètres sont représentés par des objets `AudioParam`, qui permettent de modifier une valeur ou de planifier son évolution dans le temps. Ce mécanisme est notamment utilisé pour appliquer les enveloppes ADSR présentées précédemment.

Prenons un exemple de génération sonore en JavaScript natif, sans utiliser Strudel ni SuperDough :

```javascript
const ac = new AudioContext();
await ac.resume();

const oscillator = ac.createOscillator();
const gain = ac.createGain();

oscillator.type = "sine";
oscillator.frequency.value = 440;
gain.gain.value = 0.1;

oscillator.connect(gain);
gain.connect(ac.destination);

const t = ac.currentTime;
oscillator.start(t);
oscillator.stop(t + 1);
```

Ce programme génère une onde sinusoïdale de 440 Hz pendant une seconde. Le signal traverse un nœud de gain avant d'être transmis à la destination audio.

Il est important de noter que les navigateurs imposent généralement des restrictions concernant la lecture automatique de sons. Cet exemple devrait donc être exécuté à la suite d'une interaction de l'utilisateur, comme un clic sur un bouton.

#### Gestion des ressources et performances

Puisqu'une composition musicale peut générer un grand nombre d'événements, SuperDough utilise le patron de conception *Object Pool* afin de réutiliser certains nœuds audio.

Lorsqu'un nœud n'est plus utilisé, il peut être déconnecté et placé dans un réservoir. Lorsqu'un nouveau nœud du même type est nécessaire, SuperDough tente de récupérer un objet existant avant d'en créer un nouveau.

Certains nœuds, notamment les oscillateurs et les sources d'échantillons, ne peuvent toutefois pas être redémarrés et sont exclus de ce mécanisme de réutilisation.

SuperDough utilise également des références faibles (`WeakRef`) afin de permettre au ramasse-miettes de libérer les objets qui ne possèdent plus de références fortes.

La Web Audio API permet aussi d'effectuer des traitements audio personnalisés à l'aide des `AudioWorklet` et de générer un rendu audio sans lecture en temps réel à l'aide d'un `OfflineAudioContext`. Strudel exploite notamment cette dernière fonctionnalité pour permettre l'exportation d'une composition sous forme de fichier WAV.

La combinaison de Strudel, de SuperDough et de la Web Audio API permet ainsi de transformer des instructions musicales de haut niveau en signaux audio directement dans le navigateur, sans nécessiter l'installation d'un logiciel de production musicale externe.

**Pour en apprendre davantage :**

- [MDN — Web Audio API](https://developer.mozilla.org/fr/docs/Web/API/Web_Audio_API)
- [MDN — Using the Web Audio API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Audio_API/Using_Web_Audio_API)
- [Code source de SuperDough — AudioContext](https://codeberg.org/uzu/strudel/src/branch/main/packages/superdough/audioContext.mjs)
- [Code source de SuperDough — Node Pools](https://codeberg.org/uzu/strudel/src/branch/main/packages/superdough/nodePools.mjs)
- [Code source de Strudel — WebAudio](https://codeberg.org/uzu/strudel/src/branch/main/packages/webaudio/webaudio.mjs)

## 3. Syntaxe et manipulation des patterns

### 3.1. La mini-notation

La mini-notation est un langage compact, placé entre guillemets, qui permet de décrire des rythmes avec très peu de texte.

| Symbole | Effet | Exemple |
|---|---|---|
| espace | Place les événements en séquence dans un cycle. | `"bd sd"` |
| `~` | Ajoute un silence. | `"bd ~"` |
| `[ ]` | Regroupe des événements dans un même espace de temps. | `"bd [hh hh]"` |
| `,` | Joue plusieurs séquences simultanément. | `"bd sd, hh*4"` |
| `< >` | Alterne les valeurs d'un cycle à l'autre. | `"<sd cp>"` |
| `*` | Accélère ou répète un élément. | `"hh*4"` |
| `/` | Ralentit un élément sur plusieurs cycles. | `"[c3 e3]/2"` |
| `@` | Allonge la durée relative d'un événement. | `"c3@3 e3"` |
| `!` | Duplique un événement dans la séquence. | `"bd!3 sd"` |
| `?` | Retire aléatoirement des événements. | `"hh*8?"` |
| `( )` | Crée un rythme euclidien. | `"bd(3,8)"` |

Prenons par exemple un rythme contenant un silence et un regroupement :

<strudel-editor>
<!--
s("bd ~ sd [hh hh]")
-->
</strudel-editor>

La virgule et les chevrons permettent quant à eux de superposer des séquences et de les faire varier d'un cycle à l'autre :

<strudel-editor>
<!--
s("bd <sd cp> bd sd, hh*8")
-->
</strudel-editor>

Finalement, un rythme euclidien répartit un nombre d'événements le plus uniformément possible sur un nombre de pas. Ici, trois coups de grosse caisse sont répartis sur huit pas :

<strudel-editor>
<!--
s("bd(3,8), hh*4")
-->
</strudel-editor>

**Pour s'exercer :**

- [Exercice 1 — Premier pattern](../atelier_live_coding/#exercice-1---premier-pattern)
- [Exercice 2 — Création d'un rythme](../atelier_live_coding/#exercice-2---création-dun-rythme)

### 3.2. Les principales fonctions de Strudel

En plus de la mini-notation, Strudel met à la disposition de l'utilisateur des fonctions qui peuvent être enchaînées à l'aide d'un point.

#### Produire des sons et des notes

La fonction `s()`, ou `sound()`, permet de choisir des sons, alors que `note()` permet de jouer des notes. La fonction `n()`, combinée à `scale()`, permet de choisir des notes à partir de leur position dans une gamme.

<strudel-editor>
<!--
n("0 2 4 6").scale("C:minor").s("piano")
-->
</strudel-editor>

#### Transformer le temps

La fonction `fast()` accélère un pattern, `slow()` le ralentit et `rev()` inverse l'ordre de ses événements.

<strudel-editor>
<!--
note("c3 e3 g3 b3").s("triangle").rev().fast(2)
-->
</strudel-editor>

#### Superposer des patterns

La fonction `stack()` permet de jouer plusieurs patterns en même temps, chacun pouvant posséder ses propres effets.

<strudel-editor>
<!--
stack(
  s("bd sd"),
  s("hh*8").gain(0.4),
  note("c2 ~ g1 ~").s("gm_acoustic_bass")
)
-->
</strudel-editor>

**Pour s'exercer :** 

- [Exercice 3 — Création d'une basse](../atelier_live_coding/#exercice-3---création-dune-basse)
- [Exercice 4 — Création d'une mélodie](../atelier_live_coding/#exercice-4---création-dune-mélodie)

#### Ajouter des effets audio

| Fonction | Effet |
|---|---|
| `gain()` | Modifie le volume. |
| `lpf()` | Applique un filtre passe-bas. |
| `room()` | Ajoute de la réverbération. |
| `delay()` | Ajoute un écho. |
| `pan()` | Positionne le son de gauche (0) à droite (1). |

<strudel-editor>
<!--
note("c3 e3 g3 e3")
  .s("sawtooth")
  .lpf("400 2000")
  .room(0.5)
  .delay(0.25)
  .gain(0.7)
-->
</strudel-editor>

**Pour s'exercer :**

- [Exercice 5 — Effets audio](../atelier_live_coding/#exercice-5---effets-audio)
- [Exercice 6 — Composition musicale complète](../atelier_live_coding/#exercice-6---composition-musicale-complète)

### 3.3. Ressources pour approfondir

- [Strudel — Mini-notation](https://strudel.cc/learn/mini-notation) : présentation complète des symboles.
- [Strudel — First Effects](https://strudel.cc/workshop/first-effects) : introduction aux effets.
- [Strudel — Pattern Effects](https://strudel.cc/workshop/pattern-effects) : transformations de patterns.
- [Strudel — Audio Effects](https://strudel.cc/learn/effects) : référence des effets audio.
- [Strudel — Workshop Recap](https://strudel.cc/workshop/recap) : aide-mémoire des notions de base.

## 4. Intégration audiovisuelle avec Hydra

### 4.1. Présentation et fonctionnement technique

Hydra est un environnement de live coding visuel accessible directement à partir d'un navigateur Web. Créé par Olivia Jack, ce synthétiseur vidéo libre et gratuit permet à l'utilisateur d'écrire du code et de modifier des compositions visuelles en temps réel. Il s'adresse autant aux débutants qu'aux personnes plus expérimentées.

Le code de Hydra est écrit en JavaScript et les visuels sont calculés à l'aide de WebGL, une technologie permettant d'utiliser la carte graphique à partir du navigateur. Sa syntaxe s'inspire notamment des synthétiseurs modulaires analogiques. Plutôt que de relier des modules à l'aide de câbles, l'utilisateur enchaîne des fonctions afin de construire son image.

Prenons par exemple l'expression suivante :

```javascript
osc(10, 0.1, 1)
  .rotate(0.5)
  .color(1, 0.2, 0.5)
  .out()
```

Cette chaîne d'instructions peut être divisée en trois grandes étapes :

1. **Génération d'une source :** la fonction `osc()` produit un motif composé d'ondes. D'autres sources, comme `shape()` ou `noise()`, permettent respectivement de générer des formes et du bruit.
2. **Transformation de la source :** les fonctions `rotate()` et `color()` permettent ici de faire pivoter le motif et de modifier ses couleurs. Il est également possible de combiner plusieurs sources à l'aide de fonctions comme `blend()` ou `modulate()`.
3. **Affichage du résultat :** la fonction `out()` envoie le résultat vers une sortie afin qu'il soit affiché à l'écran.

Hydra possède également quatre tampons de sortie, nommés `o0` à `o3`, qui peuvent contenir des visuels différents et être mélangés entre eux.

Nous allons maintenant nous intéresser à la manière dont Hydra peut être utilisé avec Strudel afin de réaliser une création audiovisuelle.

**Pour en apprendre davantage :**

- [Documentation officielle de Hydra](https://hydra.ojack.xyz/docs)
- [Olivia Jack — Video synth basics](https://ojack.xyz/hydra-blog/docs/learning/video-synth-basics/)

### 4.2. Intégration et synchronisation avec Strudel

Strudel permet à l'utilisateur d'écrire du code Hydra dans le même éditeur que sa composition musicale. Pour ce faire, il doit d'abord initialiser Hydra au début de son code :

```javascript
await initHydra()
```

Cette instruction permet de charger le moteur de Hydra et de créer dans la page un canevas (`canvas`) sur lequel les visuels seront dessinés. La musique et les images sont donc produites par deux moteurs distincts, soit SuperDough pour le son et Hydra pour les visuels.

**La fonction `H()`**

Afin de synchroniser les visuels avec la musique, Strudel met à la disposition de l'utilisateur la fonction `H()`. Celle-ci permet d'utiliser un pattern comme paramètre d'un visuel. Pendant l'animation, le pattern est interrogé à la position actuelle dans le cycle, et la valeur obtenue est transmise à Hydra. Ce fonctionnement rejoint le principe d'interrogation des patterns abordé à la section 2.3.

Prenons par exemple le code suivant :

```javascript
await initHydra()

let cotes = "3 4 5 6"

shape(H(cotes), 0.4, 0.01).out()

s("bd sd hh sd")
```

Dans cet exemple, le nombre de côtés de la forme change quatre fois par cycle, au même rythme que les quatre événements sonores.

**La réaction au son**

L'option `detectAudio` permet également de faire réagir les visuels à l'audio capté par le microphone à l'aide de `a.fft` :

```javascript
await initHydra({ detectAudio: true })

osc(10, 0.1, 1)
  .modulate(noise(3), () => a.fft[0] * 0.5)
  .out()

s("bd*4")
```

Contrairement à la fonction `H()`, qui se base sur le pattern, cette méthode dépend du son réellement perçu par le microphone. Le bruit ambiant peut donc lui aussi avoir une influence sur les visuels.

**Les visualisations de Strudel**

Finalement, l'option `feedStrudel` permet d'envoyer les visualisations produites par Strudel, comme un *piano roll*, vers la source `s0` de Hydra. L'utilisateur peut alors les transformer comme n'importe quelle autre image.

**Pour en savoir plus :**

- [Strudel — Using Hydra inside Strudel](https://strudel.cc/learn/hydra/)

## 5. Références

### Article scientifique

- [Roos, F. et McLean, A. (2023). Strudel: Live Coding Patterns on the Web](https://zenodo.org/records/7842142)

### Documentation officielle de Strudel

- [Site officiel et REPL de Strudel](https://strudel.cc/)
- [Manuel technique — REPL](https://strudel.cc/technical-manual/repl/)
- [Mini-notation](https://strudel.cc/learn/mini-notation/)
- [Effets audio](https://strudel.cc/learn/effects/)
- [Atelier officiel de Strudel](https://strudel.cc/workshop/getting-started/)
- [Intégration de Hydra dans Strudel](https://strudel.cc/learn/hydra/)

### Code source et bibliothèques

- [Dépôt officiel de Strudel — Codeberg](https://codeberg.org/uzu/strudel)
- [Strudel — Transpiler](https://codeberg.org/uzu/strudel/src/branch/main/packages/transpiler)
- [Strudel — Core](https://codeberg.org/uzu/strudel/src/branch/main/packages/core)
- [Strudel — WebAudio](https://codeberg.org/uzu/strudel/src/branch/main/packages/webaudio)
- [SuperDough — Code source](https://codeberg.org/uzu/strudel/src/branch/main/packages/superdough)
- [SuperDough — Documentation NPM](https://www.npmjs.com/package/superdough)
- [Documentation officielle de Peggy](https://peggyjs.org/)
- [Documentation officielle de Fraction.js](https://github.com/infusion/Fraction.js)

### Technologies Web

- [MDN — Web Audio API](https://developer.mozilla.org/fr/docs/Web/API/Web_Audio_API)
- [MDN — Using the Web Audio API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Audio_API/Using_Web_Audio_API)
- [Documentation officielle de Hydra](https://hydra.ojack.xyz/docs/)
- [Olivia Jack — Video synth basics](https://ojack.xyz/hydra-blog/docs/learning/video-synth-basics/)

### Histoire et communauté du live coding

- [The Live Coding Book](https://livecodingbook.toplap.org/book/)
- [TOPLAP — Site officiel](https://toplap.org/)
- [TOPLAP — Manifeste officiel (2004)](https://toplap.org/wiki/Read_me_paper.html)
- [Algorave — Site officiel](https://algorave.com/)
- [TidalCycles — Site officiel](https://tidalcycles.org/)
- [Alex McLean — Tidal History](https://tidalcycles.org/docs/around_tidal/tidal_history)
- [SuperCollider — Site officiel](https://supercollider.github.io/)
- [Sonic Pi — Site officiel](https://sonic-pi.net/)
- [Raspberry Pi Foundation — Sonic Pi: a free music and computing resource](https://www.raspberrypi.org/blog/sonic-pi-free-music-and-computing-resource)
