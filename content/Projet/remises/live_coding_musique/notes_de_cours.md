+++
title = "Notes de cours"
weight = 2
[params]
  author = 'Anne-Sophie Kauffmann'
+++

## Introduction

### Qu’est-ce que le live coding?

Le live coding (aussi appelé « programmation à la volée », « programmation juste-à-temps » ou « programmation conversationnelle ») est une forme d’art et une technique de créativité centrée sur l’écriture de code source et de l’utilisation de la programmation interactive de façon dite « improvisée ». 

### Pourquoi s’y intéresser quand on est développeur?

Le live coding est une méthode d’apprentissage où l’écriture et l’exécution du code se fait en temps réel qui a pris de l’ampleur dans les sciences, la technologie, l'ingénierie et les mathématiques, mais plus particulièrement en informatique. C’est une méthode d’apprentissage actif qui met de l’avant la résolution de problème, le débogage et le développement de pratiques itératives (élaborer, tester et perfectionner des projets) pour les étudiants. 

Il a un fort impact sur l’apprentissage actif, car il permet d’observer le processus et pas seulement le résultat, particulièrement pour le débogage qui est souvent un volet moins maîtriser. Des études démontrent que le live coding :
- Favorise l’engagement des étudiants, permettant d’influencer leur participation aux séances.
- Soutient les processus de réflexion comme la résolution de problèmes et de raisonnement grâce à la visualisation d’élément lors de l’écriture du code.
- Offre des rétroactions immédiates, permettant l’adaptation des explications des enseignants (enseignement dynamique). 

Le live coding, étant une méthode d’enseignement active, démontre qu’il y a amélioration des performances et de la rétention de l’information comparativement aux méthodes d’enseignement passives.

Le niveau d’efficacité n’est pas chose de constant lors de méthodes d’apprentissage de live coding, les études suggèrent que :
- Les personnes qui apprennent de façon active et visuelle sont ceux qui en bénéficie le plus
- Tandis que ceux qui apprennent par réflexion peuvent avoir de la difficulté à suivre son rythme

Un modèle couramment utilisé dans le live coding en 3 étapes est :
1.	Je fais, où l'enseignant présente le code et son raisonnement
2.	Nous faisons, où on guide en les étudiants à coder
3.	Vous faites, où la pratique se fait de façon autonome ou en petits groupes
Ce modèle permet pour les étudiants de passer d'un mode d’apprentissage actif plutôt que de n’être que performatif (passif). 

En programmation, le live coding permet aux étudiants moins expérimentés de gagner plus de confiance en eux et en leurs compétences puisqu’ils peuvent voir que quiconque qui écrit du code ne l’a pas toujours du premier coup et que les erreurs sont inévitables. La possibilité d’essayer et de « jouer » avec de nouveaux environnements et outils est un atout pour les étudiants afin qu’ils acquièrent de connaissances connexes. 

### Un exemple en quelques lignes de code?

Voici un exemple permettant de générer la mélodie de « Frère Jacques » avec un visuel de ciel étoilé dont les étoiles bougeant et un semblant de lune qui change avec la mélodie.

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
    noise(60, 0.02)             // conservation des étoiles + brillantes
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

## Concepts clés 

### Code modifié pendant l'exécution
- Réévaluer une ligne : modification et relancement des motifs pendant une performance
-	Exécution continue : exécution du programme en boucle, ne s’arrête jamais (à moins qu’on en décide autrement)
- Retour immédiat : changement actif dès le relancement du code ou de la ligne

### Cycle
- Boucle temporelle : cycle (unité de temps), se répète, n’impose pas de nombre 
- Séquence comprimée dans un cycle : tous les éléments compris dans un cycle, plus il y a d’éléments moins longtemps sont-ils exécutés
- Tempo : cycles par seconde, varie de 0.5 à 1, dépend de la version et de l’outil

### Mini-notation *(abréviation de chaîne pour définir des motifs)*
- Séquence : éléments séparés par des espaces et répartits de façon égale dans un cycle
- Silence : ~ ou -, représente un temps où il y a absence de son 
- Sous-séquence : [], regroupement de sons qui tient dans un temps, joue les sons plus rapidement 
- Répétition et vitesse : * accélère l’exécution du son, ! le répète à la même vitesse
- Alternance : < >, un élément par cycle
- Parallèle : ,, exécute des séquences de façon simultanée

### Motifs comme fonctions du temps
- Motif = fonction : un motif est une fonction qui associe du temps à des événements, pas une liste déjà faites
- Requête : questionnement dans un intervalle de temps (ex. : du cycle 0 au cycle 1)
- Événements retournés : réponse correspondant à une liste d'événements, chacun a une valeur, un début et une fin 
- Transformer et combiner : modification par l’utilisation de fonctions (fast, rev, stack) la requête et donne un nouveau résultat

## Audio

### Tidal et Strudel

Tidal et Strudel utilisent la même approche (des patterns qui se répètent de façon cyclique), mais ils n’ont pas la même architecture. Tidal est écrit en Haskell et passe par SuperDirt et SuperCollider pour produire du son (Haskell  SuperDirt  SuperCollider) tandis que Strudel est écrit en JavaScript et fonctionne seulement dans le navigateur. Strudel peut quand même communiquer avec SuperDirt si le besoin est présent.

Les différences principales :
- Effets : plusieurs effets de SuperDirt ont été reproduits dans Strudel grâce à l'API Web Audio
- Échantillons (samples) : le sampler de Strudel ne fait qu'une partie que celui de SuperDirt et les sons sont chargés à partir de l’URL plutôt que depuis l'ordinateur
- Tempo : 1 cycle par seconde dans Strudel correspond à 0,5625 cycle par seconde dans Tidal 

### Les autres outils

- Sonic Pi : basé sur le langage de programmation Ruby, il est facile d’utilisation, de compréhension et d’enseignement 
- ChucK : permet un contrôle précis du temps, il est utile pour la recherche et la création d’instruments
- Orca : placement de lettres sur une grille 2D en remplacement de l’écriture du code, il envoie du MIDI ou de l’OSC vers un autre outil puisqu’il ne produit pas de son en tant que tel 

## Visuel

### Hydra

Hydra est un synthétiseur vidéo et un environnement de programmation qui s’exécute directement dans le navigateur. Il est gratuit et open source permettant aux débutants et aux experts de l’utiliser librement. Hydra est écrit en JavaScript et compile le code en arrière-plan avec WebGL. Sa syntaxe est inspirée par la synthèse modulaire analogique, où la suite d’un ensemble de transformations donne un résultat visuel valide. 

Hydra utilise plusieurs tampons d'image (framebuffers) pour permettre de façon dynamique le mélange, la composition et la collaboration entre différents navigateurs afin de diffuser de visuels en temps réel (streaming). 

### Shaders GLSL

#### Bonzomatic

Bonzomatic est un outil de programmation permettant d’écrire un fragment/pixel shader en 2D pendant qu’il s’exécute en arrière-plan. 

Sa plateforme permet l’écriture et la visualisation de shaders en temps réel afin de permettre aux artistes et aux développeurs de créer des visuels captivants. Il supporte aussi plusieurs langages et plateformes de shading ce qui en fait un outil polyvalent. 

Bonzomatic comprend plusieurs fonctionnalités : 

- L’édition et la visualisation de shaders en temps réel facilitant le live coding
- Le support de plusieurs langages de shading, dont GLSL et HLSL
- La compatibilité multiplateforme, fonctionnant sur Windows, macOS et Linux
- L’interface utilisateur minimaliste, centrée sur le code et le rendu
- L’intégration d’appareils MIDI permettant des performances interactives
- Les paramètres de l’éditeur personnalisables, incluant la coloration syntaxique et les thèmes
- La prise en charge de diverses résolutions et proportions s’adaptant à différents écrans
- Le code open-source sous licence permissive favorisant les contributions de la communauté
- Le soutient de la communauté active

#### TouchDesigner

TouchDesigner est un logiciel permettant la création d’applications interactives 2D et 3D. Lors de la création d’applications, il permet aux utilisateurs et/ou aux développeurs une grande liberté puisque le logiciel ne demande pas de programmer d’une façon « conventionnelle » et, repose sur son interface utilisateur et ses scripts légers. Aussi, puisque TouchDesigner n’est pas strictement orienté-objet, il permet d’expérimenter et de faire du prototypage rapidement. TouchDesigner fonctionne en combinant la création et la performance en direct afin de permettre de modifier un projet pendant qu’il est en cours d’exécution. 

### Cable.gl

Cable.gl est un outil permettant de créer du contenu interactif avec une interface facile d’utilisation et un compte-rendu des résultats en temps réel, il permet un prototypage rapide et des ajustements immédiats. L’utilisation de Cable.gl est comparable à la faciliter de faire un sac de nœuds, il est très facile de créer un sac plein de nœuds par accident. Pour créer un visuel, la connexion à l’aide de câbles virtuels entre un ensemble d’opérateurs comme des fonctions mathématiques, des formes et du matériel est nécessaire. 

## Choisir un outil

Le bon outil dépend de trois choses : ce qu'on veut produire (son, image ou les deux), le temps qu'on veut consacrer à l'installation et à l'apprentissage, et le contexte (seul, en classe et/ou sur scène). Aussi, le répertoire « awesome-livecoding de TOPLAP » permet de vérifier si un projet est toujours actif avant de s’y lancer. 

| Domaine | Outil | Installation | Courbe d'apprentissage | Public visé |
|---|---|---|---|---|
| Audio | Strudel | Aucune, exécution dans le navigateur | Modérée | Débutants curieux, développeurs JavaScript |
| Audio | TidalCycles | Installation lourde (Haskell + SuperCollider + SuperDirt) | Modérée à élevée | Musiciens-programmeurs, scène algorave |
| Audio | Sonic Pi | Simple, application à installer | Faible | Débutants, élèves, enseignants |
| Audio | SuperCollider | Application à installer | Élevée | Utilisateurs avancés |
| Audio | ChucK | Application à installer | Modérée à élevée | Chercheurs, artistes |
| Audio | Orca | Simple, application à installer (+ synthétiseur externe) | Faible à modérée | Curieux, minimalistes |
| Visuel | Hydra | Aucune, exécution dans le navigateur | Faible à modérée | Débutants en visuel, *VJs, développeurs web |
| Visuel | Shaders GLSL | Application à installer (Bonzomatic, KodeLife, Veda) ou exécution dans le navigateur (Shadertoy) | Élevée | Passionnés de GPU, demoscene |
| Visuel | TouchDesigner / Cables.gl (noeuds) | Application à installer (TouchDesigner), exécution dans le navigateur (Cables.gl) | Modérée | Artistes visuels, installations |
| Audio / Visuel | Estuary / Flok | Aucune, exécution dans le navigateur | Variable (dépend des langages utilisés) | Groupes, ateliers, performances à distance |
| Audio / Visuel | Gibber | Aucune, exécution dans le navigateur | Modérée | Étudiants |

**VJs = Visual Jockeys*

## Cas d'utilisation

Le live coding peut se trouver dans quatre cas d'utilisation : la création audiovisuelle, l'enseignement, le projet collaboratif et la performance (algorave). Le tableau ci-dessous associe à chaque cas d'utilisation : une situation, des exemples concrets et les outils qui se rattachent à ceux-ci.

| Cas d'utilisation | Situation | Exemple concret | Outils |
|---|---|---|---|
| Création audiovisuelle | Un seul code pilote le son et l'image | `initHydra()` et `H()` dans Strudel, Gibber | Hydra, Strudel, Gibber |
| Enseignement | Enseigner la programmation en codant devant la classe | Sonic Pi dans les écoles, atelier Strudel d'un club de création technologique | Sonic Pi, Strudel |
| Projet Collaboratif | Plusieurs personnes codent dans une session partagée (parfois à distance) | Estuary (ensembles, depuis 2015), Flok | Estuary / Flok |
| Performance (algorave) | Musique codée en direct pour un public qui danse, code visible à l'écran | Premier algorave (17/03/2012), livestream de 24 h pour les 10 ans à Londres | TidalCycles, Strudel |

## Limites et enjeux

Le live coding rencontre quatre limites et/ou enjeux : la latence, la lisibilité du code pour le public, la pérennité des outils et la place de l'IA dans la pratique.

### Latence

Le son doit réagir aux modifications apportées au code, ce qui peut être affecté par une latence qui varie selon les systèmes d’exploitation. Plusieurs solutions dont l’une d’entre elle étant l’utilisation de SuperSonic qui exécute le moteur de SuperCollider dans le navigateur grâce à un fil audio dédié à haute priorité. L’absence d’installation (Strudel, Hydra) est pratique, mais peut jouer sur la stabilité. 

### Lisibilité

Pour le public n’ayant aucune connaissance sur les pratiques, la projection de son écran lors de performances peut sembler anodine, mais c’est un principe fondateur et bien connu de la communauté : la collectif TOPLAP soutient que « L’obscurantisme est dangereux. Montrez-nous vos écrans. » *(« Obscurantism is dangerous. Show us your screens. »)*. 

### Durabilité

Les outils reposent souvent sur la communauté qui les maintient. Sans communauté, il peut être difficile de s’embarquer dans un projet marqué comme inactif. Il est donc important de vérifier l’état et la disponibilité des outils et ressources : la liste présente sur le répertoire « awesome-livecoding de TOPLAP » mentionne plusieurs projets comme étant inactifs, tels qu’Atomiix, Improviz et LiveCodeLab. 

### IA

Un assistant peut générer rapidement et facilement du code ce qui peut aller contre l’esprit créatif des artistes et des développeurs. Bien que l’IA occupe une place importante aujourd’hui, Codeberg, où est hébergé le répertoire « awesome-livecoding de TOPLAP », restreint le contenu généré par des LLM. 

## Conclusion

Le live coding est une approche pédagogique fortement recommandée et utilisée dans l’apprentissage des sciences, de la technologie, de l'ingénierie et des mathématiques. Soutenue par des études pour son efficacité sur l’engagement et la compréhension, sa réussite dépend de son implémentation. Plusieurs modèles comme celui présenté (Je fais, Nous faisons, Vous faites) combinés au live coding et à des technologies interactives, sont indispensables, que ce soit pour l’enseignement individuel, pour de petits ou même de grands groupes. 

De ce qui en est de la veille technologique, l’utilisation d’un LLM a permis d’avoir rapidement une vue d’ensemble sur les outils et l’évolution du live coding. Pour produire les notes de cours, l’utilisation des sources primaires comme le répertoire « awesome-livecoding de TOPLAP », la documentation officielle de Strudel et celle d’Hydra m’ont été utile. Le LLM m’a donc été utile pour repérer et obtenir des sources rapidement et donc de sauver du temps, mais la validation manuelle est restée une étape importante lors du processus de recherche surtout pour l’information relative à l’état des projets et aux détails techniques.

## Sources

1. [awesome-livecoding](https://codeberg.org/toplap/awesome-livecoding)
2. [The Pedagogic Value of: Live Coding](https://www.teachingcollege.fse.manchester.ac.uk/the-pedagogic-value-of-live-coding/)
3. [The Pedagogic value of Live Coding: Computer Science](https://www.teachingcollege.fse.manchester.ac.uk/the-pedagogic-value-of-live-coding-computer-science/)
4. [Tidal - Pattern language for live coding music pattern](https://zenodo.org/records/849841/files/smc_2010_067.pdf)
5. [Strudel - Patterns ](https://strudel.cc/technical-manual/patterns/)
6. [Strudel - First sounds](https://strudel.cc/workshop/first-sounds)
7. [Mini Notation](https://tidalcycles.org/docs/reference/mini_notation/)
8. [Strudel - Comparing Strudel and Tidal](https://strudel.cc/learn/strudel-vs-tidal)
9. [Live coding systems comparaison](https://soniare.vercel.app/blog/live-coding-systems-comparison)
10. [Github - hydra-docs-v2 - What is Hydra?](https://github.com/hydra-synth/hydra-docs-v2/blob/a4743e8da01760dbf5182ae2cdaa40899c3d6d3f/content/_index.md)
11. [Github - hydra-sync](https://github.com/ojack/hydra-sync)
12. [Github - Bonzomatic](https://github.com/Gargaj/Bonzomatic)
13. [Bonzomatic](http://sourceforge.net/projects/bonzomatic.mirror/)
14. [TouchDesigner](https://derivative.ca/UserGuide/TouchDesigner)
15. [cables.gl](https://cables.gl/docs/docs)
16. [Strudel - Using Hydra inside Strudel](https://strudel.cc/learn/hydra/)
17. [Gibber](https://sites.cs.ucsb.edu/~holl/pubs/Roberts-2014-MM.pdf)
18. [Sonic Pi](https://www.raspberrypi.org/blog/sonic-pi-free-music-and-computing-resource/)
19. [Strudel - Welcome page](https://strudel.cc/workshop/getting-started/)
20. [Strudel - Approaches to from-scratch live coding](https://utcsheffield.github.io/makerclub-strudel/workshop/from-scratch)
21. [Estuary](https://zenodo.org/records/6767377)
22. [Flok](https://codeberg.org/munshkr/flok)
23. [Algorave 10th anniversary](https://research.chalmers.se/publication/535526/file/535526_Fulltext.pdf)
24. [Algorave 10th anniversary - Event](https://mixmag.net/feature/algorave-live-coding-musical-movement-10-years-interview)
25. [w3c - Latency/Stability](https://www.w3.org/2021/03/media-production-workshop/talks/peter-salomonsen-webassembly-music.html)