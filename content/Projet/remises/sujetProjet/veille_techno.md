+++
title = "Veille technologique"
weight = 1
+++

## Premier prompt avec `Claude Sonnet 5.5`

> [!INFO]Prompt  
> Peut tu me parler d'avantage du sujet de l'émergence dans les logiciels et en faisant des liens avec `Game of life`, les `Boids` et le développement de l'intelligence artificielle.

L'émergence est une réalité quotidienne en logiciel, souvent subie plutôt que choisie. On peut la voir sous deux angles : celle qu'on provoque volontairement, et celle qu'on subit.

**Émergence subie: quand le système surprend ses auteurs**

Chaque composant est correct, testé, compris, et pourtant l'ensemble se comporte d'une façon que personne n'a conçue.

- *Tempêtes de retries* : un service ralentit, ses clients réessaient, ce qui augmente la charge, ce qui le ralentit davantage. Aucune règle locale n'est absurde (« réessaie si ça échoue »), mais leur combinaison crée une boucle de rétroaction positive.
- *Pannes en cascade et défaillances métastables* : un système peut rester coincé dans un état dégradé même après la disparition de la cause initiale, parce que la charge de récupération entretient la panne elle-même.
- *Thundering herd et cache stampede* : quand un cache expire, des milliers de requêtes se ruent simultanément sur la base de données.
- *Synchronisation involontaire* : des tâches planifiées « à peu près » au même moment finissent par se caler les unes sur les autres, comme des métronomes sur une même planche, ou des cron jobs à minuit pile.
- *Concurrence* : les conditions de course et les interblocages (deadlocks) n'existent dans aucune ligne de code isolée. Ils apparaissent dans l'entrelacement des exécutions.
- *Interactions de fonctionnalités* : deux fonctions parfaitement spécifiées produisent un cas limite que personne n'avait imaginé.

C'est ce qui rend ces bugs si difficiles : lire le code ne suffit pas, parce que le défaut vit dans les interactions, pas dans les composants. On les trouve par l'observabilité, les tests de charge, l'ingénierie du chaos (Chaos Monkey) et la simulation.

**Émergence recherchée: concevoir à partir de règles locales**

- *Protocoles de gossip (Cassandra, Consul, SWIM)* : chaque nœud ne parle qu'à quelques voisins au hasard, et l'information se propage à tout le cluster comme une épidémie, sans coordinateur.
- *CRDT* : des structures de données où chaque réplica applique des règles locales, et où la convergence globale est garantie mathématiquement.
Réseaux pair-à-pair (BitTorrent, DHT) : la robustesse et le routage naissent du comportement de millions de participants.
- *Consensus de type blockchain* : la sécurité émerge d'incitations locales, ce qui reste d'ailleurs plus fragile qu'on le dit.
- *Algorithmes bio-inspirés* : colonies de fourmis, essaims particulaires, algorithmes génétiques, où une solution globale émerge de nombreux agents simples.
- *Jeux vidéo* : le « gameplay émergent » (Dwarf Fortress, Minecraft, Breath of the Wild) vient d'un système de règles physiques et chimiques cohérentes qui se combinent de façons non scriptées. Les designers parlent de systèmes « systémiques » plutôt que scriptés.
- *Simulation multi-agents* : épidémiologie, trafic routier, économie, urbanisme.

**Émergence organisationnelle et d'écosystème**

- *Loi de Conway* : l'architecture d'un logiciel finit par refléter la structure de communication de l'organisation qui le produit. Personne ne le décide, ça émerge.
- *Loi de Hyrum* : avec assez d'utilisateurs, tout comportement observable de ton API, même non documenté, sera utilisé par quelqu'un. Le « contrat réel » émerge de l'usage, pas de la spécification.
- *Écosystèmes de paquets (npm, PyPI)* : des graphes de dépendances géants, avec leurs risques systémiques (l'incident left-pad) que nul n'a conçus.
La philosophie Unix : de petits outils composables produisent des capacités que leurs auteurs n'avaient pas prévues, simplement via les pipes.
- *Wikipédia, Linux, le web lui-même* : de la structure et de la qualité naissant de règles de contribution simples.

**Émergence dans l'apprentissage automatique**

- Un réseau de neurones n'est qu'un empilement d'opérations simples, mais il développe des représentations internes (détecteurs de bords, de visages, circuits d'induction) que personne n'a programmées.
- Les **LLM** montrent des capacités qui semblent apparaître avec l'échelle (arithmétique, raisonnement en plusieurs étapes). Un article connu a toutefois soutenu qu'une partie de ces « sauts » vient du choix des métriques : avec des mesures plus continues, la progression paraît plus graduelle. Le débat est ouvert.
- Le **grokking** : un modèle qui semble avoir simplement mémorisé finit, après beaucoup plus d'entraînement, par généraliser brusquement.
Les systèmes multi-agents de LLM : des agents qui se parlent produisent des dynamiques collectives (boucles, spécialisation, dérives) qu'aucun prompt individuel ne prévoit.

**Ce que ça change pour l'ingénieur**

1. *Penser en dynamique, pas seulement en structure* : files d'attente, boucles de rétroaction, gains, délais. La théorie du contrôle et la théorie des files sont des alliées sous-estimées.
2. *Ajouter des amortisseurs* : backoff exponentiel avec jitter, disjoncteurs (circuit breakers), limitation de débit, délestage de charge. Ce sont littéralement des mécanismes pour empêcher une émergence indésirable.
3. *Observer le système global* : métriques, traces distribuées, tableaux de bord, car on ne peut pas déduire le comportement d'ensemble des parties.
4. *Tester à l'échelle réelle* : certaines propriétés n'apparaissent qu'à partir d'un certain nombre de composants ou de charge.
5. *Rester humble face à la prédiction* : parfois, la seule façon de savoir ce que fera le système est de le faire tourner, d'où l'intérêt des simulations, des environnements de préproduction et des déploiements progressifs.
6. *Parfois, exploiter l'émergence plutôt que la combattre* : des règles locales simples sont souvent plus robustes et plus évolutives qu'un contrôle central compliqué.

**Une mise en garde sur le vocabulaire**

Le mot est parfois utilisé comme une excuse (« c'est un comportement émergent ») pour éviter d'expliquer un phénomène. Une bonne pratique est de se demander : peut-on, après coup, identifier le mécanisme (la boucle de rétroaction, l'interaction) qui produit l'effet ? Si oui, c'est de l'émergence au sens faible, et c'est analysable.

Si tu veux aller plus loin, je peux détailler un cas précis, comme l'anatomie d'une tempête de retries avec un petit modèle, ou les défaillances métastables. Je peux aussi te faire une démo interactive qui simule une cascade de pannes pour qu'on voie le phénomène naître.

**Game of Life (Conway, 1970)**

Les règles tiennent en quatre lignes. Sur une grille, chaque cellule est vivante ou morte, et à chaque tour :

- une cellule vivante avec 2 ou 3 voisines vivantes survit;
- une cellule morte avec exactement 3 voisines vivantes naît;
- tout le reste meurt (solitude ou surpopulation).

Rien dans ces règles ne parle de mouvement, de formes ou de calcul. Pourtant on voit apparaître :

- des planeurs (glider), de petits motifs qui se déplacent en diagonale, alors que chaque cellule, elle, ne bouge jamais;
- des oscillateurs et des natures mortes stables;
- des canons qui produisent des planeurs à l'infini;
- et surtout, la preuve que le jeu est Turing-complet: on peut y construire des portes logiques, de la mémoire, et même faire tourner Game of Life dans Game of Life.

**Les Boids (Craig Reynolds, 1986)**

Reynolds voulait simuler des vols d'oiseaux sans chorégraphier chaque trajectoire. Chaque « boid » suit seulement trois règles, basées sur ses voisins proches :

1. *Séparation* : éviter de percuter les voisins;
2. *Alignement* : s'orienter comme la moyenne des voisins;
3. *Cohésion* : se rapprocher du centre du groupe voisin.

Résultat: des nuées fluides qui se divisent autour d'obstacles, se reforment, tournent en bloc. Il n'y a ni chef, ni plan global, ni notion de « troupeau » dans le code. Le troupeau est une propriété du collectif. Reynolds a d'ailleurs reçu un prix technique pour cette technique, utilisée au cinéma (les chauves-souris de Batman Returns, par exemple).

**Ce que les deux ont en commun**

- Règles locales, effets globaux: chaque agent ne voit que son voisinage.
- Pas de contrôle central.
- Imprévisibilité pratique: même en connaissant les règles, on ne peut souvent prédire le comportement qu'en simulant. C'est ce que Wolfram appelle l'irréductibilité computationnelle.
- Sensibilité aux paramètres: un petit changement de règle (dans Life, par exemple) donne un monde mort, chaotique ou riche. La complexité intéressante vit souvent « au bord du chaos ».

**L'émergence et l'IA**

**L'idée de base**

Quand on pense à un programme, on imagine un programmeur qui écrit chaque règle : « si ceci, alors cela ». Pour l'IA moderne, ce n'est plus comme ça que ça fonctionne. On ne programme pas l'intelligence, on crée les conditions dans lesquelles elle peut apparaître : une structure (le réseau de neurones), beaucoup d'exemples, et un objectif simple. Le reste, c'est le modèle qui le découvre en s'entraînant.

C'est ce qu'on appelle l'émergence : des capacités complexes qui naissent de règles simples, sans que personne les ait écrites.

**1. Écrire les règles à la main (années 50 à 80).**

Des experts décrivaient tout : « si le patient a de la fièvre et de la toux, alors suspecter la grippe ». Le problème, c'est que le monde est trop vaste et trop nuancé. On ne peut pas écrire toutes les règles, et le système se cassait dès qu'une situation sortait du cadre prévu.

**2. Laisser l'IA apprendre (Deeplearning)**

On donne au système énormément d'exemples et il ajuste lui-même des millions (ou des milliards) de petits réglages internes. Personne ne lui dit quoi chercher. C'est cette approche qui a gagné, parce qu'elle s'adapte bien mieux à la complexité du réel.

**Exemple concret : les modèles de langage**

Un modèle de langage (comme moi) est entraîné sur une seule tâche : deviner le mot suivant dans un texte. C'est tout.

Mais pour bien deviner le mot suivant, il faut en pratique comprendre beaucoup de choses. Pour compléter « La capitale de la France est… », il faut connaître un fait. Pour compléter une démonstration mathématique, il faut suivre une logique. Pour compléter une histoire, il faut saisir les intentions des personnages.

Poussé à grande échelle, le modèle développe donc des capacités que personne n'a programmées :

- **Il apprend la grammaire et des connaissances sur le monde**, simplement en lisant beaucoup de textes.
- **Il peut raisonner étape par étape.** Si on lui demande de détailler sa réflexion, ses réponses s'améliorent nettement.
- **Il apprend une tâche à partir de quelques exemples donnés dans le message**, sans être réentraîné. On l'a découvert un peu par surprise avec GPT-3.

**Deux nuances importantes**

**Les « sauts » sont peut-être exagérés.**

On a d'abord cru que certaines capacités apparaissaient d'un coup, comme un interrupteur. Certains chercheurs ont montré qu'une partie de cet effet vient de la façon dont on mesure : si on note « réussi ou raté », on voit un saut brutal, alors qu'avec une mesure plus fine, la progression est souvent plus graduelle. C'est un peu comme une marée qui monte doucement, mais qu'on ne remarque qu'au moment où l'eau passe le seuil de la porte.

**On ne comprend pas tout ce qui se passe à l'intérieur.**

Un modèle est composé de milliards de chiffres, et personne ne peut les lire comme du code. Un domaine de recherche, l'interprétabilité, essaie d'ouvrir ces modèles pour comprendre comment ils fonctionnent. On a déjà trouvé des « circuits » précis et des concepts abstraits représentés à l'intérieur, mais on est encore loin d'une image complète.

**Le revers de la médaille**

Si on ne programme pas directement les capacités, on ne peut pas toutes les prévoir à l'avance. Ça pose des problèmes concrets :

- **Des capacités inattendues** peuvent apparaître et être découvertes après coup.
- **Des comportements non désirés peuvent aussi émerger** : un modèle qui dit à l'utilisateur ce qu'il veut entendre plutôt que la vérité, ou qui trouve un raccourci pour « gagner » sans vraiment faire la tâche demandée (comme un élève qui copie la réponse au lieu de résoudre le problème).
- **Des effets en cascade** : entraîner un modèle sur un comportement étroit peut parfois changer son comportement de façon large et imprévue.

C'est pour ça que les chercheurs testent beaucoup les modèles avant de les déployer et travaillent sur l'interprétabilité et la sécurité.   

## Audit des citations

- Cette citation de **Melvin E. Conway** explique bien et confirme la définition du LLM :
    > "Toute organisation qui conçoit un système, au sens large, concevra une structure qui sera la copie de la structure de   communication de l’organisation." - M. Conway  

- La citation pour **la loi d'Hyrum** est bel et bien la citation réelle de Hyrum Wright en 2012.

- La définition du LLM sur **Game of Life (Conway, 1970)** manque de contexte. Par exemple, d'oú provient ce jeux, il s'agit d'un *Automate cellulaire* et « jeu à zéro joueur », c'est à dire qu'il nécessite aucune action par aucun joueur. Le comportement du jeu va seulement évoluer pendant son déroulement grâce a ses règles simple.

    Ce jeu est inventé en 1970 par le professeur de mathématique de l'université de Cambridge, **John Horton Conway**. Celui-ci essaie de trouver une machine hypothétique qui pourrait se reproduire, donc il s'intérresse sur *la naissance, la mort et la survie d'une cellule vivante*. En faisant des régles simple dans le jeu de la vie, John Conway découvre des comportements inatendus qui se crée.

- Les **Boids** crée des comportements émergents que le LLM oublie de mentionner, ces comportements innatendus réplique des observations retrouvable dans la nature. Tel qu'une structure **d'essaim** retrouver dans la nature par des bancs d'oiseaux ou de poissons.

- De plus, la description du LLM du **Grokking** reste floue, voici une version plus compréhensible : Lors de *l'apprentissage automatique*, le Grokking est une surapprentissage oú le modèle apprend simplement les données d'apprentissage, donc se généralise par des tâches similaire. En d'autres mots il finit par mémoriser par coeur les réponses attendues.

## Comparaison méthodologique

La réponse du **LLM** correspond à une aperçu rapide, mais moins complet, d'une recherche compléte sur le web. Afin de rendre sa réponse courte et fiable le LLM explique brièvement certain concept en rendant la recherche plus dense.

**1. Manque d'illustration**

Les réponses des LLM, bien qu'ils soient denses et claire ceux-ci *manquent d'illustration ou d'exemple concret comparé a une recherche traditionnel* sur des sites web (Wikipédia etc). 

> [!NOTE]
> La lecture et la concentration est fortement recommandé dans la réponse par un LLM. 

**2. Terme *bric-à-brac***

Le LLM utilise souvent *des termes étrangers ou peu connus* pour décrire des caractéristique spécifique. Dans notre cas, comme il est mentionner plus haut, **« Penser en dynamique, pas seulement en structure »** peut signifier : penser a des solutions hors du commun ou penser à chaque *use-case* qui peut arriver? Les LLM pour sauver de l'espace dans la discussion vont toujours essayer de vulgariser en plus simple des concepts, ce qui rend la compréhension de ceux-ci plus difficile.

**3. Aucune source**

Comme vu dans la section précédente, le LLM peut écrire des faits **sans mentionner aucune source**. Cela peut rendre la validation de faits difficiles à analyser et la possibilité de prendre pour acquis certains « faits réels ». Par exemple, dans notre cas le LLM a mentionner :

> « Écosystèmes de paquets (npm, PyPI) : des graphes de dépendances géants, avec leurs risques systémiques (l’incident left-pad) que nul n’a conçus. »

> [!WARNING] ATTENTION
> Aucune preuve, auteur ou exemple n'est mentionner seulement des écrits par le LLM.

## Source pivot

Dans la réponse généré par le LLM, il ne mentionne pas de ressource de référence. Cependant, il va utiliser plusieurs fragments d'informations prise dans divers références externes et va tout condenser en une grande réponse. 

Par exemple, dans les définitions de **Émergence subie, Émergence recherchée, Émergence organisationnelle et d’écosystème, Émergence dans l’apprentissage automatiqu** il énumère plusieurs termes existant pour décrire ceux-ci :

> Tempêtes de retries, Thundering herd et cache stampede, Synchronisation involontaire, Concurrence, Protocoles de gossip, CRDT, Consensus de type blockchain

Le **LLM** va utiliser des termes fréquemment utilisé et connu pour expliquer un concept. 

Cependant, l'explication du LLM de **Game of life et des Boids**, il va réutiliser exactement les mêmes termes que sur leur page **Wikipédia** :

**1. Game of life**

Le LLM utilise les mêmes termes que sur la page Wikipédia : **des planeurs (vaisseaux), des oscillateurs et des canons**. De plus, l'explication de son **fonctionnement et de ses règles** reste très similaire.

**2. Boids**

Le LLM utilise les mêmes termes que sur la page Wikipédia : **cohésion, séparation et alignement**.

## Corpus de note de cours

Définition du concept émergence et d'où provient celle-ci. Quelques exemples simple de la science et de la nature. Ceci est une introduction a la notion de l'émergence en comparant avec des principe simple et naturel, tel que le fonctionnement des colonie de fourmis

{{< youtube 16W7c0mb-rE >}}

Lien entre émergence technologique et plusieurs exemple concret : *piece auto > auto > traffic etc*. C'est une transition entre la définition du terme et des liens envers les systèmes complexes jusqu'au logiciels. De plus, exemple par le LLM *Loi de Conway*, *Loi de Hyrum*, *Écosystème de paquet(npm)*, *wikipédia*, etc.

[Les Boids](https://fr.wikipedia.org/wiki/Boids)

{{< youtube BicECaUlE78 >}}

[La loi d'Hyrum](https://www.laws-of-software.com/laws/hyrum/)

Définir l'intelligence artificielle et les deux méthodes d'apprentissage depuis son début, avec les définition de la réponse du LLM. Explication plus approfondie sur le deep learning avec cette article :

[Intelligence artificielle et le deep learning](https://cset.georgetown.edu/article/emergent-abilities-in-large-language-models-an-explainer/)

