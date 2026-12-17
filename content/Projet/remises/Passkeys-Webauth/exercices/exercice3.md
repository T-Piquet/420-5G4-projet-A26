---
title: "Exercice 3 — Protocole d'authentification"
weight: 3
---

**Durée : 35 minutes**

## Objectif

Développer un protocole d'authentification sans mot de passe utilisant la cryptographie asymétrique et le mécanisme challenge-response.

## Mise en situation

Vous disposez maintenant de fonctions permettant de produire et de vérifier des signatures numériques.

Vous devez les intégrer dans une application client-serveur afin de vérifier qu'un utilisateur possède la clé privée correspondant à une clé publique enregistrée.

## Architecture

Le serveur fournit trois routes HTTP :

| Route | Responsabilité |
|---|---|
| POST /api/register | Inscription |
| POST /api/challenge | Génération d'un challenge |
| POST /api/authenticate | Vérification de la signature |

L'interface graphique et les routes sont déjà implémentées.

## Partie 1 — Gestion des challenges

Ouvrez `src/challenges.js`.

Complétez les fonctions suivantes :

### genererChallenge(utilisateur)

- Générer une valeur aléatoire de 32 octets.
- Convertir cette valeur en chaîne hexadécimale.
- Associer le challenge à l'utilisateur.
- Retourner le challenge.

### obtenirChallenge(utilisateur)

Récupérer le challenge associé à l'utilisateur.

Utilisez une structure Map pour conserver les données.

## Partie 2 — Authentification côté serveur

Ouvrez `src/authentification.js`.

### inscrire(utilisateur, clePublique)

Enregistrez l'identifiant et la clé publique de l'utilisateur.

Refusez les identifiants déjà utilisés.

### demanderChallenge(utilisateur)

Vérifiez que l'utilisateur existe avant de générer un challenge.

### authentifier(utilisateur, signature)

1. Récupérez la clé publique enregistrée.
2. Récupérez le challenge associé à l'utilisateur.
3. Vérifiez que les données nécessaires existent.
4. Utilisez la fonction `verifier()` de l'exercice précédent.
5. Retournez le résultat de la vérification.

## Partie 3 — Authentification côté client

Ouvrez `public/client.js`.

Complétez les sections TODO.

### Génération des clés

Utilisez la Web Crypto API pour générer une paire de clés ECDSA sur la courbe P-256.

La clé privée doit être non exportable.

### Signature du challenge

Signez le challenge reçu du serveur avec la clé privée de l'utilisateur.

Utilisez ECDSA et SHA-256.

## Documentation

- https://nodejs.org/api/crypto.html
- https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/generateKey
- https://developer.mozilla.org/en-US/docs/Web/API/SubtleCrypto/sign

## Validation

Accédez à http://localhost:3000.

Vérifiez que :

- L'inscription fonctionne.
- Une clé publique est générée.
- Le serveur retourne un challenge.
- Le client produit une signature.
- L'authentification est acceptée.

Utilisez les outils de développement du navigateur pour observer les requêtes HTTP.

## Questions de réflexion

1. Pourquoi la clé privée doit-elle rester côté client ?
2. Pourquoi le serveur doit-il générer lui-même le challenge ?
3. Quelles données sont transmises lors de l'authentification ?