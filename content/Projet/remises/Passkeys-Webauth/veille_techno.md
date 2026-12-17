---
title: "Veille technologique"
weight: 1
---

# Veille technologique — Passkeys et WebAuthn

## 1. Choix du sujet et problématique

**Sujet :** Implémentation et sécurisation de l'authentification sans mot de passe avec les Passkeys et WebAuthn.

**Problématique centrale :** Comment un serveur peut-il vérifier l'identité d'un utilisateur sans connaître son mot de passe ni posséder sa clé privée ?

Je souhaite comprendre comment les mécanismes de cryptographie asymétrique permettent d'authentifier un utilisateur et comment WebAuthn les intègre dans un standard Web. Le cours s'adresse à des étudiants de cinquième session en informatique. L'atelier de deux heures porte sur un protocole simplifié de challenge-response en JavaScript, afin de privilégier les mécanismes cryptographiques plutôt que le développement de l'interface.

## 2. Première recherche avec un LLM

Pour commencer mes recherches, j'ai demandé à ChatGPT de cartographier le sujet.

**Outil :** ChatGPT (OpenAI), modèle GPT-6.2, mode Recherche sur le Web.

**Prompt initial :**

> Je souhaite explorer les Passkeys et WebAuthn dans le cadre d'un cours destiné à des étudiants de cinquième session en informatique. Cartographie les concepts fondamentaux, les standards associés, les mécanismes cryptographiques, les flux d'inscription et d'authentification, les avantages, les limites et les cas d'utilisation. Identifie les sources primaires, les documentations officielles, les bibliothèques JavaScript pertinentes et les communautés actives. Distingue les faits établis des perspectives d'évolution et justifie la fiabilité des sources.

### 2.1 Résumé de la réponse

Voici l'essentiel de ce que je retiens de la réponse du LLM. Il s'agit d'une synthèse, et non de la transcription intégrale de la réponse.

La réponse distingue les Passkeys, qui sont des identifiants cryptographiques, de WebAuthn, le standard Web qui permet de les créer et de les utiliser. FIDO2 regroupe WebAuthn et CTAP, ce dernier permettant notamment la communication avec des authentificateurs externes.

Le principe central est la cryptographie asymétrique : le serveur conserve une clé publique et l’authentificateur utilise la clé privée pour produire une signature. Lors de la connexion, le serveur envoie un challenge inédit. La vérification de la signature permet de prouver la possession de la clé privée sans la transmettre. La biométrie ou un PIN peuvent servir à vérifier localement l’utilisateur.

Le modèle présente aussi les avantages des Passkeys, notamment leur résistance à l’hameçonnage, ainsi que les difficultés de récupération de compte et de portabilité. Il recommande les API natives du navigateur et la bibliothèque SimpleWebAuthn pour une intégration JavaScript.

## 3. Analyse critique de la réponse

La réponse présente plusieurs points forts. Elle couvre les principales dimensions du sujet, établit des liens entre les concepts techniques et propose des bibliothèques ainsi que des pistes d'expérimentation. Elle permet de découvrir rapidement une technologie inconnue et de déterminer les connaissances préalables nécessaires.

Cependant, elle est très longue et certaines informations dépassent ce qui est nécessaire pour un cours de cinquième session. Les affirmations sur les versions récentes des standards et les statistiques d'adoption nécessitent également une vérification. Enfin, la réponse initiale proposait un atelier WebAuthn complet, dont la complexité était trop importante pour la durée disponible. J'ai donc réduit la portée de l'atelier à la cryptographie asymétrique appliquée à l'authentification, tout en conservant WebAuthn comme sujet central des notes de cours.

Le LLM constitue un bon point de départ pour organiser la recherche, mais ne remplace pas les spécifications et les documentations techniques.

## 4. Audit des citations

Pour vérifier la synthèse initiale, une consultation assistée des sources officielles a été réalisée. Voici les principaux résultats :

| Affirmation du LLM | Source et passage pertinent | Résultat de la vérification |
|---|---|---|
| WebAuthn repose sur une paire de clés asymétriques. | [W3C WebAuthn, sections 7.1 et 7.2](https://www.w3.org/TR/webauthn-3/#sctn-rp-operations) | Confirmé. Le serveur utilise la clé publique enregistrée pour vérifier la réponse d'authentification. |
| L'inscription et la connexion utilisent respectivement `navigator.credentials.create()` et `navigator.credentials.get()`. | [W3C, section 5](https://www.w3.org/TR/webauthn-3/#sctn-api) | Confirmé. Ces méthodes sont utilisées avec des options adaptées aux identifiants à clé publique. |
| FIDO2 comprend WebAuthn et CTAP. | [FIDO Alliance, section FIDO2](https://fidoalliance.org/specifications/) | Confirmé. CTAP complète WebAuthn pour les communications avec les authentificateurs. |
| Les Passkeys résistent à l'hameçonnage. | [MDN, Security properties of passkeys](https://developer.mozilla.org/en-US/docs/Web/Security/Authentication/Passkeys) et [NIST SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html) | Confirmé avec nuance. La liaison au domaine et la vérification du contexte protègent contre l'hameçonnage des identifiants, mais pas contre toutes les attaques, notamment le vol de session. |
| Le challenge empêche le rejeu. | [NIST, Replay Resistance](https://pages.nist.gov/800-63-4/sp800-63b.html) et W3C, section 7.2 | À préciser. Un challenge doit être imprévisible, associé à la tentative et ne pas pouvoir être réutilisé après validation. Une signature valide ne suffit pas à elle seule. |
| WebAuthn Level 3 est une recommandation du W3C depuis le 25 août 2026. | [Publication officielle datée](https://www.w3.org/TR/2026/REC-webauthn-3-20260825/) | Confirmé par l'en-tête de la spécification Level 3 consultée. |
| SimpleWebAuthn fournit des bibliothèques pour le navigateur et le serveur. | [Documentation SimpleWebAuthn](https://simplewebauthn.dev/docs/) | Confirmé. La documentation présente les deux packages. |
| Les Passkeys remplaceront progressivement les mots de passe. | MDN, section sur la suppression des mots de passe | Perspective, et non certitude. La coexistence des méthodes et les mécanismes de récupération restent des enjeux. |

Je retiens surtout que la résistance au rejeu dépend de la gestion du challenge et que la résistance à l’hameçonnage ne signifie pas une protection contre toutes les attaques. Les statistiques d’adoption non vérifiées ne sont pas reprises dans le cours.

## 5. Comparaison avec la recherche manuelle

La recherche manuelle est plus exigeante que l’utilisation d’un LLM, car les informations sont dispersées entre plusieurs documents. En revanche, la consultation directe permet de vérifier les conditions d’application d’une affirmation. Par exemple, le W3C détaille les vérifications du serveur que la synthèse initiale résumait en une simple vérification de signature. Le NIST précise les conditions de résistance à l’hameçonnage, tandis que GitHub permet de suivre les modifications des bibliothèques.

Je retiens donc le LLM pour découvrir les concepts et les documents officiels pour confirmer les détails techniques. Les recherches Google `WebAuthn registration authentication W3C`, `FIDO2 CTAP specification` et `SimpleWebAuthn documentation` permettent de reproduire cette démarche. Cette comparaison repose sur la consultation documentaire assistée, et non sur un essai indépendant d’un deuxième modèle.

## 6. Source pivot et périmètre du cours

La source pivot retenue est [MDN Web Docs — Passkeys](https://developer.mozilla.org/en-US/docs/Web/Security/Authentication/Passkeys). Elle couvre les principes des Passkeys, leur création, leur utilisation, leur association au site et leurs propriétés de sécurité. Elle est plus accessible aux étudiants que la spécification complète.

MDN est une documentation technique de référence, mais ce n'est pas l'organisme qui définit WebAuthn. Pour les exigences normatives, la référence principale demeure le [W3C WebAuthn Level 3](https://www.w3.org/TR/webauthn-3/).

Le cours approfondit la cryptographie asymétrique, les signatures, le challenge-response et les flux WebAuthn. CTAP, la synchronisation et la récupération sont abordés à un niveau conceptuel. L'implémentation complète de CTAP et les démonstrations mathématiques avancées sont exclues du laboratoire pour respecter sa durée de deux heures.

## 7. Sources retenues pour les notes de cours

Pour expliquer WebAuthn, je m’appuie principalement sur la [spécification du W3C](https://www.w3.org/TR/webauthn-3/) et les [standards de la FIDO Alliance](https://fidoalliance.org/specifications/). Ces sources primaires définissent les mécanismes étudiés. La [documentation MDN Web Authentication API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Authentication_API) facilite leur compréhension grâce à des explications adaptées aux développeurs.

Pour la cryptographie, le [RFC 8017](https://www.rfc-editor.org/rfc/rfc8017) décrit RSA et ses usages sécurisés. Les publications du NIST [FIPS 186-5](https://csrc.nist.gov/pubs/fips/186-5/final) et [SP 800-186](https://csrc.nist.gov/pubs/sp/800/186/final) permettent de documenter ECDSA et les courbes elliptiques. Les standards [FIPS 180-4](https://csrc.nist.gov/pubs/fips/180-4/upd1/final) et [FIPS 197](https://csrc.nist.gov/pubs/fips/197/final) complètent les explications sur SHA-256 et AES. Le [NIST SP 800-63B-4](https://pages.nist.gov/800-63-4/sp800-63b.html) apporte le contexte de sécurité de l’authentification.

Enfin, la [documentation Node.js Crypto](https://nodejs.org/api/crypto.html), la [Web Crypto API sur MDN](https://developer.mozilla.org/en-US/docs/Web/API/Web_Crypto_API) et [SimpleWebAuthn](https://simplewebauthn.dev/docs/) permettent de relier la théorie à la programmation. Les documentations des bibliothèques sont des références directes pour leurs API, tandis que MDN joue surtout un rôle pédagogique. Ces douze références constituent le corpus du cours, dont les documents supplémentaires restent à relire individuellement.

## 8. Évolution technologique : la portabilité des Passkeys

**Article :** [FIDO Alliance — Credential Exchange Specifications Overview](https://fidoalliance.org/fido-alliance-credential-exchange-specifications-overview/).

Une difficulté des Passkeys concerne le changement de gestionnaire d’identifiants. La FIDO Alliance travaille sur deux spécifications complémentaires : CXF, qui décrit le format des données à transférer, et CXP, qui définit un protocole de transfert sécurisé entre fournisseurs. Le [CXF 1.0 du 14 août 2025](https://fidoalliance.org/specs/cx/cxf-v1.0-ps-20250814.html) est présenté comme un standard proposé, tandis que le [catalogue des spécifications](https://fidoalliance.org/download-credential-exchange-specifications/) présente CXP comme un document de travail.

Cette évolution est intéressante pour mon projet parce qu’elle montre que la sécurité cryptographique ne suffit pas à résoudre toutes les difficultés de l’authentification. Il faut aussi permettre aux utilisateurs de conserver l’accès à leurs comptes lorsqu’ils changent d’environnement. La publication de ces documents ne signifie toutefois pas que tous les fournisseurs prennent déjà en charge le transfert. Je souhaite suivre cette évolution pour actualiser la partie du cours consacrée à la portabilité.

## 9. Réseaux sociaux, vidéos et communautés

### Passkeys 101: Technical Principles of FIDO

[Vidéo YouTube — FIDO Alliance, David Turner, 4 février 2025](https://www.youtube.com/watch?v=KRlyv9mftTo).

Cette présentation technique constitue une ressource complémentaire pour approfondir les principes de FIDO. Elle est particulièrement pertinente pour relier les notions de cryptographie étudiées dans l’atelier au fonctionnement des Passkeys. La chaîne de la FIDO Alliance permet également de suivre les conférences et les évolutions des standards, en tenant compte de son rôle de promotion de la technologie.

### WebAuthn & Passkeys — W3C TPAC

[Présentation et transcription — W3C, 2022](https://www.w3.org/2022/09/TPAC/demos/passkeys.html).

Cette démonstration de quatorze minutes présente le rôle de WebAuthn dans l’authentification sans mot de passe sur plusieurs appareils. Elle complète la partie mathématique du cours par une perspective orientée vers l’expérience utilisateur. Sa date implique toutefois de vérifier les fonctionnalités actuelles dans les standards récents. Ces deux vidéos sont des ressources sélectionnées pour le visionnement ; je ne présente pas ici une appréciation personnelle après visionnement intégral.

### Suivi des communautés

Le [dépôt WebAuthn du W3C](https://github.com/w3c/webauthn) permet de suivre les discussions autour de la spécification. Le [dépôt SimpleWebAuthn](https://github.com/MasterKale/SimpleWebAuthn) permet de surveiller les versions, les correctifs et les difficultés rencontrées par les développeurs. Les comptes Bluesky et Mastodon référencés sur [passkeys.dev](https://passkeys.dev/about/) complètent ces sources sans se limiter aux annonces de produits.

Je prévois de consulter les dépôts chaque semaine et les publications de la FIDO Alliance chaque mois. Pour évaluer l’activité des communautés, je regarderai les dates des contributions, les versions et les réponses aux problèmes ouverts plutôt que seulement le nombre d’étoiles. Les abonnements restent à activer. Je conserverai pour chaque nouveauté sa date, son lien, son statut et son impact éventuel sur le cours.

## 10. Synthèse

Cette veille m’a permis de mieux délimiter mon sujet et de comprendre le lien entre les signatures numériques et l’authentification sans mot de passe. La recherche initiale avec ChatGPT a facilité la découverte des concepts, tandis que les documents officiels permettent de préciser leurs limites. Mon atelier se concentre donc sur la cryptographie asymétrique et le challenge-response, alors que les notes de cours présentent le fonctionnement plus complet de WebAuthn. Le suivi des standards et des communautés permettra de maintenir ces ressources à jour.
