+++
title = "Notes de cours"
weight = 2
+++

Strudel est un environnement de _live coding_ musical qui s'exécute directement dans le navigateur. On y écrit de petits programmes qui décrivent des rythmes, des hauteurs et des timbres, puis on les évalue pour entendre le résultat. Le code est l'instrument : on le modifie pendant que la musique joue, sans arrêter la lecture ni recharger la page.

Strudel reprend le langage de motifs de [Tidal Cycles](https://tidalcycles.org/docs/), le porte en JavaScript et l'exécute avec les API Web Audio du navigateur. Ces notes expliquent le modèle qui sous-tend l'outil, la syntaxe de base, le trajet du code jusqu'au son, l'écosystème et les limites. Elles s'adressent à des étudiantes et étudiants de cinquième session en informatique : la programmation et le terminal sont acquis, mais ni la théorie musicale ni le live coding ne sont supposés connus.

## Le live coding

Le _live coding_ est une pratique de performance où le programmeur écrit et modifie le code devant le public. En musique, le code tient lieu de partition et d'instrument : les motifs sont écrits, transformés et combinés en direct, et le résultat sonore est immédiat. L'erreur fait partie du spectacle ; le silence, le rythme qui déraille et la correction en public sont des moments de la performance.

Le collectif TOPLAP a formalisé cette pratique en 2004 dans un manifeste dont la formule la plus connue est « Show us your screens » : le code et l'écran doivent rester visibles, car la fabrication est aussi intéressante que le résultat. Le terme _algorave_ désigne les soirées où des artistes font du live coding de musique électronique, souvent de la techno ou de la house, devant un public qui danse.

## D'où vient Strudel

Strudel descend de [Tidal Cycles](https://tidalcycles.org/docs/), un langage de motifs écrit en Haskell par Alex McLean. Tidal décrit les rythmes avec une mini-notation compacte et les transforme par des fonctions ; le son est produit par SuperDirt, un moteur audio construit sur SuperCollider.

Le portage JavaScript a commencé en 2022 sous l'impulsion d'Alex McLean, que Felix Roos a rejoint rapidement. Strudel reprend le modèle de Tidal, mais remplace SuperCollider par un moteur Web Audio, `superdough`, et fait du navigateur l'environnement d'exécution. Les travaux ont été présentés à l'International Conference on Live Coding en 2023.

Il faut distinguer Strudel de deux voisins. [Sonic Pi](https://sonic-pi.net/) est un environnement de live coding en Ruby, distribué comme application de bureau avec son propre moteur de synthèse. Un DAW (Ableton Live, Logic, Ardour) organise le son sur une ligne de temps, avec des pistes, des régions et des plugiciels. Strudel n'est ni l'un ni l'autre : c'est un langage de motifs dans un éditeur web, sans ligne de temps graphique ni console de mixage traditionnelle.

## Le temps dans Strudel

Un motif est une fonction du temps. On ne lui demande pas « joue ceci », mais « quels événements se produisent entre les secondes 12 et 12,5 ? ». Le motif renvoie une liste d'événements, appelés _haps_ dans Strudel, chacun avec un intervalle de temps et une valeur.

Le temps est découpé en **cycles**. Par défaut, un cycle dure deux secondes, soit 30 cycles par minute. La commande `setcpm` règle cette durée : `setcpm(30)` correspond au réglage par défaut et, si un cycle vaut quatre temps, à 120 battements par minute. Un cycle est une unité relative, pas une mesure du solfège.

```javascript
setcpm(30);
s("bd sd hh sd");
```

Le REPL ne rejoue pas le morceau depuis le début lorsqu'on évalue du code. Il remplace le motif actif par le nouveau, sans réinitialiser l'horloge. C'est ce qui permet de modifier une couche pendant que les autres continuent.

Sous le capot, l'ordonnanceur interroge le motif à intervalle fixe : toutes les 50 ms, il lui demande les événements de l'intervalle suivant. La requête est pure — `motif.queryArc(début, fin)` renvoie les haps de l'intervalle —, ce qui signifie qu'on peut changer l'intervalle de requête sans changer la musique produite. La latence minimale est de 100 ms, ce qui donne une latence perçue entre 50 et 150 ms selon la machine et le navigateur.

```javascript
const motif = s("bd sd");
motif.queryArc(0, 1); // les événements du premier cycle
```

> [!info] Pourquoi une fonction du temps ?
> Parce que le motif n'est pas un fichier audio ni une suite d'échantillons déjà programmés : c'est une description. On peut l'interroger pour n'importe quel intervalle, la transformer, la superposer ou la décaler sans réécrire le son. C'est cette propriété qui rend les transformations composables.

## La mini-notation

La mini-notation est un petit langage contenu dans une chaîne de caractères. Elle décrit la structure rythmique et, parfois, les hauteurs. Le REPL la transpile en appels de fonctions : `note("c3 [e3 g3]*2")` devient une suite de constructions de motifs.

| Symbole    | Sens                   | Exemple              |
| ---------- | ---------------------- | -------------------- |
| espace     | séquence dans le cycle | `s("bd sd hh")`      |
| `~` ou `-` | silence                | `s("bd ~ sd")`       |
| `[ ]`      | sous-séquence          | `s("bd [hh hh] sd")` |
| `*`        | répéter et accélérer   | `s("bd*4")`          |
| `/`        | ralentir               | `s("[bd sd]/2")`     |
| `< >`      | une valeur par cycle   | `s("<bd sd>")`       |
| `@`        | allonger               | `s("bd@3 sd")`       |
| `!`        | répéter sans accélérer | `s("bd!3 sd")`       |
| `,`        | jouer en parallèle     | `s("bd*4, hh*8")`    |

Un exemple complet, sur un cycle de quatre temps :

```javascript
s("bd*4, ~ sd ~ sd, hh*8, ~ ~ ~ [ht mt lt]");
```

La première couche joue quatre grosses caisses, la deuxième la caisse claire sur les temps 2 et 4, la troisième huit charleys, la dernière un fill de trois toms. Les espaces séparent les événements, les virgules superposent des couches, les crochets groupent une sous-séquence.

Les durées sont relatives au cycle, pas absolues. `bd*4` divise le cycle en quatre et accélère donc les frappes ; `bd@4` garde une frappe et l'allonge sur tout le cycle ; `bd!4` répète la frappe quatre fois sans accélérer le motif global. C'est une distinction importante : `*` change la vitesse, `!` ne la change pas.

{{% expand title="Récapitulatif de la mini-notation" %}}

Le tableau ci-dessus couvre l'essentiel. La documentation officielle ajoute les sous-sous-séquences, les numéros d'échantillon et d'autres formes de répétition. On apprend les symboles en écoutant.

{{% /expand %}}

## Les motifs comme fonctions

Un motif est une valeur immuable. Les transformations ne modifient pas le son déjà émis : elles renvoient un nouveau motif, que l'on peut enchaîner par des appels de méthodes. Cette composition est le cœur du langage.

```javascript
s("bd*4").fast(2); // accélère tout le motif
s("bd*4").ply(2); // répète chaque événement
s("bd sd").rev(); // inverse l'ordre
s("bd sd").slow(2); // ralentit le motif
s("hh*8").jux(rev); // applique rev à la copie de droite
s("bd*4").euclid(3, 8); // trois frappes réparties sur huit pas
s("hh*8").degradeBy(0.5); // retire aléatoirement la moitié des frappes
s("cp*8").mask("1 0 1 1"); // active ou coupe selon un motif de 0 et de 1
s("bd sd, hh*4").off(1 / 8, (x) => x.speed(2)); // copie, décale et transforme
```

`fast` accélère le motif entier, `ply` répète chaque événement, `rev` inverse l'ordre. `jux` duplique en stéréo et transforme la copie de droite. `off` copie, décale et transforme. `euclid(k, n)` répartit k frappes sur n pas de façon déterministe ; `degradeBy` et `sometimesBy` sont aléatoires ; `mask` laisse passer ou coupe selon un motif de 0 et de 1.

Pour superposer des couches, on utilise des étiquettes `$:`. Chaque ligne étiquetée devient une couche indépendante, que l'on peut couper temporairement en préfixant l'étiquette d'un souligné.

```javascript
$: s("bd*4").bank("RolandTR909");
$: s("~ sd ~ sd").bank("RolandTR909");
$: s("hh*8").bank("RolandTR909").gain(0.5);
_$: s("cp*4").bank("RolandTR909");
```

`$:` est équivalent à `stack` pour la mise en parallèle. Pour structurer un morceau, `arrange` prend des paires (durée, motif) et les enchaîne :

```javascript
const a = s("bd*4").bank("RolandTR909");
const b = s("bd*4, hh*8").bank("RolandTR909");
$: arrange([4, a], [4, b]);
```

## Le son

Jusqu'ici, les exemples décrivent des événements ; il faut encore leur donner un timbre. Strudel sépare les deux : les paramètres de contrôle (`s`, `note`, `n`) produisent les valeurs, et le moteur audio `superdough` les transforme en son.

`s("bd sd hh")` choisit des échantillons par leur nom. `bank` sélectionne une banque de batterie complète ; `n` choisit un numéro d'échantillon dans une série. `note` fixe une hauteur absolue, tandis que `n` suivi de `scale` exprime un degré dans une gamme.

```javascript
s("bd sd hh sd").bank("RolandTR909");
note("c2 eb2 g2 bb2").s("sawtooth").lpf(600);
n("0 2 4 6").scale("C:minor").s("piano");
```

Les effets se chaînent comme les transformations : `gain` ajuste le volume, `room` ajoute de la réverbération, `delay` un écho, `pan` place le son dans l'espace stéréo, `lpf` ouvre ou ferme un filtre passe-bas. Ce sont des **paramètres de contrôle** : ils modifient la valeur de chaque événement, pas le motif. `vowel` donne une couleur de voyelle, `speed` change la vitesse de lecture d'un échantillon.

`superdough` gère les échantillons, les synthés, les effets et certaines opérations granulaires. Les banques par défaut sont chargées à la demande depuis GitHub : la première lecture d'un son peut donc être incomplète, le temps que l'échantillon arrive. Le site officiel propose aussi un mode hors-ligne (PWA).

## L'architecture

Le trajet du code jusqu'au son comporte quatre étapes.

![Architecture de Strudel, du code jusqu'au son](../architecture.png)

1. **Édition et transpilation.** Le code JavaScript est transformé en arbre syntaxique avec `acorn`, puis régénéré avec `escodegen`. Les chaînes de mini-notation sont enveloppées dans `m(...)`, avec leur emplacement source pour le surlignage.
2. **Analyse de la mini-notation.** Un analyseur PEG (projet `krill`, via `peggy`) transforme la chaîne en arbre, puis en appels de fonctions qui construisent un motif.
3. **Ordonnancement.** L'ordonnanceur interroge le motif toutes les 50 ms avec `queryArc` ; chaque hap est déclenché par la sortie, avec une latence minimale de 100 ms.
4. **Sortie.** Web Audio par défaut : `superdough` crée les nœuds, charge les échantillons et applique les effets. MIDI, OSC et SuperDirt sont aussi documentés.

### Ordonnancement en détail

L'ordonnanceur est la pièce qui transforme un motif (une fonction du temps) en événements datés en secondes, remis à la sortie audio. Il vit dans `@strudel/core` (`cyclist.mjs`, `zyklus.mjs`, `neocyclist.mjs`) ; les motifs et leurs événements viennent de `@strudel/pattern`.

#### Deux temps : cycles et secondes

Le motif manipule un temps musical abstrait, découpé en cycles et représenté par des nombres rationnels (`Fraction`). Un instant s'écrit donc exactement `1/3` ou `5/6`, sans flottant : `slow(3)` ou `fast(5)` retombent sur la même grille après quelques cycles, ce qui ne serait pas garanti avec des secondes flottantes.

L'horloge audio, elle, compte en secondes (`AudioContext.currentTime`). Le tempo, exprimé en cycles par seconde (`cps`), fait la conversion : `cps = cpm / 60`. Par défaut `cps = 0,5`, soit 30 cycles par minute ; `setcpm(30)` appelle `scheduler.setCps(30 / 60)`, et `setcpm(120 / 4)` redonne le même réglage.

Un **hap** est un événement daté. Il porte :

| Champ     | Rôle                                                                     |
| --------- | ------------------------------------------------------------------------ |
| `whole`   | intervalle complet visé par le motif (début et fin en cycles rationnels) |
| `part`    | portion de cet intervalle qui tombe dans la fenêtre interrogée           |
| `value`   | paramètres de contrôle (`s`, `note`, `gain`…)                            |
| `context` | métadonnées, dont l'emplacement dans le source                           |

Un hap a un _onset_ (`hasOnset()`) quand `part.begin` égale `whole.begin`. L'ordonnanceur ne déclenche que les onsets : la portion d'un événement long qui déborde dans la fenêtre suivante n'est pas rejouée.

`pattern.queryArc(begin, end)` demande au motif les haps dont l'intervalle touche `[begin, end)`. La requête est **pure** : mêmes bornes, mêmes haps, sans état caché. Deux conséquences : on peut interroger le motif sur un intervalle arbitraire sans changer la musique, et on peut rejouer exactement la même requête plus tard, par exemple pour l'export hors ligne.

```javascript
const motif = s("bd sd");
motif.queryArc(0, 1); // les événements du premier cycle
```

#### La boucle : regarder en avant, interroger par tranches

L'ordonnanceur s'appelle `Cyclist` (une instance) ou `NeoCyclist` (plusieurs instances synchronisées). Autour de lui, `createClock` (`zyklus.mjs`) fournit une horloge à avance (_lookahead_) : au lieu de déclencher chaque note à l'instant où elle tombe, elle réveille l'ordonnanceur régulièrement et lui fait préparer l'avenir.

Les valeurs par défaut, dans le source :

| Paramètre                         | Valeur | Rôle                                             |
| --------------------------------- | ------ | ------------------------------------------------ |
| tranche (`duration`)              | 50 ms  | portion de temps que couvre une requête          |
| période de l'horloge (`interval`) | 100 ms | fréquence des réveils `setInterval`              |
| recouvrement (`overlap`)          | 100 ms | marge d'avance : fenêtre de 200 ms               |
| `latency` du Cyclist              | 100 ms | avance ajoutée à chaque instant de déclenchement |
| `minLatency` de l'horloge         | 10 ms  | décalage du premier tick                         |

À chaque tick de l'horloge, `Cyclist` calcule la fin de sa tranche en cycles (`end = begin + duration * cps`), appelle `queryArc(begin, end)`, garde les haps qui ont un onset et les trie par début. Pour chacun, il convertit l'instant musical en seconde absolue à partir d'un repère, puis appelle la sortie avec l'avance de 100 ms.

Version simplifiée du cœur (`packages/core/cyclist.mjs`) :

```javascript
const haps = pattern
  .queryArc(begin, end, { _cps: cps })
  .filter((hap) => hap.hasOnset())
  .sort((a, b) => a.part.begin.sub(b.part.begin));

for (const hap of haps) {
  const target =
    (hap.part.begin - checkpoint.cycles) / cps + checkpoint.seconds;
  onSchedule(hap, target + latency, cps); // ici latency = 0,1 s
}
```

Le repère (`checkpoint`) est une paire `{ cycles, seconds }` : le nombre de cycles et le temps réel au moment où le tempo courant a été fixé. C'est lui qui permet de convertir exactement un instant en cycles vers une seconde, même après plusieurs changements de tempo.

Pourquoi ce détour plutôt qu'un `setTimeout` par note ? Les minuteries JavaScript ne sont pas fiables à la milliseconde, et la boucle d'événements peut être occupée. En planifiant à l'avance, on donne au moteur audio des instants exacts : si le fil principal a 80 ms de retard, la note part quand même à l'heure, car elle a déjà été confiée à Web Audio. Si le retard dépasse l'avance, la requête est abandonnée (`skip query: too late`).

Latence perçue : une modification du code est prise en compte au tick suivant, donc dans la tranche courante (jusqu'à 50 ms), puis l'événement est déclenché avec l'avance de 100 ms. Le manuel en conclut une latence de 50 à 150 ms — suffisant pour jouer, trop pour un instrument précis.

#### Quand le tempo ou le code change

Le tempo est global. `setcpm` appelle `setCps` sur l'ordonnanceur ; si la valeur change, le compteur de tranches est remis à zéro et un nouveau checkpoint est créé au tick suivant : les ticks suivants sont calculés avec le nouveau `cps` sans réinitialiser la phase audio.

Un changement de code est encore plus simple. L'évaluation produit un **nouveau motif**, remplace `scheduler.pattern` et laisse l'horloge tourner. Au tick suivant, `queryArc` porte sur le nouveau motif ; les événements déjà planifiés dans la fenêtre d'avance ne sont pas rappelés, ce qui explique qu'une modification s'entende en quelques dizaines de millisecondes sans coupure. `scheduler.now()` interpole entre deux ticks pour l'affichage et les visuels.

Cas particulier : un hap dont la valeur porte une propriété `cps` (changement de tempo interne au motif) modifie le tempo en plein tick. Comme tous les haps d'une tranche ont été demandés avec l'ancien tempo, `Cyclist` recalcule la fin de la fenêtre avec le nouveau tempo et réinterroge le reste : il interroge plus loin si le motif accélère, et reporte les haps hors fenêtre au tick suivant s'il ralentit.

#### De l'onset au son

La sortie Web Audio est une fonction de trois arguments (simplifiée) :

```javascript
export const webaudioOutput = (hap, t, cps) => {
  const hapDuration = hap.duration / cps; // cycles -> secondes
  return superdough(hap.value, t, hapDuration, cps, hap.whole?.begin.valueOf());
};
```

`hap.duration` est exprimé en cycles (et raccourci par `clip` s'il est présent) ; `t` est une date dans l'axe du temps de l'`AudioContext`. `superdough` crée alors les nœuds audio et les programme à cette date. Les haps arrivent dans l'ordre chronologique, exigence de certains contrôles qui dépendent de l'état du graphe audio (`cut`).

Le même mécanisme sert d'autres sorties : MIDI, OSC vers SuperDirt, Csound, MQTT, ou une fonction `onSchedule` personnalisée. Pour l'export WAV, le même motif est interrogé hors ligne dans un `OfflineAudioContext`, par blocs, avec `suspend` pour ne pas construire tout le graphe d'un coup.

#### Une instance ou plusieurs

|           | `Cyclist`                           | `NeoCyclist`                                                                   |
| --------- | ----------------------------------- | ------------------------------------------------------------------------------ |
| Usage     | une seule instance Strudel          | plusieurs instances dans le même navigateur                                    |
| Horloge   | `createClock` dans le fil principal | `SharedWorker` (`clockworker.js`)                                              |
| Diffusion | directe                             | `BroadcastChannel` `strudeltick`                                               |
| Dérive    | dépend de l'horloge de la page      | corrigée par un lissage entre l'horloge du worker et celle de l'`AudioContext` |

`NeoCyclist` est choisi quand l'option `sync` est active et que `SharedWorker` existe ; ce n'est pas le cas sur Chrome mobile, qui retombe sur `Cyclist`. Son horloge découpe le temps par tranches de 100 ms. C'est ce mode qui permet à plusieurs onglets ou cadres de même origine de jouer le même motif au même instant.

### Les paquets

Strudel est distribué en paquets npm : `@strudel/core` (le langage et les motifs), `@strudel/repl` (l'éditeur web et son bundle), `@strudel/web` (l'intégration), `@strudel/hydra` (les visuels). Le REPL est donc à la fois un site de référence et une bibliothèque embarquable.

## Le REPL et l'intégration dans un projet

Le site [strudel.cc](https://strudel.cc/) est le REPL de référence : éditeur, référence des fonctions, gestion des sons et export. Le même éditeur peut être embarqué dans une page avec l'élément `<strudel-editor>` et le paquet `@strudel/repl`.

![Le REPL Strudel servi localement dans le conteneur de l'atelier](../atelier/repl.png)

```html
<strudel-editor> setcpm(30) s("bd*4") </strudel-editor>
<script src="strudel-repl.js"></script>
```

L'intégration locale rend le REPL disponible hors du site et permet d'épingler une version. Elle a aussi une conséquence juridique, traitée ci-dessous. L'atelier en montre une version complète avec un Dockerfile qui sert `@strudel/repl` 1.4.0.

## Écosystème et licence

Le dépôt principal est sur [Codeberg](https://codeberg.org/uzu/strudel). L'ancien dépôt GitHub `tidalcycles/strudel` a été déplacé ; il ne contient plus qu'un renvoi. À la date de la veille (8 décembre 2026), Codeberg affichait 1.2.4, alors que npm publiait `@strudel/repl` 1.4.0 et `@strudel/core` 1.3.0 : vérifiez la source avant de citer une version.

La communauté se retrouve sur le Discord, le blog et `warm.strudel.cc` ; des tutoriels sont publiés sur YouTube, notamment par Switch Angel. Le financement passe par OpenCollective.

Strudel est distribué sous **AGPL-3.0**, une licence copyleft qui couvre aussi l'usage réseau : déployer une version modifiée du REPL accessible au public oblige à rendre le code source disponible. L'usage du REPL officiel non modifié ne vous oblige pas à publier votre propre code. Avant de déployer un REPL maison, lisez « Using Strudel in your Project ».

## Cas d'utilisation

**Performance et algorave.** Strudel est conçu pour la scène : on projette l'écran, on écrit le morceau en direct et on le transforme pendant que le public danse. La contrainte du navigateur est un avantage pour les ateliers et les installations éphémères.

**Enseignement.** Le lien entre code et son est immédiat : un support concret pour parler de fonctions, de composition, de temps et d'algorithmes, sans installer de chaîne audio.

**Composition et esquisse.** Un musicien peut esquisser une idée en quelques lignes, l'exporter ou la rejouer ailleurs. Strudel n'est pas un studio, mais il excelle pour tester une idée.

**Visuels et recherche.** `@strudel/hydra` relie les motifs à Hydra, un environnement de visuels live coding. Le modèle intéresse aussi la recherche sur les langages et la représentation musicale.

## Limites

La latence se situe entre 50 et 150 ms : l'ordonnanceur interroge toutes les 50 ms et la latence minimale est de 100 ms. C'est acceptable pour jouer, insuffisant pour un jeu instrumental précis ou une synchronisation stricte.

Strudel dépend du navigateur et de Web Audio : les onglets en arrière-plan peuvent être ralentis, l'audio exige une interaction et le comportement varie d'un navigateur à l'autre. Les échantillons par défaut viennent du réseau.

Ce n'est pas un DAW : pas de ligne de temps multipiste, de montage, de plugiciels ni d'édition MIDI détaillée. C'est un instrument de performance et d'esquisse. La mini-notation demande un temps d'apprentissage, la documentation est surtout en anglais, et la dispersion des versions entre Codeberg et npm oblige à vérifier ce que l'on installe.

## Conclusion

Strudel tient en une idée forte : un motif est une fonction du temps. La mini-notation la rend lisible, les transformations la rendent composable, le navigateur la rend accessible. L'ordonnanceur, `superdough` et les sorties Web Audio, MIDI et OSC transforment cette description en son.

Pour continuer, ouvrez [strudel.cc](https://strudel.cc/), évaluez `setcpm(30)` puis `s("bd*4, hh*8")`, et modifiez le motif pendant qu'il joue. L'atelier du projet propose six parties et un corrigé.

## Sources

- Strudel — site officiel : https://strudel.cc/
- Atelier officiel (Getting Started) : https://strudel.cc/workshop/getting-started/
- Récapitulatif de l'atelier : https://strudel.cc/workshop/recap/
- Manuel technique, page REPL : https://strudel.cc/technical-manual/repl/
- Ordonnanceur (source : `cyclist.mjs`, `zyklus.mjs`, `neocyclist.mjs`, `clockworker.js`) : https://codeberg.org/uzu/strudel/src/branch/main/packages/core
- Motifs et événements (source : `pattern.mjs`, `hap.mjs`, `timespan.mjs`) : https://codeberg.org/uzu/strudel/src/branch/main/packages/pattern
- Sortie Web Audio (source) : https://codeberg.org/uzu/strudel/src/branch/main/packages/webaudio/webaudio.mjs
- Échantillons : https://strudel.cc/learn/samples/
- FAQ : https://strudel.cc/learn/faq/
- Utiliser Strudel dans un projet : https://strudel.cc/technical-manual/project-start/
- Dépôt Codeberg : https://codeberg.org/uzu/strudel
- Versions : https://codeberg.org/uzu/strudel/releases
- npm `@strudel/core` : https://www.npmjs.com/package/@strudel/core
- npm `@strudel/repl` : https://www.npmjs.com/package/@strudel/repl
- Tidal Cycles : https://tidalcycles.org/docs/
- Sonic Pi : https://sonic-pi.net/
- Article ICLC 2023 : https://doi.org/10.5281/zenodo.7842142
- awesome-livecoding (TOPLAP) : https://codeberg.org/toplap/awesome-livecoding/
- Hackaday, 16 octobre 2025 : https://hackaday.com/2025/10/16/live-coding-techno-with-strudel/
