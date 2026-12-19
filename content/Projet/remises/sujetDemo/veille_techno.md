+++
title = "Veille technologique"
weight = 1
+++

## Objectif de la veille technologique

Maintenir un contenu de cours actuel sur l'architecture des processeurs (avec un focus sur le pipeline, la hiérarchie mémoire et RISC-V) en combinant l'exploration assistée par LLM, la vérification rigoureuse des sources et le suivi de la communauté technique, tout en conservant un contrôle éditorial strict.

## Premiers prompts et réponse avec un LLM

* **Outil, modèle et mode :** Gemini (modèles **Hydrogen** et **Neon**), utilisé pour cartographier les axes d'apprentissage et explorer le fonctionnement interne des processeurs.
* **Démarche de requêtage :** Éviter les demandes vagues de type *« fais-moi un cours sur... »* au profit de requêtes ciblées sur l'anatomie du CPU, les étapes du pipeline, la gestion de la mémoire (hiérarchie, cache, politiques d'écriture) et l'écosystème RISC-V.
* **Synthèse et discussion :**
  * La réponse initiale structure bien les grands thèmes (composants, exécution, mémoire, familles de CPU), mais reste synthétique sur les cas limites matériels (aléas, cohérence, détails de spécification).
  * Par rapport à mes connaissances préalables, elle aide surtout à organiser la progression pédagogique et à identifier des outils pratiques comme le simulateur Ripes.

## Audit des citations et vérification des sources

Avant d'intégrer une information dans les notes de cours, chaque source est vérifiée pour distinguer une explication pédagogique fidèle d'une simplification ou d'une extrapolation :

* **Simulateur RISC-V (Hackster.io, *Ripes RISC-V Simulator*) :** `https://www.hackster.io/patrick-fitzgerald2/ripes-risc-v-simulator-9c8a51` : utile pour visualiser le chemin de données, les registres et l'exécution d'instructions ; à croiser avec la documentation du projet ou la spécification RISC-V pour les détails d'ISA.
* **Utilisation de Ripes :** `https://www.youtube.com/watch?v=rlB8aeXDpc0` : démonstration pas à pas du simulateur, utile pour préparer la prise en main de l'atelier.
* **Fonctionnement CPU :** `https://youtu.be/Fs9WVyb2Ols?si=dlzDR-OrXCfXinca`
* **Histoire des CPU :** `https://www.youtube.com/watch?v=rALIaNYejHc`
* **Grandes familles de CPU :** `https://www.youtube.com/watch?v=7xWaijDmKDY`
* **Hiérarchie mémoire :** `https://www.youtube.com/watch?v=7yrK_9PderQ`
* **Fonctionnement mémoire (cache) :**
  * `https://www.youtube.com/watch?v=zF4VMombo7U`
  * `https://www.redhat.com/en/blog/cpu-components-functionality`
  * `https://www.0xkato.xyz/How-CPU-Caches-Work/`
* **Politique d'écriture (cache) :** `https://www.youtube.com/watch?v=wfVy85Dqiyc`
* **Inspiration de l'atelier :** `https://www.youtube.com/watch?v=G3d9GVcdg0Y`

## Comparaison méthodologique

* **LLM vs moteur de recherche classique :** Le LLM accélère la structuration d'un sujet large et reformule des concepts abstraits, mais peut lisser des nuances techniques ; un moteur de recherche permet d'accéder directement aux pages techniques, discussions et documents originaux.
* **LLM vs documentation officielle et dépôts GitHub :** Les documentations officielles, manuels d'architecture et dépôts de simulateurs/noyaux font foi sur les règles exactes (registres, encodage, comportements matériels), là où le LLM fournit surtout une carte mentale et des pistes d'exploration.
* **Comparaison inter-modèles :** Croiser les réponses des modèles **Hydrogen** et **Neon** aide à repérer les angles morts et à tester la stabilité des explications.

## Source pivot

* **Ressource pivot retenue :** le **simulateur RISC-V Ripes** (`https://www.hackster.io/patrick-fitzgerald2/ripes-risc-v-simulator-9c8a51`), complété par les vidéos ciblées sur le CPU, la hiérarchie mémoire, le cache et les politiques d'écriture.
* **Justification :** les informations fournies par l'IA sur ce site correspondent à mes besoins et, après vérification du site, toutes les informations nécessaires y figurent. Le simulateur peut aussi être installé depuis le dépôt GitHub : `https://github.com/mortbopet/Ripes/releases`.
* **Rôle dans la veille :** sert de point d'ancrage concret pour relier la théorie (étapes d'exécution, registres, hiérarchie mémoire) à une observation visuelle et expérimentale.

## Corpus pour les notes de cours

* **Sources primaires et techniques visées :** spécifications officielles d'architecture (notamment RISC-V), documentations de simulateurs et notes de cours académiques sur l'architecture des ordinateurs et la mémoire.
* **Justification du choix :** privilégier des sources stables, vérifiables et techniquement précises pour éviter les approximations des résumés automatiques ou des contenus purement promotionnels.

## Réseaux sociaux, chaînes YouTube et suivi de la communauté

* **Chaînes YouTube de vulgarisation et d'architecture matérielle :** utilisées pour suivre les explications visuelles sur le CPU, son histoire et ses familles, la hiérarchie mémoire, le cache et ses politiques d'écriture (`Fs9WVyb2Ols`, `rALIaNYejHc`, `7xWaijDmKDY`, `7yrK_9PderQ`, `zF4VMombo7U`, `wfVy85Dqiyc`), ainsi que la prise en main de Ripes (`rlB8aeXDpc0`) et l'inspiration de l'atelier (`G3d9GVcdg0Y`).
* **Veille communautaire (hors annonces marketing) :**
  * Forum d'architecture des ordinateurs : `https://www.reddit.com/r/computerarchitecture/`
  * Forum RISC-V : `https://www.reddit.com/r/RISCV/`
