---
title: "Exercice 6 — Analyse et comparaison avec WebAuthn"
weight: 6
---

**Durée : 10 minutes**

## Objectif

Établir un lien entre le prototype développé et les mécanismes utilisés par WebAuthn et les Passkeys.

## Travail à réaliser

Répondez aux questions suivantes en vous appuyant sur les exercices précédents et les notes de cours.

### Cryptographie asymétrique

1. Pourquoi la clé publique peut-elle être transmise au serveur ?
2. Quelle est la relation entre la clé publique et la clé privée ?
3. Quelle est la différence entre RSA et ECDSA ?
4. Quelle est la différence entre une signature numérique et le chiffrement ?

### Authentification

5. Quel est le rôle du challenge ?
6. Pourquoi doit-il être imprévisible et à usage unique ?
7. Comment le serveur vérifie-t-il la possession de la clé privée ?

### WebAuthn et Passkeys

8. Notre application constitue-t-elle une implémentation complète de WebAuthn ? Justifiez votre réponse.
9. Quelles protections supplémentaires WebAuthn apporte-t-il ?
10. Pourquoi les Passkeys offrent-elles une meilleure résistance à l'hameçonnage que les mots de passe traditionnels ?

## Documentation

- https://www.w3.org/TR/webauthn-3/
- https://fidoalliance.org/
- https://developer.mozilla.org/en-US/docs/Web/API/Web_Authentication_API

## Conclusion

Au cours de cet atelier, vous avez développé un protocole d'authentification simplifié reposant sur la cryptographie asymétrique.

Vous avez également constaté que la sécurité d'un système ne dépend pas uniquement des algorithmes cryptographiques utilisés, mais aussi de la manière dont ils sont intégrés au protocole.

WebAuthn standardise et enrichit ces mécanismes afin de fournir une authentification plus sécurisée et interopérable.