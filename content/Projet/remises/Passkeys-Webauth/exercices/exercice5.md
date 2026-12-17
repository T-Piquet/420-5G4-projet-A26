---
title: "Exercice 5 — Sécurisation du protocole"
weight: 5
---

**Durée : 20 minutes**

## Objectif

Corriger les vulnérabilités identifiées dans l'exercice précédent et démontrer l'efficacité des corrections.

## Mise en situation

Le protocole d'authentification présente des faiblesses dans la gestion du cycle de vie des challenges.

Vous devez modifier son fonctionnement afin d'empêcher la réutilisation d'une authentification précédente.

## Partie 1 — Expiration des challenges

Modifiez `src/challenges.js`.

Un challenge doit désormais posséder :

- Une valeur aléatoire.
- Une association avec un utilisateur.
- Une date d'expiration.

La durée de validité par défaut doit être de 60 secondes.

La fonction `genererChallenge(utilisateur, duree)` doit également accepter une durée personnalisée exprimée en millisecondes afin de permettre les tests automatisés.

Modifiez la fonction `obtenirChallenge()` afin de refuser et de supprimer les challenges expirés.

Lorsqu'aucun challenge valide n'existe, la fonction doit retourner `null`.

## Partie 2 — Utilisation unique

Ajoutez un mécanisme permettant de supprimer un challenge.

Modifiez `src/authentification.js` afin qu'un challenge soit invalidé immédiatement après une authentification réussie.

Une signature précédemment acceptée ne doit plus pouvoir être réutilisée.

## Partie 3 — Validation automatisée

Exécutez les tests suivants :

```bash
docker compose exec app npm test
```

Les onze tests doivent réussir.

Les tests vérifient notamment :

- Une authentification valide.
- Le rejet d'une attaque par rejeu.
- Le rejet d'un challenge expiré.
- Le rejet d'un challenge associé à un autre utilisateur.
- Le remplacement d'un ancien challenge.
- La suppression du challenge après authentification.

## Partie 4 — Validation manuelle

Retournez dans le laboratoire de sécurité.

Réalisez une authentification normale, puis tentez de rejouer cette authentification.

Comparez les résultats avec ceux de l'exercice précédent.

## Questions de réflexion

1. Pourquoi une durée d'expiration est-elle nécessaire ?
2. Pourquoi l'expiration seule ne suffit-elle pas à empêcher une attaque par rejeu ?
3. Quelles autres protections seraient nécessaires pour utiliser ce système en production ?