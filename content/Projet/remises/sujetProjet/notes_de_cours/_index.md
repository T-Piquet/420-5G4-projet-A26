+++
title = "Note de cours"
weight = 2
+++

## 1. Introduction

Avez-vous déjà eu une idée de logiciel en tête, et qu'après des heures de développement l'application agit de façon imprévue ? Ce comportement inattendu s'appelle de l'émergence. Alors qu'est-ce que l'émergence et comment pouvons-nous nous assurer que nos logiciels agissent comme ils sont supposés ?

### Qu'est-ce que l'émergence?

Lorsque l'on décrit l'émergence dans les logiciels, il est nécessaire de revenir à la base, la création de la vie. En effet, l'émergence est lorsque, lors d'une interaction entre plusieurs éléments simples, se crée un nouveau comportement qui émerge de ceux-ci. Donc, on a aucun moyen de deviner la nouvelle chose qui apparait de ces interactions en regardant seulement un élément isolé.

Voici quelques exemples simples qu'on retrouve dans la nature :

– **Les colonies de fourmis**. Une seule fourmi seule est assez limitée dans ses capacités, et suit des règles simples comme suivre une odeur et déposer des phéromones. Cependant, lorsqu'ils se retrouvent par milliers ou même par millions, ils créent des colonies et des structures complexes avec chaque fourmi qui possède un rôle hiérarchique crucial à leur survie. Leur comportement intelligent émerge de la colonie et aucune caractéristique de la fourmi ne peut décrire ce comportement inattendu.

– **L'eau liquide**. L'eau est un comportement émergent qui provient de la simple molécule H₂O. Lorsque de grandes quantités de molécules et d'atomes se retrouvent, ils créent la caractéristique de l'eau liquide que nous connaissons.

![Comportement émergent de l'intelligence des fourmis](fourmi.png)

En tant qu'être humain, nous sommes un résultat purement émergent. Rappelons-nous que tout est à la base construit d'atomes, par la suite ceux-ci se joignent pour devenir des molécules, pour ensuite faire des cellules vivantes. Nous sommes faites de milliards de ces cellules, les caractéristiques simples d'un atome n'ont aucune caractéristique de faire des êtres humains pouvant penser et se régénérer. C'est le phénomène de l'émergence !

### L'émergence dans les systèmes complexes

Maintenant que nous connaissons ce qu'est l'émergence, comment celle-ci se produit-elle dans des systèmes complexes artificiels ? Les humains évoluent toujours grâce à l'émergence, c'est pour cela que nous ne savons pas ce que nous réservent les recherches futures. 

Une structure hiérarchique peut émerger et lorsque plusieurs composants interagissent ensemble, cela crée des motifs structurels et organisationnels. Voici un exemple d'émergence structurelle créée par la conception humaine :

– **L'automobile**. La voiture n'est pas créée en une seule simple invention, c'est la conception de plusieurs pièces (roues, moteur, etc.) qui crée la voiture que nous connaissons aujourd'hui. C'est avec des centaines et des centaines d'années d'ingénierie humaine qu'émerge cette invention. Avec la création du premier moteur à combustion, personne n'a pu deviner ou prédire la création de la voiture, elle émerge avec l'interaction de plusieurs composants sans aucune règle.

– **Le trafic**. Après l'invention de l'automobile, un autre problème émerge sans aucune prédiction. Une fois la production de voitures globalisée, chaque véhicule interagit entre eux et cette interaction fait émerger le trafic.

![L'émergence du traffic](traffic.png)

> [!INFO]
> L'émergence dans des systémes complexes d'ingénierie ne peut pas être étudier en analysant chacun des composants individuellement. Voila la caractéristique principal de l'émergence.


## 2. Émergence dans les logiciels

Maintenant que nous pouvons expliquer des comportements émergents dans notre société, qu'en est-il pour les logiciels ? L'émergence est une réalité beaucoup plus fréquente et réelle pour la conception de logiciel. La complexité et les possibilités d'interaction de ceux-ci font qu'il est impossible de prédire leur comportement réel en production.

L'importance de tester une application avant sa publication est cruciale, mais ne peut jamais 100 % du temps prédire son comportement réel. C'est des comportements qui émergent lorsque chaque composant et utilisateur interagit entre eux.

**Il existe deux type d'émergence dans les logiciels :**

### Émergence subie

Les comportements imprévisibles du logiciel que personne n'a conçu, malgré la compréhension totale du logiciel et des tests rigoureux.

- **Concurrence :** lorsque plusieurs actions fait par des utilisateurs au même moment cause des erreurs inatendus.
– **Tempête de retries :** lors d'une action spécifique sur un service en panne, cause des essais en boucle, ce qui ralentit encore plus ce service.
– **Panne en cascade :** une série de pannes qui se propage par l'utilisation de l'un et de l'autre.
– **Cas limite spécifique :** des interactions de fonction qui font un résultat défaillant seulement visible à l'interaction.

![Tempête de retries](panne.png)

> [!WARNING]
> Ces problèmes émerge seulement à l'interaction et sont invisible à l'oeil nue.

### Émergence recherchée

Dans certains cas, le logiciel est créé spécialement pour avoir un comportement inattendu ou dynamique pour avoir un comportement global que personne n'a codé. Voici quelques exemples de cette émergence :

– **Algorithme dynamique :** selon les préférences de l'utilisateur, modifier les interactions que celui-ci peut avoir. (ex. préférence d'achat, *scrolling* réseaux sociaux, etc.)
– **Génération procédurale :** dans les jeux vidéo, la génération de carte, bruit ou texture peut être générée procéduralement afin d'avoir des milliers de possibilités sans nécessairement tout coder à la main.

![Génération de terrain procédural](procedural.png)

– **Réseau neuronal :** pour le développement de systèmes intelligents et l'apprentissage automatique.
– **Simulation :** par exemple la simulation de trafic, est de milliers d'agents qui se déplacent avec des règles simples qui font un résultat réaliste. Voici une ressource intéressante sur la programmation de simulation de fluide :

{{< youtube rSKMYc1CQHE >}}


### Émergence organisationnel d'écosystème

En reprenant notre exemple du trafic, ceci est une structure d'organisation qui se forme lors de l'interaction de nombreux véhicules. Ce concept est pareil dans les logiciels. La structure interne d'un logiciel est émergente : l'architecture, le design et la programmation sont tous des aspects critiques pour faire fonctionner un logiciel. 

La performance, la fiabilité et la facilité de modification sont le résultat de tous ces aspects qui interagissent ensemble et qui font le logiciel.


![Architecture d'un logiciel](architecture.png)

Voici quelques exemples communs d'émergence organisationnelle d'écosystème :

**1. La Loi de Conway**

> "Toute organisation qui conçoit un système, au sens large, concevra une structure qui sera la copie de la structure de   communication de l’organisation." - M. Conway 

Une organisation technologique lors de la conception de divers produits émerge une architecture que personne n'a prédite. La communication nombreuse entre chaque personne, qui parle à qui, qui dépend de qui, qui valide quoi, dessine l'ensemble du projet. Donc une structure émerge de ce système.

**2. La loi d'Hyrum**

> "Avec assez d’utilisateurs, tout comportement observable de ton API, même non documenté, sera utilisé par quelqu’un. Le « contrat réel » émerge de l’usage, pas de la spécification." - H, Wright

Si une interface possède assez d'utilisateurs, le design émergera collectivement avec l'utilisation du logiciel. La direction d'implémentation du logiciel suit une documentation explicite de l'application et implicite prise par l'utilisation. 

### Exemples de comportement émergent

Dès les années 1970, plusieurs mathématiciens cherchaient déjà à expliquer ces comportements émergents. Grâce aux règles simples d'un composant, ceux-ci remarquent rapidement que l'interaction entre eux-mêmes émerge des comportements imprévisibles.

**Les Boids**

Développé par le mathématicien *Craig W. Reynolds* en 1986, celui-ci simule une bande d'oiseaux en vol. Chaque boids (oiseau) possède des règles simples, mais lors d'interactions entre eux ils simulent très réalistiquement des oiseaux en vol. Aucune caractéristique des règles simples de chaque boids ne décrit ce comportement, par contre il émerge. Voici ces trois règles :

– *La cohésion* : chaque boid est attiré par l'un des autres.
– *La séparation* : 2 boids ne peuvent pas se trouver au même endroit.
– *l'alignement* : chaque boids essaie de suivre un même chemin pour rester ensemble.

Ces règles simples créent des zones autour de chaque boid, une zone de répulsion, une zone d'orientation et une zone d'attraction.

![Simulation comportement boids](boids.gif)

*Ces règles simples créent l'illusion du comportement d'oiseaux volant ensemble, cette simulation est beaucoup utilisée pour simuler ceux-ci dans les jeux vidéo ou films.*

**Game of life**

Dans les mêmes années que l'invention des Boids, un mathématicien nommé John Horton Conway développe *The Game of Life*. Un jeu qui imite la vie sans aucun joueur pour interagir, son évolution est créée par des mini-organismes qui ont des règles simples.

![Simulation Game of Life](game-of-life.gif)

Pour commencer, The Game of Life se passe sur une grille carrée infinie, ensuite une cellule se forme et possède seulement deux états spécifiques : vivante ou morte. Chaque cellule interagit avec des règles simples. Voici en quoi ces règles consistent et comment, avec leur évolution, elles simulent *la vie* :

– Chaque cellule avec moins de deux voisins meurt. *Celle-ci est sous-peuplée.*

![2 ou moins, la cellule meurt.](2-ou-moins.png)

– Chaque cellule avec deux ou trois voisins reste vivante.

![2 ou 3, la cellule reste vivante.](2-ou-3.png)

– Chaque cellule avec plus de trois voisins meurt. *Celle-ci est surpeuplée.*

![3 ou plus, la cellule meurt.](3-ou-plus.png)

– Chaque cellule morte avec exactement trois voisins redevient vivante. *Celle-ci se reproduit.*

![exactement 3, la cellule revit.](exactement-3.png)

Donc, avec ces règles très simples, nous pouvons déjà imaginer des mouvements organiques et aléatoires qui vont se créer. Pourtant plusieurs comportements spécifiques émergent de ces règles. Des comportements redondants et inexplicables se forment :

– **Des planeurs (glider)**, des petits motifs qui se déplacent en diagonale.

![Planeurs animés](planeurs.gif)

– **Des oscillateurs.**

![Oscillateur animé](oscillateur.gif)

– **Des canons** qui produisent des planeurs à l'infini.

![Canon animé](canon.gif)

Pour conclure, le travail de John Conway, The Game of Life, est extrêmement intéressant lorsque nous essayons de comprendre comment émergent ces comportements qui n'ont jamais été explicitement programmés par son créateur. C'est des comportements qui émergent avec des règles très simples.

> [!INFO]
> Ces deux logiciels qui démontre des comportements innatendu émergent, ont en commun plusieurs points : pas de contrôle central, imprévisibilité, effets globaux lors de l'interaction de chaque composant.

## 3. Émergence dans l'intelligence artificielle

Avec la montée de l'intelligence artificielle aujourd'hui, il est crucial de parler du sujet de l'émergence dans ceux-ci. Quel comportement inattendu peut émerger, et peuvent-ils être dangereux et imprévisibles ? Tout d'abord, pour comprendre ce phénomène, il est important de distinguer l'évolution depuis son tout début de l'intelligence artificielle.

### Définition

L'intelligence artificielle est un logiciel intelligent qui s'adapte selon certaines regles de celui-ci, il peut se baser sur des fondements mathématiques (statistique, algebre et probabilité) et sur des concepts connue de la science.

Une intelligence artificielle peut être un logiciel simple (application de probabilité de météo, outil analyseur, etc.) jusqu'à un algorithme complexe (moteurs de recherche, système de recommandation, voitures autonomes, etc.). Dès que le logiciel manipule des données pour pouvoir prédire ou afficher un résultat complexe, il s'agit d'intelligence artificielle.

> [!WARNING]
> Il est important de ne pas confondre les LLM avec l'intelligence artificielle, surtout aujourd'hui avec la montée de ceux-ci il est crucial de reconnaitre la différence. Un LLM est un type d'intelligence artificielle seulement pour générer du texte, sa grande particularité est que celui-ci est entrainé avec des larges quantités de textes humains ce qui le fait prédire le prochain mot. 

Il existe deux types différents d'intelligence artificielle :

### Regle écrit a la main

Dans les années 1950 à 1980, l'intelligence artificielle était possible grâce à des règles prédéfinies. Par contre les problèmes informatiques sont trop vastes et nuancés, c'est difficile de faire une vraie intelligence seulement à partir de règles prédéfinies. Alors, dès que le système interagissait avec une situation non prévue, le système cassait ou n'était pas exact.

### Le Deep Learning

Par la suite, une autre approche fut développée, l'apprentissage automatique avec des millions ou même des milliards de réglages internes. Cette alternative fonctionne mieux avec la complexité des problèmes qui souvent mérite une approche statistique pour être efficace.

![Réseau de neurone](reseau-neural.webp)

Avec l'apprentissage automatique vient des réseaux de neurones, qui sont efficaces pour prédire et apprendre sur plusieurs milliers de données. Voici un exemple de deep learning :

**L'émergence dans les modeles de langage**

Autrement appelés les LLM, leur seule fonction est de prédire le mot suivant dans un texte. Par contre, pour compléter des phrases, il faut connaître des faits ou suivre une logique. Donc ces modèles, malgré leur simple fonctionnalité, certaines capacités **émergent** de ce modèle :  

– **Apprendre la grammaire et des connaissances** en s'appuyant sur beaucoup de texte lors de l'apprentissage.  
– **Raisonnement** étape par étape en fournissant de meilleurs résultats.  
– **Garder en mémoire** l'objectif ou la tâche spécifique demandé par l'utilisateur.  

D'une autre part, l'émergence qui ressort des modèles de langage peut avoir des conséquences à son apparition non prévues et imprévisibles :

– **Des comportements non désirés** peuvent émerger en causant des résultats inexacts ou complètement faux. Par exemple, les LLM peuvent *halluciner* de fausses réponses en induisant les utilisateurs en erreur.  
– **Des capacités inattendues** peuvent émerger sans qu'on s'en rende compte. Par exemple, le raisonnement de ces LLM est un comportement qui est devenu émergent sans aucune instruction de cette capacité.  

## Sources

- https://www.youtube.com/watch?v=16W7c0mb-rE
- https://www.youtube.com/watch?v=BicECaUlE78
- https://www.laws-of-software.com/laws/hyrum/
- https://fr.wikipedia.org/wiki/Loi_de_Conway
- https://www.youtube.com/watch?v=rSKMYc1CQHE
- https://fr.wikipedia.org/wiki/Boids
- https://en.wikipedia.org/wiki/Conway's_Game_of_Life
- https://cset.georgetown.edu/article/emergent-abilities-in-large-language-models-an-explainer/