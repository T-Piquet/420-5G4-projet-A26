+++
title = "Veille technologique"
weight = 1
+++
 
## Information sur la requête
 
- **Outil**: Claude
- **Modèle et version**: Sonnet 5.5
- **Mode actif**: Medium
- **Date**: 1 déc 2026, 6:25 PM
## Prompt
 
Explique-moi le fonctionnement de Godot, ses caractéristiques ainsi que ses différences avec les autres moteurs de jeu.
 
## Réponse de LLM
 
##### **Godot Engine : fonctionnement, caractéristiques et comparaison**
 
**Ce que c'est**
 
Godot est un moteur de jeu gratuit et open source (licence MIT, d'après mes connaissances générales), développé par une communauté de contributeurs. Il permet de faire des jeux 2D et 3D et d'exporter vers PC, mobile et web.
 
**Version actuelle** : d'après le site officiel, Godot 4.6 ouvre une phase de polissage, d'améliorations de confort et d'optimisation des performances. Une première version de maintenance, la 4.6.1, est sortie en février 2026. Je n'ai pas trouvé de version plus récente, mais je ne peux pas exclure qu'il en existe une. Vérifie sur godotengine.org. [godotengine](https://godotengine.org/blog/release/) [godotengine](https://godotengine.org/blog/release/)
 
**Comment ça fonctionne**
 
**Nœuds et scènes**. C'est le cœur de la philosophie de Godot.
 
- Un **nœud** est une brique avec une fonction précise (sprite, caméra, collision, son, bouton d'interface…).
- Une **scène** est un arbre de nœuds sauvegardé comme un ensemble réutilisable. Un joueur, un ennemi, un niveau ou un menu sont chacun une scène.
- Les scènes s'imbriquent : un niveau contient des instances d'ennemis, qui sont elles-mêmes des scènes.
- **Signaux.** Un nœud peut émettre un événement (« bouton cliqué », « ennemi mort ») auquel d'autres nœuds s'abonnent. Cela évite de coupler le code directement.
 
**Langages de script**
 
- **GDScript** : langage maison, proche de Python, intégré à l'éditeur.
- **C#** : via la version « .NET » du moteur.
- **C++ et autres langages** : via GDExtension, pour ajouter des modules natifs sans recompiler le moteur (d'après mes connaissances générales).
- **Rendu.** Godot 4 propose plusieurs moteurs de rendu. D'après la page de la version 4.3, les backends Forward+ et Mobile reposent sur le RenderingDevice, et le backend Compatibility était considéré comme complet à partir de cette version. Le choix dépend de la cible : Forward+ pour le haut de gamme, Mobile pour les appareils modestes, Compatibility pour le matériel ancien et le web. [godotengine](https://godotengine.org/releases/4.3/) [godotengine](https://godotengine.org/releases/4.3/)
 
**Éditeur.** L'éditeur est léger et très intégré (code, scènes, animations, shaders, débogage). Il est lui-même construit avec le moteur, avec le même système de nœuds.
 
![Tableau](../../images/tableau.png)
 
Les points forts, les licences et les langages viennent de mes connaissances générales et peuvent avoir changé. Les conditions de licence d'Unity et d'Unreal ont notamment évolué plusieurs fois ces dernières années, donc vérifie les tarifs actuels avant de t'engager.
 
**Ce qui distingue vraiment Godot :**
 
> **Open source sans condition.** Tu peux lire, modifier et redistribuer le moteur. Il n'y a ni redevance, ni compte obligatoire.
 
> **Léger.** Il se lance sans installation lourde, ce qui change beaucoup par rapport aux moteurs plus gros.
 
> **2D vraiment native.** La 2D n'est pas de la 3D aplatie : elle travaille en pixels réels, ce qui est un vrai avantage pour les jeux en pixel art.
 
> **Architecture simple à apprendre.** Tout passe par le même concept (nœud/scène), alors que d'autres moteurs empilent davantage de systèmes.
 
**Limites à connaître**
 
> **3D moins avancée qu'Unreal** pour le photoréalisme et les très gros mondes. Godot est correct en 3D, mais pas son terrain de prédilection.
 
> **Écosystème plus petit** : moins de plugins, d'assets et de tutoriels qu'Unity.
 
> **Consoles** : à ma connaissance, il n'y a pas d'export console officiel intégré, à cause des accords de confidentialité des constructeurs. Il faut passer par des prestataires tiers. À vérifier si c'est ta cible.
 
> **C# sur le web** : à ma connaissance, l'export web n'était pas supporté pour C# dans Godot 4, mais je ne sais pas si cela a changé depuis.
 
Si tu me dis le type de jeu que tu veux faire (2D, 3D, mobile, etc.), je peux te dire si Godot est un bon choix.
 
## Sources citées par le LLM
 
https://godotengine.org/blog/release/ (Blog de Godot, versions. La version actuelle est 4.6/4.6.1)
 
https://godotengine.org/releases/4.3/ (Page de la version 4.3) Moteurs de rendu (Forward+, Mobile, Compatibility)
 
## Discussion
 
- Nous pouvons remarquer d'abord quels thèmes le LLM a abordés: Il nous a donné la version actuelle, ainsi qu'une petite définition de *Godot Engine*. Il nous a ensuite expliqué comment ça fonctionne avec les nœuds et les scènes, le langage de script qu'il faut utiliser, les moteurs de rendu et l'éditeur, qui est construit par le moteur. Nous pouvons voir aussi une comparaison du moteur Godot avec les autres moteurs, dont *Unity*, *Unreal Engine* et *GameMaker* au sujet du coût de la licence, les points forts, l'architecture, le langage principal et le code source. Il donne finalement les limites de Godot ainsi que ce qui distingue Godot des autres.
- Malheureusement, il a oublié certains thèmes importants :
> **Le moteur de physique** : Déplace les objets selon des lois simulées et détecte quand ils se touchent. Il existe des moteurs 2D et 3D
 
> **L'animation** : Les outils utilisés pour animer des choses, comme une personne qui marche, un menu qui glisse, etc. AnimationPlayer est un lecteur d'animations qui enregistre les changements et AnimationTree, des arbres d'animations pour mélanger ou enchaîner des animations.
 
> **Le réseau** : Sert à rendre le multijoueur possible, Godot intègre une API de multijoueur de haut niveau et des protocoles de bas niveau.
 
> **Godot 3 vs Godot 4** : Les principales différences entre les deux versions
 
> **Le Financement** : Comment c'est possible qu'un moteur gratuit et open source soit financé. (Godot foundation)
 
- Nous pouvons aussi remarquer quelques problèmes d'exactitude : La version la plus récente de Godot est *4.7*, loin du 4.6 ou 4.3 donné par Claude. À cause du mélange de versions, les informations sont mélangées et périmées. Par exemple, *4.7* a *AreaLight3D*, un nouveau nœud pour les sources de lumières rectangulaires, ainsi qu'un changement d'interface avec plus d'informations. Il demande aussi si l'exportation web C# est devenue supportée dans Godot 4, sans le savoir lui-même.
- Nous n'avons jamais utilisé Godot avant, donc vous allez nous suivre avec l'apprentissage.
 
## Audit des citations
 
Le tableau comparatif des moteurs de jeu ne provient pas des sources. Claude s’est appuyé sur ses connaissances générales pour le générer.

La partie où Claude mentionne les noeuds et les scènes est fiable, puisqu’elle s’appuie sur la documentation officielle de Godot: https://docs.godotengine.org/en/stable/getting_started/step_by_step/nodes_and_scenes.html.

Claude dit que Godot est un moteur de jeu gratuit et open source qui permet de créer des jeux 2D et 3D et d'exporter vers PC, mobile et Web: https://docs.godotengine.org/en/stable/getting_started/introduction/godot_design_philosophy.html.

Claude dit aussi que la version actuelle est 4.6, tandis que la source citée montre que la version actuelle est 4.7.2.

La partie avec les signaux est aussi fiable: https://docs.godotengine.org/en/stable/classes/class_signal.html.

La section des langages est fiable, car elle est supportée par la documentation: https://docs.godotengine.org/en/stable/getting_started/step_by_step/scripting_languages.html.

La section sur le rendu est simplifiée, et Claude consulte la page de la version 4.3 au lieu de la documentation de la version la plus récente: https://docs.godotengine.org/en/stable/tutorials/rendering/renderers.html.

La section sur l’éditeur est partiellement appuyée par la documentation : https://docs.godotengine.org/en/stable/getting_started/introduction/godot_design_philosophy.html#the-godot-editor-is-a-godot-game. Il est construit avec le moteur, mais la source citée ne mentionne pas qu’il est léger.

La section sur ce qui distingue Godot dit qu’il est open source, ce qui est confirmé par la documentation, et qu’il utilise la 2D native: https://docs.godotengine.org/en/stable/tutorials/2d/index.html. L’architecture simple à apprendre est fausse, car il y a beaucoup plus que des noeuds et des scènes: https://docs.godotengine.org/en/stable/engine_details/architecture/godot_architecture_diagram.html. Le fait que Godot est léger n'est pas dans la documentation.

Dans la section des limites, la documentation confirme que des projets écrits en C# ne peuvent pas être exportés vers le Web dans Godot 4: https://docs.godotengine.org/en/stable/getting_started/step_by_step/scripting_languages.html. Claude dit qu’il n’y a aucune console supportée par Godot, mais que le Steam Deck est supporté: https://docs.godotengine.org/en/4.5/tutorials/platform/consoles.html. La 3D moins avancée qu’Unreal et l’écosystème plus petit qu’Unity viennent des connaissances générales de Claude.
 
{{% expand title="**Réponse de ChatGPT**"%}}
 
**Voici la réponse donnée de ChatGPT (GPT-6) en utilisant le même prompt, la même date :**
 
#### Godot : fonctionnement, caractéristiques et comparaison avec les autres moteurs de jeu
 
Godot est un moteur de jeu vidéo open source qui permet de développer des jeux en 2D, en 3D, ainsi que des applications interactives. Il est particulièrement apprécié pour sa légèreté, sa flexibilité et son absence de frais de licence.
 
Il constitue une alternative à des moteurs comme Unity, Unreal Engine et GameMaker.
 
Pour comprendre Godot, il faut examiner trois aspects :
 
1. Son architecture et son fonctionnement.
2. Ses caractéristiques et ses outils de développement.
3. Ses différences par rapport aux autres moteurs.
#### 1. Comment fonctionne Godot ?
 
Godot repose principalement sur trois concepts fondamentaux :
 
- Les scènes (Scenes).
- Les nœuds (Nodes).
- Les scripts (Scripts).
- Ces trois éléments constituent la base de son architecture.
 
##### A. Les nœuds (Nodes)
 
Un nœud est un élément individuel qui possède une fonction particulière dans un jeu.
 
Par exemple :
 
- Sprite2D : affiche une image ou un personnage en 2D.
- CharacterBody2D : permet de créer un personnage contrôlable.
- Camera2D : contrôle la caméra d'un jeu 2D.
- CollisionShape2D : définit une zone de collision.
- AudioStreamPlayer : permet de jouer des sons.
- Chaque nœud possède des propriétés et des fonctionnalités spécifiques.
 
*[source citée : godotengine.org]*
 
Les nœuds peuvent être organisés en hiérarchies. Un nœud parent peut contenir plusieurs nœuds enfants.
 
Par exemple, un personnage pourrait avoir cette structure :
 
```text
Player (CharacterBody2D)
├── Sprite2D
├── CollisionShape2D
├── AnimationPlayer
└── Camera2D
```
 
Cela permet de regrouper les différentes fonctionnalités d'un personnage dans une seule structure.
 
##### B. Les scènes (Scenes)
 
Une scène est un ensemble de nœuds organisés pour former un élément réutilisable.
 
Par exemple, tu peux créer :
 
- Une scène pour le joueur.
- Une scène pour les ennemis.
- Une scène pour les objets.
- Une scène pour les menus.
- Une scène pour un niveau complet.
- L'un des avantages de Godot est qu'une scène peut être intégrée dans une autre scène.
 
Ainsi, tu peux créer un ennemi une seule fois et le réutiliser dans plusieurs niveaux.
 
http://docs.godotengine.org
 
##### C. Les scripts
 
Les scripts permettent de définir le comportement des objets et des éléments du jeu.
 
Godot possède son propre langage appelé GDScript, qui ressemble à Python dans sa syntaxe.
 
Exemple :
 
```gdscript
extends CharacterBody2D
 
const SPEED = 300.0
 
func _physics_process(delta):
    var direction = Input.get_axis(
        "move_left",
        "move_right"
    )
 
    velocity.x = direction * SPEED
 
    move_and_slide()
```
 
Ce script permet de déplacer un personnage horizontalement en fonction des commandes du joueur.
 
Godot prend également en charge :
 
- C# (.NET).
- C et C++ via GDExtension.
- Les shaders personnalisés.
GDScript reste néanmoins le langage le plus directement intégré au moteur.
 
##### D. Les signaux (Signals)
 
Un autre concept important est celui des signaux.
 
Les signaux permettent aux nœuds de communiquer entre eux sans devoir être directement dépendants les uns des autres.
 
Par exemple :
 
1. Le joueur entre en collision avec une pièce.
2. La pièce émet un signal.
3. Le système de gestion du score reçoit ce signal.
4. Le score augmente.
Cela permet de construire une architecture modulaire, où les différents éléments du jeu peuvent fonctionner indépendamment.
 
C'est une implémentation du patron de conception Observer.
 
https://docs.godotengine.org/en/stable/getting_started/introduction/godot_design_philosophy.html?utm_source=chatgpt.com
 
https://docs.godotengine.org/en/latest/getting_started/introduction/key_concepts_overview.html?utm_source=chatgpt.com
 
#### 2. Les caractéristiques principales de Godot
 
##### A. Développement 2D
 
Godot possède un moteur 2D dédié, avec des outils pour les collisions, les animations, les TileMaps, les particules et les caméras.
 
C'est l'un de ses principaux points forts.
 
##### B. Développement 3D
 
Godot propose l'éclairage dynamique, les ombres, les matériaux, les shaders, la physique, les animations squelettiques et différents systèmes de rendu.
 
Il est parfaitement capable de produire des jeux 3D, même si ses outils et son écosystème sont moins avancés que ceux d'Unreal pour les productions 3D très ambitieuses.
 
##### C. Animation
 
Son système d'animation permet de contrôler les mouvements des personnages, les propriétés des objets, les interfaces et les transitions.
 
##### D. Shaders et effets visuels
 
Godot propose un langage de shaders et un éditeur visuel permettant de créer des effets graphiques personnalisés.
 
##### E. Débogage et optimisation
 
Il comprend un débogueur, un profiler, un inspecteur à distance et des outils pour analyser les performances.
 
##### E. Exportation multiplateforme
 
Tu peux développer un projet et l'exporter vers plusieurs plateformes :
 
- Windows, Linux et macOS.
- Android et iOS.
- Web.
- Consoles, avec des solutions de portage tierces.
- Attention : le support des consoles nécessite généralement un partenaire spécialisé et n'est pas aussi direct que l'exportation vers PC.
 
Godot utilise également plusieurs moteurs de rendu :
 
| Moteur de rendu | Utilisation |
|---|---|
| Forward+ | Graphismes avancés sur PC |
| Mobile | Appareils mobiles et scènes moins complexes |
| Compatibility | Compatibilité matérielle plus large |
 
https://docs.godotengine.org/en/latest/about/list_of_features.html?utm_source=chatgpt.com
 
https://docs.godotengine.org/en/4.5/getting_started/introduction/introduction_to_godot.html?utm_source=chatgpt.com
 
#### 3. Comparaison avec les autres moteurs de jeu
 
C'est ici que Godot devient particulièrement intéressant.
 
**Godot** : Open source · MIT · GDScript et C#
 
Un moteur léger et flexible, particulièrement adapté aux jeux indépendants et aux projets 2D.
 
**Unity** : Propriétaire · C#
 
Un moteur polyvalent, avec un vaste écosystème de plugins, d'assets et de ressources professionnelles.
 
**Unreal Engine** : Propriétaire · C++ et Blueprints
 
Un moteur orienté vers les productions 3D avancées, les environnements réalistes et les projets de grande envergure.
 
**GameMaker** : Propriétaire · GML
 
Un moteur spécialisé dans les jeux 2D, avec un workflow particulièrement accessible.
 
##### Tableau comparatif
 
| Caractéristique | Godot | Unity | Unreal |
|---|---|---|---|
| 2D | Excellent | Très bon | Moins adapté |
| 3D | Bon | Excellent | Excellent |
| Langage principal | GDScript | C# | C++ |
| Programmation visuelle | Via extensions | Via outils complémentaires | Blueprints |
| Open source | Oui | Non | Non |
| Léger | Oui | Moyen | Plus exigeant |
| Personnalisation du moteur | Très élevée | Plus limitée | Élevée |
| Écosystème commercial | Plus petit | Très grand | Très grand |
 
Ces appréciations sont qualitatives : les performances et les possibilités dépendent du projet, de l'équipe et du matériel.
 
##### Les différences fondamentales
 
**1. Architecture**
 
Godot utilise une architecture fondée sur les nœuds et la composition des scènes.
 
Unity utilise principalement des GameObjects auxquels on ajoute des composants.
 
Unreal utilise notamment des Actors, des Components et des Blueprints.
 
Les trois moteurs permettent de créer des architectures modulaires, mais leur manière de les organiser diffère.
 
**2. Langages de programmation**
 
- Godot : GDScript est intégré au moteur, mais C# est également disponible.
- Unity : C# constitue le langage principal.
- Unreal : C++ pour la programmation et Blueprints pour la programmation visuelle.
**3. Philosophie de développement**
 
Godot privilégie la simplicité, la modularité et l'intégration de ses outils dans un environnement unique.
 
Unity privilégie la polyvalence et un vaste écosystème de développement.
 
Unreal privilégie les fonctionnalités graphiques avancées et les outils destinés aux productions 3D professionnelles.
 
**4. Coût et licences**
 
Godot est entièrement gratuit et distribué sous licence MIT. Tu peux modifier le moteur et commercialiser tes jeux sans payer de redevances au moteur.
 
Unity et Unreal ont des modèles commerciaux et des conditions de licence qui leur sont propres.
 
https://docs.godotengine.org/en/latest/about/list_of_features.html?utm_source=chatgpt.com
 
https://docs.godotengine.org/en/stable/getting_started/introduction/godot_design_philosophy.html?utm_source=chatgpt.com
 
https://godotengine.org/features/?utm_source=chatgpt.com
 
#### 4. Avantages et inconvénients de Godot
 
| Avantages | Inconvénients |
|---|---|
| Gratuit et open source | Écosystème plus petit |
| Très performant pour la 2D | 3D moins mature qu'Unreal |
| Léger et rapide à démarrer | Moins de ressources professionnelles |
| Architecture modulaire | Certains systèmes nécessitent des extensions |
| GDScript facile à apprendre | GDScript moins répandu dans l'industrie |
| Personnalisable | Moins de solutions officielles pour les consoles |
 
Un autre point important : open source ne signifie pas automatiquement meilleur ou plus performant. Cela signifie surtout que tu peux examiner, modifier et redistribuer le moteur selon les conditions de sa licence.
 
#### 5. Dans quels cas utiliser Godot ?
 
Voici quelques exemples de projets adaptés à chaque moteur.
 
**Godot** : Roguelikes, jeux de plateforme, RPG 2D, jeux indépendants.
 
**Unity** : Jeux multiplateformes, jeux mobiles, simulations et projets commerciaux variés.
 
**Unreal** : Jeux AAA, monde ouvert, environnements photoréalistes.
 
**GameMaker** : Jeux 2D, arcade, plateforme et pixel art.
 
#### 6. Est-ce que Godot vaut la peine d'être appris ?
 
Oui, particulièrement si tu souhaites développer tes compétences en programmation de jeux.
 
Puisque tu connais déjà C#, tu as deux possibilités :
 
- Apprendre GDScript : tu découvriras la philosophie propre à Godot et profiteras de son intégration native.
- Utiliser C# : tu pourras réutiliser tes connaissances en programmation orientée objet et tes habitudes de développement.
Je te conseillerais de commencer avec GDScript, même si tu connais C#. Cela te permettra de comprendre les mécanismes propres au moteur plutôt que de simplement transposer tes habitudes d'un autre environnement.
 
Pour apprendre, voici les ressources officielles :
 
- [Télécharger Godot.](https://godotengine.org/)
- [Documentation officielle.](https://docs.godotengine.org/en/stable/?utm_source=chatgpt.com)
- [Fonctionnalités de Godot.](https://godotengine.org/features/?utm_source=chatgpt.com)
- [Code source sur GitHub.](https://github.com/godotengine/godot?utm_source=chatgpt.com)
#### 7. Résumé
 
Godot n'est pas simplement une alternative gratuite à Unity ou Unreal. Il possède sa propre philosophie de développement.
 
Son architecture repose sur la composition de nœuds, les scènes réutilisables et les signaux. Cette approche permet de développer des projets modulaires sans nécessairement construire des systèmes complexes.
 
Mon avis : si ton objectif est de développer des jeux indépendants, des RPG, des jeux 2D ou des projets expérimentaux, Godot est un excellent choix. Pour une production 3D photoréaliste de grande envergure, Unreal serait généralement plus approprié.
 
Une distinction importante à retenir : apprendre Godot ne signifie pas seulement apprendre GDScript. Tu apprends également une architecture de moteur de jeu, des systèmes de rendu, de physique, d'animation et de gestion des ressources.

{{% /expand %}}
 
## Comparaison méthodologique
 
**Voici un tableau comparant le résultat de Claude, celui de ChatGPT avec le même prompt et une recherche manuelle**
 
| Critère | Claude (Sonnet 5.5, medium) | ChatGPT | Recherche manuelle |
|---|---|---|---|
| Temps requis | 1 minute | 1 minute | ~15 minutes |
| Longueur et structure | Réponse courte, sections thématiques | Réponse longue, 7 sections, exemple de code, plusieurs tableaux | Longs articles : (https://www.logiscool.com/fr-ch/blog/coding-tech/learn-the-5-most-important-features-of-godot-engine-with-us) (https://godotengine.org/features/) |
| Sources affichées | 2 URL distinctes (blogue des versions, page de la 4.3) | Plusieurs URL, dont certains en double | Toutes connues, puisque ouvertes directement |
| Part de l'information sourcée | faible : licence, langages, tableau comparatif et limites viennent de la mémoire du modèle | sources avec photos et code | 100 % |
| Distinction mémoire / sources | Oui, indiquée dans le texte (« d'après mes connaissances générales ») | Aucune distinction dans le texte | Sans objet |
| Versions de Godot citées | 4.6 / 4.6.1 (actuelle), 4.3 (rendu) | 4.5 (rendu), aucune version actuelle indiquée | à compléter |
| Thèmes présents | Nœuds, scènes, signaux, langages, rendu, éditeur, limites, export console et web | Nœuds, scènes, scripts, signaux, 2D, 3D, animation, shaders, débogage, export, rendu, cas d'usage | Même que ChatGPT, incluant le réseau, financement, version actuelle |
| Thèmes absents | Physique, animation, réseau, Godot 3 contre 4, financement | Réseau, Godot 3 contre 4, financement, version actuelle | Sans objet |
| Personnalisation | Aucune | Oui, dépendamment des anciens chats, la réponse va varier | Sans objet |
| Opinion du modèle | Non, constats et invitation à vérifier | Oui (« Mon avis », conseil de commencer par GDScript) | Sans objet |
| Exactitude (après vérification) | Quelques anciennes informations | Plus précis que Claude, mais un peu hors-date | Sans objet |
| Actualité | 4.6 | Aucune | 4.7 (https://godotengine.org/releases/4.7/) |
 
## Source pivot

| Élément | Valeur |
|---|---|
| Source retenue | [Godot's design philosophy](https://docs.godotengine.org/en/stable/getting_started/introduction/godot_design_philosophy.html) |
| Complément | [Overview of Godot's key concepts](https://docs.godotengine.org/en/stable/getting_started/introduction/key_concepts_overview.html) |
| Auteur | Équipe et communauté de Godot (documentation officielle) |
| Version de la documentation | stable (noter la version affichée lors de la consultation) |
| Date de consultation | 2026-12-01 |
| Trouvée par | ChatGPT (liens cités dans sa réponse) |

| Thème des LLM | Couvert par la source ? | Plus de détails ? |
|---|---|---|
| Nœuds et scènes | Oui (pivot et complément) | Oui : héritage de scènes, et les nœuds ne fonctionnent pas comme les composants d'autres moteurs |
| Signaux | Oui (complément) | Non : même niveau que les LLM, avec le patron Observer |
| Langages | Partiel | Oui : GDScript, C#, GDExtension |
| 2D native (pixels) | Oui | Oui : moteurs 2D et 3D séparés |
| Éditeur construit avec le moteur | Oui | Oui : annotation @tool, éditeur en C++ |
| Licence MIT | Oui | Oui : aucune contrainte sur les jeux créés |
| Rendu (Forward+, Mobile, Compatibility) | Non | Sans objet (autre page à trouver) |
| Export | Non | Sans objet (autre page à trouver) |
| Comparaison avec les autres moteurs | Non (la page l'exclut explicitement) | Sans objet |


 
## Le corpus pour les notes de cours
 
https://docs.godotengine.org/en/stable/
 
Cette source est choisie parce qu’il s’agit de la documentation officielle de Godot.
 
## Quelques sources réseaux sociaux / chaîne YouTube
 
Tutoriel de jeu vidéo : https://www.youtube.com/watch?v=LOhfqjmasi0
 
Godot 4 Crash Course : https://youtube.com/playlist?list=PL4cUxeGkcC9iHCXBpxbdsOByZ55Ez4bgF&si=yoRbOh19O-eYBpcw

### Communautés officielles

Godot Forum: https://forum.godotengine.org/

Discord: https://discord.gg/godotengine

Reddit: https://www.reddit.com/r/godot

### Réseaux sociaux officiels

Bluesky: https://bsky.app/profile/godotengine.org

Mastodon: https://mastodon.gamedev.place/@godotengine

YouTube: https://www.youtube.com/c/GodotEngineOfficial

Twitch: https://www.twitch.tv/godotengine_official

### Communautés soutenues par les utilisateurs

Forums: https://godotforums.org/

Programming.Dev: https://programming.dev/c/godot

Godot Café: https://discord.gg/4JBkykG