+++
title = "Veille technologique"
weight = 1
+++

# La technologie Blockchain

## 1. Introduction et choix du sujet

Au départ, notre objectif était d'apprendre à développer une blockchain à partir de zéro en utilisant le langage de programmation Rust. Cependant, après avoir commencé nos recherches, nous avons décidé de concentrer notre projet sur la technologie blockchain elle-même plutôt que sur un langage de programmation particulier.

En effet, avant de pouvoir développer une blockchain, il est important de comprendre les mécanismes qui permettent son fonctionnement, notamment la cryptographie, le chaînage des blocs, la décentralisation et les mécanismes de consensus.

Notre objectif est donc de comprendre comment fonctionne une blockchain, comment elle assure l'intégrité de ses données, quels problèmes elle permet de résoudre et quelles sont ses limites. Nous souhaitons également découvrir ses différentes applications dans le monde informatique, au-delà des cryptomonnaies.

## 2. Premier prompt LLM utilisé

Pour commencer notre recherche, nous avons utilisé un modèle de langage afin d'obtenir une première idée des connaissances nécessaires à la compréhension de la blockchain.

**Outil utilisé initialement :** ChatGPT (OpenAI).

**Modèle, version et mode initial :** non documentés.

Voici le premier prompt que nous avions envoyé :

> [!info]
> Imagine que tu es un élève qui ne connait rien sur blockchain et sur rust. Maintenant imagine que tu dois apprendre comment faire une blockchain en rust afin de pouvoir enseigner un autre group d'élèves dans 2 semaines. Comment accomplirais-tu cela?

### Résumé de la réponse initiale du modèle

Le modèle nous avait proposé de diviser notre apprentissage en plusieurs étapes :

- Comprendre le fonctionnement général d'une blockchain.
- Apprendre les concepts de bloc, de transaction et de hachage.
- Comprendre le fonctionnement de SHA-256.
- Comprendre le rôle du hash du bloc précédent.
- Découvrir le bloc de genèse (*Genesis Block*).
- Comprendre la preuve de travail (*Proof of Work*).
- Apprendre les bases du langage Rust.
- Développer une blockchain simplifiée.
- Vérifier l'intégrité de la chaîne en simulant une modification des données.

Cette première réponse nous a permis d'identifier plusieurs concepts fondamentaux de la blockchain. Cependant, une partie importante de la réponse concernait l'apprentissage de Rust, ce qui ne correspond plus à notre objectif actuel.

## 3. Réorientation de la recherche

À la suite de notre changement de sujet, nous avons recentré notre recherche sur les fondements théoriques et les applications de la blockchain.

**Outil utilisé pour cette nouvelle recherche :** ChatGPT, GPT-6.2, avec accès à la recherche web.

**Date :** 14 décembre 2026.

**Mode de raisonnement :** non documenté.

La question de recherche reformulée pour orienter cette nouvelle étape est la suivante :

> [!info]
> Quels sont les concepts fondamentaux qu'un étudiant en informatique doit maîtriser pour comprendre le fonctionnement des blockchains sans se concentrer sur un langage de programmation particulier ? Quels sont les principaux mécanismes de sécurité, les mécanismes de consensus, les applications concrètes et les limites de cette technologie ? Identifie également des sources fiables permettant d'approfondir chacun de ces concepts.

### Résultat de la nouvelle recherche assistée par l'IA

Les principaux sujets identifiés sont les suivants :

| Concept | Importance dans l'apprentissage |
| :--- | :--- |
| Historique de la blockchain | Comprendre son apparition et les problèmes qu'elle cherche à résoudre. |
| Registre distribué | Comprendre comment les données peuvent être conservées par plusieurs participants. |
| Structure d'un bloc | Identifier les différentes informations contenues dans un bloc. |
| Bloc de genèse | Comprendre le point de départ d'une blockchain. |
| Fonctions de hachage | Comprendre comment vérifier l'intégrité des données. |
| SHA-256 | Étudier un exemple concret de fonction de hachage cryptographique. |
| Chaînage des blocs | Comprendre comment les blocs sont reliés entre eux. |
| Arbres de Merkle | Comprendre comment vérifier efficacement l'inclusion de transactions. |
| Cryptographie asymétrique | Comprendre le rôle des clés publiques et privées. |
| Signatures numériques | Comprendre comment vérifier l'autorisation d'une transaction. |
| Réseau pair-à-pair (P2P) | Comprendre la communication entre les participants. |
| Proof of Work (PoW) | Étudier le mécanisme utilisé notamment par Bitcoin. |
| Proof of Stake (PoS) | Étudier une autre approche utilisée notamment par Ethereum. |
| Double dépense | Comprendre un problème fondamental des monnaies numériques. |
| Attaque des 51 % | Comprendre certains risques liés à la concentration de la puissance de calcul. |
| Smart Contracts | Découvrir les programmes exécutés sur certaines blockchains. |
| Types de blockchains | Distinguer les réseaux publics et ceux à accès restreint. |
| Limites de la blockchain | Identifier les problèmes de performance, de sécurité et de confidentialité. |

Cette cartographie nous permet de mieux définir l'étendue de notre recherche sans dépendre d'un langage de programmation.

## 4. Analyse critique des réponses du LLM

La première réponse de ChatGPT constituait un bon point de départ. Elle nous a permis d'obtenir rapidement une structure d'apprentissage et d'identifier les notions essentielles.

Cependant, cette réponse présentait certaines limites. Elle se concentrait principalement sur la création d'une blockchain simplifiée et n'abordait pas suffisamment le fonctionnement d'un véritable réseau distribué.

Par exemple, le modèle proposait de modifier une ancienne transaction pour vérifier que la chaîne détectait cette modification. Bien que cette expérience permette de démontrer l'utilité du chaînage des blocs, elle ne suffit pas à prouver qu'une blockchain est réellement sécurisée.

Une personne ayant un contrôle complet sur une chaîne locale pourrait modifier un bloc et recalculer les hashes des blocs suivants. La résistance à la modification dépend donc également des règles de validation, du mécanisme de consensus et de la distribution du réseau.

La première réponse ne détaillait pas non plus suffisamment les signatures numériques, la double dépense, les différents mécanismes de consensus ou les limites de cette technologie.

La nouvelle recherche couvre davantage ces aspects. Toutefois, même lorsqu'un LLM possède un accès à Internet, il reste nécessaire de vérifier ses affirmations à l'aide de sources fiables.

## 5. Audit des citations et vérification des informations

La réponse initiale ne contenait pas de citations précises permettant de vérifier ses affirmations concernant la blockchain. La recherche complémentaire s'appuie donc sur des documents de référence afin de vérifier les concepts proposés par l'intelligence artificielle.

### 5.1. Le chaînage des blocs et la preuve de travail

**Affirmation du LLM :** chaque bloc contient une référence cryptographique au bloc précédent, ce qui permet de détecter une modification des données.

**Source :** [Bitcoin: A Peer-to-Peer Electronic Cash System — Satoshi Nakamoto](https://bitcoin.org/bitcoin.pdf)

La section 4 du livre blanc de Bitcoin présente le chaînage des blocs et explique le fonctionnement de la preuve de travail.

Le document confirme le principe présenté par l'intelligence artificielle. Cependant, il apporte une précision importante : dans Bitcoin, modifier l'historique implique également de refaire le travail cryptographique nécessaire et de concurrencer la chaîne produite par le reste du réseau.

**Conclusion :** l'explication initiale est correcte, mais incomplète concernant les garanties de sécurité.

### 5.2. Les mécanismes de consensus

**Affirmation à vérifier :** la preuve de travail est un mécanisme fondamental du fonctionnement des blockchains.

**Source :** [Ethereum — Consensus mechanisms](https://ethereum.org/developers/docs/consensus-mechanisms/)

La documentation d'Ethereum présente plusieurs approches permettant aux participants d'un réseau de s'accorder sur son état.

Bitcoin utilise la preuve de travail, tandis qu'Ethereum utilise désormais la preuve d'enjeu. La documentation précise également que ces mécanismes doivent être accompagnés de règles permettant de sélectionner la chaîne retenue par le réseau.

**Conclusion :** la preuve de travail est importante pour comprendre Bitcoin, mais elle n'est pas indispensable au fonctionnement de toutes les blockchains.

### 5.3. L'attaque des 51 %

**Affirmation à vérifier :** il est impossible de modifier l'historique de Bitcoin sans posséder la majorité de la puissance de calcul.

**Source :** [Bitcoin Whitepaper — Section 11, Calculations](https://bitcoin.org/bitcoin.pdf)

Cette section présente un modèle probabiliste permettant d'étudier les chances qu'un attaquant rattrape la chaîne honnête.

Un attaquant possédant moins de la moitié de la puissance de calcul conserve une certaine probabilité de réussite. Cette probabilité diminue avec le nombre de confirmations, selon les hypothèses du modèle.

**Conclusion :** il est incorrect d'affirmer qu'une attaque est totalement impossible sous le seuil de 51 %. Il faut plutôt parler de probabilités et de résistance aux attaques.

### 5.4. L'immuabilité des données

**Affirmation à vérifier :** les informations enregistrées dans une blockchain ne peuvent jamais être modifiées.

**Source :** [NIST — Blockchain Technology Overview](https://csrc.nist.gov/pubs/ir/8202/final)

Le NIST présente les blockchains comme des registres conçus pour rendre les modifications détectables et difficiles à réaliser.

Le degré de résistance aux modifications dépend cependant de l'architecture du réseau, de sa gouvernance et de ses mécanismes de sécurité.

**Conclusion :** le terme immuable doit être utilisé avec précaution. Une blockchain n'offre pas une garantie absolue contre toutes les modifications.

## 6. Comparaison méthodologique

L'utilisation d'un LLM et la consultation directe de sources techniques présentent des avantages et des inconvénients différents.

| Critère | Recherche avec un LLM | Recherche documentaire directe |
| :--- | :--- | :--- |
| Rapidité | Permet d'obtenir rapidement une vue d'ensemble. | Demande davantage de temps de lecture. |
| Organisation | Propose facilement un ordre d'apprentissage. | Nécessite de construire soi-même son plan. |
| Fiabilité | Peut produire des erreurs ou des simplifications excessives. | Permet de consulter directement les explications des auteurs. |
| Profondeur | Dépend de la précision des questions posées. | Permet d'approfondir les mécanismes techniques. |
| Actualité | Dépend de l'accès aux sources et de leur sélection. | Permet de vérifier directement les dates de publication et de mise à jour. |
| Vérification | Les affirmations doivent être confirmées. | Les informations peuvent être examinées dans leur contexte original. |

Par exemple, ChatGPT nous avait initialement présenté la blockchain en utilisant l'analogie d'un cahier dans lequel chaque page contient une empreinte de la page précédente.

Cette analogie est intéressante pour introduire le sujet, mais elle ne permet pas à elle seule d'expliquer comment plusieurs ordinateurs indépendants peuvent s'accorder sur un historique commun.

La documentation technique permet d'aller plus loin en présentant les mécanismes cryptographiques et les règles qui assurent le fonctionnement du réseau.

Nous retenons donc une approche complémentaire : utiliser l'intelligence artificielle pour orienter la recherche, puis consulter les documents originaux pour approfondir et vérifier les informations.

Cette comparaison porte sur la recherche documentaire directe, et non sur les résultats d'un deuxième modèle de langage.

## 7. Source pivot : Blockchain Technology Overview

**Titre :** Blockchain Technology Overview — NISTIR 8202

**Organisme :** National Institute of Standards and Technology (NIST).

**Date de publication :** octobre 2018.

**Lien :** https://csrc.nist.gov/pubs/ir/8202/final

Le NIST est un organisme américain spécialisé notamment dans les standards, la recherche scientifique et les technologies de l'information.

Son rapport sur la blockchain constitue une ressource particulièrement pertinente, puisqu'il couvre plusieurs des concepts identifiés lors de notre recherche :

- Les registres distribués.
- Les fonctions de hachage cryptographiques.
- La cryptographie asymétrique.
- Les transactions et les blocs.
- Les mécanismes de consensus.
- Les différents types de blockchains.
- Les contrats intelligents.
- Les limites et les risques associés à cette technologie.

Contrairement au livre blanc de Bitcoin, qui présente principalement une solution de monnaie électronique décentralisée, le rapport du NIST propose une vision plus générale des blockchains.

Nous avons donc retenu ce document comme source pivot pour structurer notre recherche.

Il faut toutefois tenir compte de sa date de publication. Bien que les concepts fondamentaux restent pertinents, certaines informations doivent être complétées par des documentations plus récentes, notamment concernant Ethereum et les évolutions des mécanismes de consensus.

## 8. Corpus des sources retenues pour les notes de cours

### Bitcoin Whitepaper — Satoshi Nakamoto

**Lien :** https://bitcoin.org/bitcoin.pdf

**Type :** source primaire historique, publiée en 2008.

Ce document présente les fondements du protocole Bitcoin. Il sera principalement utilisé pour comprendre l'origine de Bitcoin, la double dépense, la preuve de travail et le fonctionnement d'un réseau pair-à-pair.

### NIST — Blockchain Technology Overview

**Lien :** https://csrc.nist.gov/pubs/ir/8202/final

**Type :** rapport technique institutionnel.

Cette ressource sera utilisée pour présenter les concepts généraux des blockchains et leurs différentes architectures. Elle constitue notre principale référence théorique.

### Ethereum — Documentation officielle

**Lien :** https://ethereum.org/developers/docs/

**Type :** documentation technique du projet Ethereum.

Cette documentation sera utilisée pour approfondir la preuve d'enjeu, les contrats intelligents et les applications décentralisées.

Elle permettra également de comparer Ethereum et Bitcoin afin de montrer que les blockchains ne fonctionnent pas toutes de la même manière.

### Ethereum — Consensus mechanisms

**Lien :** https://ethereum.org/developers/docs/consensus-mechanisms/

**Type :** documentation technique spécialisée.

Cette page permettra d'approfondir les différences entre la preuve de travail et la preuve d'enjeu ainsi que les règles de sélection de la chaîne.

### MIT — How Blockchain Works

**Lien :** https://blockchain.mit.edu/how-blockchain-works/

**Type :** ressource pédagogique interactive.

Cette ressource permet de visualiser progressivement le fonctionnement des fonctions de hachage, des blocs et des registres distribués.

Elle constitue une source complémentaire intéressante pour comprendre les mécanismes de la blockchain sans devoir apprendre un nouveau langage de programmation.

## 9. Sources communautaires et chaînes YouTube

### 3Blue1Brown — But how does bitcoin actually work?

**Lien :** https://www.youtube.com/watch?v=bBC-nXj3Ng4

Cette vidéo présente les fondements mathématiques et informatiques de Bitcoin à l'aide d'animations.

Elle permet notamment de mieux comprendre les signatures numériques, la distribution d'un registre entre plusieurs participants et la preuve de travail.

Cette ressource est particulièrement intéressante pour trouver des méthodes de vulgarisation adaptées à des étudiants qui découvrent la blockchain.

Elle reste toutefois une ressource pédagogique secondaire et ne remplace pas la consultation des documents techniques originaux.

### Anders Brownworth — Blockchain 101: A Visual Demo

**Lien :** https://www.youtube.com/watch?v=_160oMzblY8

**Simulateur interactif :** https://andersbrownworth.com/Blockchain/

Cette démonstration présente visuellement les différents composants d'une blockchain.

Le simulateur permet notamment de modifier les données d'un bloc, d'observer les changements de son hash et de comprendre les conséquences de cette modification sur les blocs suivants.

Cette ressource est intéressante puisqu'elle permet d'expérimenter les concepts étudiés sans nécessiter de connaissances particulières en programmation.

### Bitcoin Optech

**Lien :** https://bitcoinops.org/fr/newsletters/

Bitcoin Optech publie régulièrement des bulletins portant sur les évolutions techniques de Bitcoin.

Les sujets abordés concernent notamment les propositions d'amélioration du protocole, les problèmes de sécurité, les mises à jour logicielles et les solutions permettant d'améliorer les performances du réseau.

Contrairement aux plateformes principalement orientées vers le prix des cryptomonnaies, Bitcoin Optech présente surtout leur aspect technique.

### Ethereum Research

**Lien :** https://ethresear.ch/

**Présentation des recherches :** https://ethereum.org/community/research/

Ethereum Research est un forum permettant aux chercheurs et aux développeurs de discuter des évolutions techniques du réseau Ethereum.

Il est possible d'y suivre les discussions concernant les mécanismes de consensus, la cryptographie, la sécurité et les problèmes de passage à l'échelle (*scalability*).

L'intérêt de cette ressource est de pouvoir observer les problèmes sur lesquels la communauté travaille actuellement. Cependant, une proposition publiée sur ce forum ne signifie pas nécessairement qu'elle sera adoptée par Ethereum.

## 10. Mise en place d'une veille technologique continue

La blockchain est une technologie qui continue d'évoluer. Il est donc important de ne pas limiter notre recherche aux ressources historiques.

Afin de maintenir nos connaissances à jour, nous proposons de consulter régulièrement les ressources suivantes :

| Source | Fréquence prévue | Informations recherchées |
| :--- | :--- | :--- |
| Bitcoin Optech | Chaque semaine | Évolutions techniques de Bitcoin et sécurité. |
| Ethereum Research | Toutes les deux semaines | Propositions et recherches en cours. |
| Documentation Ethereum | Chaque mois | Modifications et évolutions du protocole. |
| NIST | Tous les trois mois | Nouveaux rapports et publications techniques. |
| YouTube | Selon les publications | Vulgarisation et démonstrations techniques. |

Pour chaque nouveauté importante, nous chercherons à identifier sa source originale, sa date de publication, son état de développement et son impact potentiel.

Nous souhaitons également éviter de confondre l'évolution technique des blockchains avec la spéculation financière liée aux cryptomonnaies.

## 11. Définition du plan de recherche

À partir des informations recueillies, les notes de cours seront organisées autour des sujets suivants :

1. Introduction et historique de la blockchain.
2. Différences entre centralisation, distribution et décentralisation.
3. Structure et fonctionnement des blocs.
4. Fonctions de hachage cryptographiques.
5. Cryptographie asymétrique et signatures numériques.
6. Chaînage des blocs et intégrité des données.
7. Fonctionnement d'un réseau blockchain.
8. Mécanismes de consensus : Proof of Work et Proof of Stake.
9. Sécurité, double dépense et attaques des 51 %.
10. Différents types de blockchains.
11. Contrats intelligents et applications concrètes.
12. Avantages, inconvénients et limites de la technologie.

Nous privilégierons la compréhension des concepts fondamentaux plutôt que les détails mathématiques avancés ou l'implémentation complète d'un protocole.

## 12. Synthèse

Cette veille technologique nous a permis de mieux définir notre sujet et de comprendre que la blockchain représente bien plus qu'une simple structure de données ou un système de cryptomonnaie.

Elle repose sur plusieurs domaines de l'informatique, notamment la cryptographie, les réseaux distribués, la sécurité informatique et les mécanismes de consensus.

L'utilisation de l'intelligence artificielle nous a permis d'obtenir rapidement une première orientation. Cependant, la confrontation de ses réponses avec les documents techniques a permis d'identifier certaines simplifications et de mieux comprendre les limites de cette technologie.

En combinant des sources primaires, des rapports institutionnels, des documentations techniques et des ressources communautaires, nous disposons maintenant d'une base pour préparer nos notes de cours et orienter notre laboratoire pratique.

Notre objectif final n'est plus de développer une blockchain dans un langage particulier, mais de comprendre son fonctionnement, de pouvoir expliquer les mécanismes qui assurent son intégrité et d'identifier les situations dans lesquelles son utilisation est pertinente.