---
title: "Exercice 4 — Expérimentation des vulnérabilités"
weight: 4
---

**Durée : 20 minutes**

## Objectif

Évaluer la sécurité du protocole d'authentification et identifier ses vulnérabilités.

## Mise en situation

Votre application fonctionne, mais son fonctionnement ne garantit pas nécessairement sa sécurité.

Vous devez maintenant adopter le point de vue d'un analyste en sécurité informatique et vérifier la résistance du protocole à différentes manipulations.

Toutes les expérimentations doivent être réalisées dans l'environnement local fourni.

## Travail à réaliser

Inscrivez un utilisateur et réalisez une authentification normale.

Accédez ensuite à la section « Laboratoire de sécurité ».

Effectuez les expérimentations suivantes :

1. Modifier la signature.
2. Modifier le challenge.
3. Utiliser une autre clé privée.
4. Rejouer l'authentification.

## Tableau des observations

Complétez le tableau suivant :

| Expérimentation | Résultat observé | Justification |
|---|---|---|
| Authentification normale | | |
| Signature modifiée | | |
| Challenge modifié | | |
| Autre clé privée | | |
| Réutilisation d'une signature | | |

## Analyse du code

Examinez les fichiers suivants :

- `src/challenges.js`
- `src/authentification.js`

Identifiez les portions du code responsables des comportements observés.

## Questions

1. Pourquoi certaines signatures sont-elles refusées ?
2. Une signature valide peut-elle être réutilisée ?
3. Est-il nécessaire de posséder la clé privée pour rejouer une authentification ?
4. Combien de temps un challenge reste-t-il valide ?
5. Le problème provient-il d'ECDSA ou de l'implémentation du protocole ?
6. Quelles modifications permettraient d'améliorer la sécurité ?

## Critère de réussite

Vous devez être capable d'identifier et d'expliquer les vulnérabilités présentes dans le protocole avant de passer à l'exercice suivant.