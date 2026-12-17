---
title: "Atelier"
weight: 1
---

# Cryptographie asymétrique appliquée à l'authentification

## Mise en situation

Une entreprise souhaite remplacer son système d'authentification traditionnel par un mécanisme ne nécessitant aucun mot de passe.

Votre mandat consiste à développer un prototype utilisant la cryptographie asymétrique afin de vérifier l'identité d'un utilisateur par la preuve de possession d'une clé privée.

Vous devrez également identifier les vulnérabilités du protocole et proposer des corrections.

## Objectifs pédagogiques

À la fin de cet atelier, vous serez en mesure de :

- Comprendre les fondements mathématiques de RSA.
- Générer une paire de clés asymétriques.
- Produire et vérifier une signature numérique.
- Implémenter un protocole challenge-response.
- Identifier une attaque par rejeu.
- Sécuriser un mécanisme d'authentification.
- Comprendre le lien entre la cryptographie asymétrique et WebAuthn.

## Prérequis

- Connaissances de base en JavaScript.
- Compréhension des API REST.
- Git.
- Docker Desktop.
- Un navigateur Web moderne.

## Installation

Le code source du laboratoire CryptoAuth Lab est disponible sur GitHub.

- [Version étudiante — Code à compléter](https://github.com/mnoncent/crypto-auth-lab/tree/main)

- [Version corrigée — Solution complète](https://github.com/mnoncent/crypto-auth-lab/tree/corrige)

Il est recommandé de consulter le corrigé uniquement après avoir terminé les exercices.

Clonez le dépôt de l'atelier :

```bash
git clone https://github.com/mnoncent/crypto-auth-lab.git
cd crypto-auth-lab
```

Démarrez l'environnement :

```bash
docker compose up --build
```

Accédez à l'application à l'adresse suivante :

http://localhost:3000



## Déroulement

| Exercice | Sujet | Durée |
|---|---|---|
| 1 | Fondements mathématiques de RSA | 15 minutes |
| 2 | Signature numérique avec ECDSA | 20 minutes |
| 3 | Protocole d'authentification | 35 minutes |
| 4 | Expérimentation des vulnérabilités | 20 minutes |
| 5 | Sécurisation du protocole | 20 minutes |
| 6 | Analyse et comparaison | 10 minutes |
| Total | | 120 minutes |

## Consignes générales

Complétez les sections identifiées par des commentaires TODO dans le code source.

L'interface graphique, la configuration Docker et les routes HTTP sont fournies.

Vous pouvez consulter la documentation officielle afin de réaliser les exercices.

L'application est exclusivement destinée à l'apprentissage et ne doit pas être utilisée en production.