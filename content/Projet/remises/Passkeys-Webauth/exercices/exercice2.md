---
title: "Exercice 2 — Signature numérique avec ECDSA"
weight: 2
---

**Durée : 20 minutes**

## Objectif

Utiliser une bibliothèque cryptographique pour générer des clés, signer des messages et vérifier des signatures numériques.

## Mise en situation

L'implémentation manuelle d'algorithmes cryptographiques présente des risques importants.

Dans cet exercice, vous utiliserez le module cryptographique intégré à Node.js.

Contrairement à l'exercice précédent, vous utiliserez ECDSA, un algorithme de signature fondé sur les courbes elliptiques.

## Travail à réaliser

Ouvrez le fichier `exercices/cryptographie.js`.

### Partie 1 — Génération des clés

Complétez la fonction `genererCles()`.

Paramètres attendus :

| Paramètre | Valeur |
|---|---|
| Type de clé | EC |
| Courbe elliptique | prime256v1 |
| Format de la clé publique | SPKI |
| Format de la clé privée | PKCS8 |
| Encodage | PEM |

### Partie 2 — Signature

Complétez la fonction `signer(message, clePrivee)`.

Utilisez SHA-256 comme fonction de hachage et l'encodage ECDSA `ieee-p1363`.

La signature retournée doit être encodée en Base64.

### Partie 3 — Vérification

Complétez la fonction `verifier(message, signature, clePublique)`.

La fonction doit retourner un booléen indiquant si la signature est valide.

Assurez-vous d'utiliser les mêmes paramètres cryptographiques que lors de la signature.

## Documentation

Consultez la documentation officielle :

https://nodejs.org/api/crypto.html

Recherchez les fonctions suivantes :

- `generateKeyPairSync()`
- `sign()`
- `verify()`

## Validation

Exécutez les tests automatisés :

```bash
docker compose exec app node --test tests/cryptographie.test.js
```

Les cinq tests doivent réussir :

- Génération d'une paire de clés.
- Vérification d'une signature valide.
- Rejet d'un message modifié.
- Rejet d'une signature modifiée.
- Rejet d'une signature vérifiée avec une autre clé publique.

## Question de réflexion

Quelle est la différence entre une signature numérique et le chiffrement d'un message ?