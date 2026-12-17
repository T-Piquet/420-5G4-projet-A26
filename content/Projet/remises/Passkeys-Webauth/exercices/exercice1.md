---
title: "Exercice 1 — Fondements mathématiques de RSA"
weight: 1
---

**Durée : 15 minutes**

## Objectif

Comprendre la relation mathématique entre une clé publique et une clé privée en implémentant une version simplifiée de RSA.

## Mise en situation

Avant d'utiliser des bibliothèques cryptographiques, vous devez comprendre les principes mathématiques permettant de produire et de vérifier une signature numérique.

## Travail à réaliser

Ouvrez le fichier `exercices/rsa.js`.

Les paramètres suivants sont fournis :

- p = 3
- q = 11
- e = 3

### Partie 1 — Génération des clés

1. Calculez le module n.
2. Calculez l'indicatrice d'Euler φ(n).
3. Déterminez l'exposant privé d.
4. Construisez les objets représentant la clé publique et la clé privée.

### Partie 2 — Signature numérique

Implémentez la fonction `signer(message, clePrivee)`.

La fonction doit produire une signature à partir du message et de la clé privée.

### Partie 3 — Vérification

Implémentez la fonction `verifier(message, signature, clePublique)`.

La fonction doit retourner un booléen indiquant si la signature correspond au message.

### Partie 4 — Expérimentation

Vérifiez la signature du message original, puis tentez de vérifier cette même signature avec un message différent.

## Indices

Les relations mathématiques nécessaires sont les suivantes :

- n = p × q
- φ(n) = (p − 1) × (q − 1)
- e × d ≡ 1 mod φ(n)
- Signature : s = mᵈ mod n
- Vérification : sᵉ mod n = m

En JavaScript, l'opérateur `%` permet de calculer le reste d'une division et `**` permet d'effectuer une exponentiation.

Utilisez le type BigInt fourni dans le code de départ.

## Validation

```bash
docker compose exec app node exercices/rsa.js
```

La signature du message original doit être valide.

La vérification avec un message modifié doit échouer.

## Question de réflexion

Pourquoi est-il possible de vérifier une signature sans connaître la clé privée ?

## Avertissement

Cette implémentation simplifiée de RSA est uniquement pédagogique. Elle n'utilise ni des paramètres suffisamment grands ni un mécanisme de signature sécurisé comme RSA-PSS.