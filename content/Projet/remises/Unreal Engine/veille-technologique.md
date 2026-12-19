+++
title = "Veille technologique Unreal Engine"
weight = 1
+++

Pour commencer notre recherche, nous allons commencer par comprendre c'est quoi Unreal Engine, quelques concepts de base et ses points et ses points faible en utilisant un modele LLM(Claude). L'objectif de ce premier prompt est d'etablir une connaissance sur le sujet avant d'avancer plus loin.

## Première requête

Voici le premier prompt envoye a Claude: 

> [!info] 
> Qu'est-ce qu'Unreal Engine? Explique moi les concepts de base et les points fort et faible

## Réponse initiale

### 1. Qu'est-ce qu'Unreal Engine ?

Unreal Engine (UE) est un moteur de jeu 3D développé par Epic Games, l'entreprise derrière Fortnite. Il sert à créer des jeux vidéo et des applications 3D en temps réel. Le cinéma, l'architecture, l'automobile et la simulation l'utilisent aussi.

- Version actuelle : Unreal Engine 5.8, sortie en juin 2026. Epic la présente comme la dernière version majeure prévue de l'UE5, puisque l'entreprise intensifie le travail sur l'UE6.
- Langages : C++ et Blueprints, un système de programmation visuelle par nœuds.
- Coût : gratuit pour les étudiants, les enseignants, les amateurs et les entreprises qui gagnent moins d'un million de dollars par année.

### 2. Les concepts de base

| Concept | Explication simple |
| --- | --- |
| Project | Le dossier qui contient tout le jeu. Il regroupe plusieurs dossiers sur le disque, comme Blueprints et Materials. |
| Level (Map) | Une scène du jeu, par exemple un niveau ou un menu. |
| World | Le conteneur de tous les Levels du jeu ; il gère leur chargement progressif et la création des Actors dynamiques. |
| Actor | Tout objet placé dans un niveau : mur, lumière, joueur, caméra. On peut le créer ou le détruire par code, en C++ ou en Blueprints. |
| Component | Une pièce qui donne une capacité à un Actor. Un Actor est un conteneur de Components, et ce sont eux qui déterminent comment il bouge, comment il s'affiche, etc. |
| Tick | La mise à jour d'un Actor, à chaque image ou à un intervalle choisi. |
| Blueprint | Un langage de script visuel à base de nœuds, qui permet de créer du gameplay sans écrire de code. |
| Content Browser | L'explorateur des fichiers du projet : modèles, textures, sons, Blueprints. |


### 3. Points forts

- **Qualité graphique :** c'est la référence pour le rendu 3D réaliste. Même un forum de développeurs critique reconnaît que l'UE5 reste en tête de l'industrie en technologie visuelle grâce à Lumen et Nanite.
- **Blueprints :** on peut créer un jeu complet sans écrire de code, ce qui aide beaucoup les débutants à comprendre la logique.
- **Code source accessible :** la licence gratuite donne accès au code source, ce qui permet de modifier le moteur.
- **Licence avantageuse :** pour les jeux, aucune redevance n'est due sur le premier million de dollars de revenus.
- **Outils intégrés complets :** animation, physique, effets visuels (Niagara), multijoueur et cinématiques, sans plugins externes.
- **Évolution rapide :** la 5.8 fait passer en production MegaLights, Audio Insights, Dataflow, Live Link Hub, Iris et Movie Render Graph.
- **Formation gratuite :** plus de 20 cours professionnels sont offerts gratuitement sur l'Epic Developer Community.
- **Débouchés :** moteur très utilisé par les grands studios. Halo Studios, par exemple, a abandonné son moteur maison Blam! pour l'UE5.

### 4. Points faibles

- **Courbe d'apprentissage :** Unreal est généralement plus difficile à apprendre que Unity et Godot, et le C++ allonge les temps de compilation. Pour un vrai débutant en programmation, plusieurs comparatifs recommandent plutôt Godot.
- **Performances des jeux (stuttering) :** plusieurs jeux sous UE5 ont eu des problèmes de performance. Le phénomène principal, le shader stuttering, se produit quand le moteur doit compiler un nouveau shader juste avant de s'en servir, ce qui provoque un ralentissement. Epic a répondu avec le PSO precaching. L'UE5.8 ajoute aussi le support de l'Advanced Shader Delivery de Microsoft.
- **Matériel exigeant :** l'éditeur demande un ordinateur puissant (bonne carte graphique, beaucoup de RAM et d'espace disque). Les projets pèsent vite plusieurs dizaines de Go.
- **Moins adapté à la 2D et aux petits jeux mobiles :** Unity et Godot sont plus légers et plus simples pour ces projets.
- **Blueprints difficiles à maintenir :** les gros graphes deviennent illisibles, et ce sont des fichiers binaires qui se gèrent mal dans Git.
- **Transition vers l'UE6 :** Epic a lancé le chantier de l'UE6, qui fusionnera Unreal Engine et UEFN en un seul moteur. Une partie de ce qu'on apprend aujourd'hui pourrait donc changer.

### Conclusion

Unreal Engine est le moteur le plus puissant pour la 3D réaliste, et il est gratuit pour apprendre. En échange, il est plus lourd et plus complexe que ses concurrents. Pour un débutant, la meilleure approche est de comprendre la hiérarchie Level → Actor → Component, puis de programmer avec les Blueprints avant de passer au C++.

## Analyse du premier prompt

Claude nous a bien résumé ce qu'est Unreal Engine. L'explication nous indique brièvement ce qu'est Unreal Engine et comment il fonctionne. Elle nous présente aussi ses points forts et ses points faibles. Cependant, Claude ne nous a pas donné assez d'informations sur la façon de programmer un jeu de base. Il n'a pas non plus beaucoup détaillé les concepts.

## Sources retenues pour les notes de cours

Pour élaborer nos notes de cours, nous avons sélectionné plusieurs sources officielles d'Epic Games, chacune apportant une contribution spécifique aux concepts présentés. L'introduction générale sur Unreal Engine s'appuie sur la [documentation officielle d'Epic](https://dev.epicgames.com/documentation/en-us/unreal-engine), la source la plus fiable et la plus à jour sur le moteur. Pour la partie pratique, nous nous sommes inspirés du cours [Your First Hour in Unreal Engine](https://dev.epicgames.com/documentation/en-us/unreal-engine/first-hour-in-unreal-engine), conçu pour les débutants complets. L'ensemble de ces sources a été retenu pour leur fiabilité, leur mise à jour régulière et leur cohérence avec le niveau attendu dans un cours d'introduction à Unreal Engine.

## Documentation officielle d'Unreal Engine

Lien : https://dev.epicgames.com/documentation/en-us/unreal-engine

La documentation officielle d'Unreal Engine est publiée et maintenue par Epic Games, l'entreprise qui développe le moteur. Elle est mise à jour à chaque nouvelle version et couvre maintenant Unreal Engine 5.8. Elle regroupe l'ensemble des informations nécessaires pour utiliser le moteur : l'installation, l'interface de l'éditeur, les concepts de base, la programmation avec les Blueprints et le C++, le rendu graphique, l'animation et les nouveautés de chaque version. La section « Understanding the Basics » s'adresse aux débutants et explique le vocabulaire essentiel du moteur, comme les Actors, les Components, les Levels et les Blueprints. Chaque page renvoie aussi vers des pages plus détaillées, ce qui permet d'approfondir un sujet au besoin.


## Cours vidéo : Your First Hour in Unreal Engine

Lien : https://dev.epicgames.com/documentation/en-us/unreal-engine/first-hour-in-unreal-engine

Ce cours vidéo officiel d'Epic Games s'adresse aux débutants complets, même à ceux qui n'ont jamais programmé. En environ une heure, on suit la création d'un petit jeu du début à la fin. Le cours commence par l'installation du moteur et la création d'un projet, puis montre comment se déplacer dans le viewport. On apprend ensuite à créer une lampe de poche pour le joueur, des pièces à ramasser avec les Blueprints, un affichage à l'écran (HUD) et un écran de fin de partie. La dernière étape montre comment exporter le jeu pour le partager. Ce qui est intéressant, c'est que chaque concept est appliqué directement dans un vrai projet, au lieu d'être seulement expliqué en théorie.

## Synthèse

Cette veille technologique nous a permis de mieux comprendre ce qu'est Unreal Engine, son fonctionnement et la façon de l'utiliser pour créer un jeu. Les ressources consultées (réponse d'un LLM, documentation officielle, cours vidéo) nous ont offert un ensemble cohérent d'explications, allant des concepts de base du moteur jusqu'à la création d'un premier jeu. La réponse de Claude nous a donné une vue d'ensemble rapide, et la documentation d'Epic nous a permis de vérifier et d'approfondir les informations. Le cours Your First Hour in Unreal Engine nous a montré concrètement comment programmer un jeu de base.
