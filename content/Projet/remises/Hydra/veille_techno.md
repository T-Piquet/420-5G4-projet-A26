+++
title = "Veille technologique"
weight = 1
+++

# Live coding graphique avec Hydra

## Premier prompt LLM utilisé

Pour mettre à jour mes connaissances sur le sujet, j'ai choisi d'utiliser l'outil **Perplexity** afin de comparer ses réponses avec une recherche manuelle directe dans des sites web officiels d'Olivia Jack et d'autres sites web utiles.

**Perplexity** *(version 2.106.0)* est utilisé en mode de recherche web. C'est un moteur de recherche avec modèle LLM.

### Premier Prompt : Architecture

**Prompt envoyé :**

> *Comment fonctionne l'architecture technique d'Hydra d'Olivia Jack?*

<div style="background-color: rgba(139, 92, 246, 0.12); padding: 20px">

**Réponse de Perplexity :**

L'architecture technique d'Hydra repose sur un moteur JavaScript qui compile du code en shaders GLSL/WebGL, organisé en chaînes de fonctions inspirées des synthétiseurs modulaires analogiques.

##### Vue d'ensemble

* Hydra est un synthétiseur vidéo programmable en direct (« live code-able video synth ») qui s'exécute directement dans le navigateur.

*  Écrit en JavaScript et compile vers WebGL sous le capot

* La syntaxe s'inspire de la synthèse modulaire analogique, où l'enchaînement de transformations génère le résultat visuel

##### Structure logicielle : quatre dépôts

Hydra est composé principalement de quatre dépôts: 

* **hydra (ou hydra-editor)** : la page web contenant l'éditeur de code.

* **hydra-synth** : le « moteur » qui traite votre code Hydra et produit du code GLSL (shaders). C'est le cœur technique, distribué aussi comme module npm autonome.

* **hydra-server** : un programme backend pour la signalisation (signaling) et le stockage de la galerie.

* **l10n** : les fichiers de traduction de l'interface.

##### Modèle modulaire : sources -> transformations -> sortie

La logique de programmation suit le paradigme modulaire: au lieu de connecter des modules avec des câbles, on connecte des fonctions JavaScript avec des points et des appels; les arguments numériques jouent le rôle des boutons (knobs) des modules.

1. **Une source** générant un signal vidéo : `osc()`, `shape()`, `noise()`.

2. **Des transformations** de géométrie de couleur: `.rotate()`, `.kaleid()`, `.pixelate()`.

3. **Une sortie** : `.out()`, qui connecte la chaine à l'écran

</div>

### Deuxième prompt : Dépôt GitHub

*Prompt envoyé :*

> *Quel est l’état actuel des dépôts GitHub  et les sites web Officiels d’Hydra et quelles sont les mises à jour récentes?*

<div style="background-color: rgba(139, 92, 246, 0.12); padding: 20px">

**Réponse de Perplexity :**

Je n'ai pas trouvé de mise à jour récente pour les dépôts officiels d'Hydra (Olivia Jack). La seule trace de l'organisation [hydra-synth](https://github.com/orgs/hydra-synth/repositories) indique une dernière modification du dépôt hydra-synth.github.io le 22 juin 2025, et la page de documentation a été publiée le 10 juin 2025 . Les autres résultats concernent des projets homonymes (thc-hydra, ja7ad/hydra, hydralauncher). [github](https://github.com/orgs/hydra-synth/repositories)

Pour vérifier l'état actuel, consultez directement [github.com/hydra-synth/hydra](https://github.com/hydra-synth/hydra) et le site officiel [hydra.ojack.xyz](https://hydra.ojack.xyz/docs/), car mes résultats ne permettent pas de confirmer l'activité la plus récente.

</div>

___

### L'analyse de Perplexity

La réponse de Perplexity à la question que je lui ai posée, explique bien en général la base et la structure d'Hydra d'Olivia Jack. Les explications sont simples et listent efficacement les différents dépôts (la structure) pour mieux développer le JavaScript ainsi que la logique modulaire (sources, transformations et sortie) de son fonctionnement. De plus, comme les pages consultées affichent leur date de dernière mise à jour, l'IA s'appuie bien sur les informations les plus récentes du site officiel d'Olivia Jack.

Par contre, la réponse reste assez de base sur le fonctionnement de WebGL et ne donne pas d'exemple. Il faut donc aller voir la documentation pour avoir d'autres détails (comme d'autres fonctions, variables et paramètres) et le dépôt `hydra-synth` pour mieux comprendre les détails.

___

### Comparaison entre la recherche manuelle et le modèle LLM

##### Site Web officiel

La recherche manuelle directe sur le site web d'Olivia Jack est un peu plus **compliquée** à naviguer pour quelqu'un qui débute avec Hydra. Pour aller plus **en profondeur** sur ce sujet et voir des exemples concrets, il faut souvent chercher sur d'autres pages ou dépôts GitHub liés à Olivia Jack.

Perplexity simplifie cette première étape de recherche en regroupant directement les informations essentielles au même endroit. Par contre, pour tester du vrai code ou vérifier les détails techniques précis, revenir sur la documentation officielle et GitHub reste nécessaire.

##### GitHub

Lors d'une recherche manuelle, on trouve l'organisation d'hydra-synth sur GitHub, qui regroupe des dépôts comme `hydra`, `hydra-synth`, `hydra-extensions` et plusieurs d'autres. Dans le dépôts `hydra`, la dernière modification remonte à 2025. Ce dépôt toutefois actif avec deux pull-request, dont une récente datant du 25 avril 2026.

De son côté, le modèle LLM trouve une dernière modification du dépôt `hydra-synth.github.io` le 22 juin 2025, et de sa page de documentation le 10 juin 2025. La date affichée sur GitHub ne correspond toutefois pas à ce que l'IA a écrit. L'IA ne voit pas les modifications récentes apportées par les collaborateurs d'Hydra ni les pull requests, ce qui donne l'impression que le dépôt GitHub n'est pas à jour.

Les recherches manuelles dans l'organisation `hydra-synth` permettent d'obtenir des dates plus précises.

___

### Source pivot

Oui, une ressource officielle principale reprend et détaille la synthèse générée par Perplexity :

**Le portail de documentation officiel (`https://hydra.ojack.xyz/docs/`) :** C'est le guide de référence d'Olivia Jack. Il confirme l'architecture globale résumée par l'IA (JavaScript compilé vers WebGL et logique inspirée des synthétiseurs modulaires analogiques) tout en ajoutant des tutoriels pas-à-pas et des exemples de code exécutables directement dans le navigateur.

___

### Sources pour les notes de cours

Pour mon corpus sur Hydra, j'ai choisi **quatre** sites qui se complètent bien pour comprendre l'outil. D'abord, le *Hydra Book* est un guide **détaillé** avec des exemples modifiables pour tester directement les effets visuels.

Ensuite, la documentation officielle v2 est moins **détaillée** que le *Hydra Book*, mais c'est un bon point de départ pour voir comment Hydra fonctionne et c'est très utile pour le début des notes de cours et pour les **débutants**.

Pour aller plus en profondeur sur Hydra, on peut chercher des fonctions précises dans le code, comme *initVideo*. La page des fonctions est très pratique pour **mieux comprendre le fonctionnement d'Hydra**.

Enfin, la page *Wikipédia* sur le Sandin Image Processor aide à comprendre l'histoire derrière l'outil, afin de donner un bon **contexte** dans les notes de cours.

___

## Sources réseaux sociaux

### Introduction to Hydra (Flor de Fuego & Naoto Hieda)

{{< youtube TMRooK2c8Is >}}

Pour voir comment Hydra est utilisé dans la vraie vie et par sa communauté, loin d'une simple pub ou d'une présentation commerciale, l'atelier Introduction to Hydra sur YouTube est un super exemple. Il est animé par Flor de Fuego — professeure d'art et collaboratrice sur Hydra — aux côtés de Naoto Hieda, qui était alors étudiant en art et qui est aussi un collaborateur sur Hydra, aidant tous deux à faire une introduction accessible à l'outil. Ensemble, ils expliquent de façon simple et concrète ce qu'est le live coding visuel, comment on relie les fonctions entre elles un peu comme sur un synthétiseur modulaire, et comment les débutants peuvent commencer à expérimenter sans se compliquer la vie, simplement en changeant des chiffres ou en lançant une ligne de code en direct pour voir tout de suite ce que ça donne à l'écran. En plus des exemples concrets et pratiques — comme l'utilisation de solid, gradient ou shape, l'ajout d'une webcam ou l'essai de différents modes de mélange — la vidéo montre aussi très bien l'ambiance et l'esprit de la communauté autour d'Hydra : créer à distance ensemble, partager des ressources libres, s'entraider sur des espaces comme Discord, et discuter honnêtement de ce que l'outil peut faire ou non dans des projets réels.

### Olivia Jack - Hydra, Live Coding Visuals in the Browser

{{< youtube cw7tPDrFIQg >}}

Cette conférence d'Olivia Jack, la créatrice d'Hydra, est une excellente ressource pour comprendre non seulement comment utiliser l'outil, mais surtout pourquoi il a été conçu. Elle y présente sa démarche artistique et technique, en expliquant comment Hydra s'inspire des synthétiseurs vidéo analogiques modulaires, du routage de signaux et des boucles de rétroaction pour transformer des chaînes de fonctions JavaScript en shaders exécutés en temps réel sur la carte graphique. à travers des démonstrations en direct mêlant oscillateurs, webcam, flux vidéo externes et réactivité audio, cette vidéo offre un éclairage précieux sur la philosophie derrière le live coding visuel, l'expérimentation et le partage communautaire sur le web.
___

### Synthèse

Cette veille technologique permet aux programmeurs d'explorer une approche créative et visuelle avec les mouvements, les couleurs, les images et d'autres effets en direct. Les sources consultées comme documentation officielle, guides, historique et vidéo communautaire, aident à mieux comprendre le *live coding* avec Hydra, tout en montrant qu'il faut vérifier les réponses de l'IA avec les vraies ressources du projet.


