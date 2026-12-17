---
title: "Notes de cours"
weight: 2
---

# Passkeys et WebAuthn : fonctionnement et fondements cryptographiques

## 1. Introduction

L'authentification permet à un système de vérifier qu'un utilisateur possède les éléments nécessaires pour accéder à un compte. Traditionnellement, celui-ci transmet un identifiant et un mot de passe. Cette méthode présente plusieurs risques : réutilisation des mots de passe, hameçonnage et tentatives de devinette après une fuite de données.

L'authentification asymétrique propose une approche différente : le client démontre qu'il possède une clé privée correspondant à une clé publique connue du serveur, sans transmettre cette clé privée. Cette preuve repose sur une signature numérique.

WebAuthn (Web Authentication) standardise ce mécanisme pour les applications Web. Les Passkeys permettent notamment de remplacer les mots de passe par des identifiants cryptographiques.

Ce cours explique leur fonctionnement, de l'inscription à la connexion. Les fondements cryptographiques préparent également l'atelier CryptoAuth Lab : RSA sert d'exemple mathématique et ECDSA illustre un algorithme utilisable avec WebAuthn.

## 2. Fondements de la cryptographie

La cryptographie vise notamment la confidentialité, l'intégrité et l'authenticité. Ces propriétés sont distinctes : un message signé n'est pas nécessairement confidentiel.

La cryptographie symétrique utilise un secret partagé pour chiffrer et déchiffrer les données. AES-GCM permet également de détecter les modifications non autorisées. La distribution du secret constitue toutefois une difficulté.

La cryptographie asymétrique utilise deux clés mathématiquement liées. La clé publique peut être distribuée ; la clé privée doit rester sous le contrôle de son propriétaire. RSA-OAEP permet par exemple de chiffrer avec une clé publique et de déchiffrer avec la clé privée. Une signature numérique utilise au contraire la clé privée pour signer et la clé publique pour vérifier. Tous les algorithmes asymétriques ne permettent pas les mêmes opérations : ECDSA sert à signer, tandis qu'ECDH sert à établir un secret partagé.

| Caractéristique | Symétrique | Asymétrique |
|---|---|---|
| Clés | Secret partagé | Paire publique et privée |
| Exemples | AES, ChaCha20 | RSA, ECDSA, ECDH |
| Applications | Chiffrement de données | Signature, accord de clés, chiffrement selon l'algorithme |

Les deux familles sont complémentaires, notamment dans TLS. Pour les Passkeys, c'est la signature asymétrique qui nous intéresse principalement.

## 3. Algorithme RSA

RSA, nommé d'après Rivest, Shamir et Adleman, repose sur l'arithmétique modulaire et la difficulté de factoriser de grands entiers. Il permet de construire des mécanismes de chiffrement et de signature.

### 3.1 Arithmétique modulaire

Le modulo correspond au reste de la division pour les entiers positifs. Par exemple, 17 modulo 5 vaut 2. Deux nombres sont congrus modulo n lorsque leur différence est divisible par n.

```javascript
console.log(17n % 5n); // 2n
```

Le suffixe `n` désigne le type BigInt, qui permet de manipuler exactement de grands entiers en JavaScript.

### 3.2 Génération des clés

Choisissons deux nombres premiers distincts p = 3 et q = 11. Calculons le module :

**n = p × q = 33**

L'indicatrice d'Euler φ(n) compte les entiers positifs inférieurs ou égaux à n qui sont premiers avec n. Pour deux nombres premiers distincts :

**φ(n) = (p − 1) × (q − 1) = 20**

Choisissons un exposant public e tel que 1 < e < φ(n) et PGCD(e, φ(n)) = 1. Ici, e = 3 convient.

L'exposant privé d est l'inverse multiplicatif de e modulo φ(n) :

**e × d ≡ 1 (mod φ(n))**

Avec d = 7, nous obtenons 3 × 7 = 21 et 21 modulo 20 = 1.

| Élément | Valeur |
|---|---|
| Module n | 33 |
| Indicatrice φ(n) | 20 |
| Clé publique (e, n) | (3, 33) |
| Clé privée simplifiée (d, n) | (7, 33) |

### 3.3 Signature et vérification simplifiées

Prenons un message représenté par l'entier m = 4. Pour illustrer RSA brut, appliquons l'exposant privé :

**s = mᵈ mod n = 4⁷ mod 33 = 16**

Le destinataire vérifie la signature avec la clé publique :

**sᵉ mod n = 16³ mod 33 = 4**

Le résultat correspond au message original. Si le message reçu est 5, la même signature donne toujours 4 : la vérification échoue. Pour un message premier avec n, le théorème d'Euler explique cette propriété à partir de la relation entre e et d.

### 3.4 Limites

Les nombres utilisés sont volontairement minuscules. RSA brut n'est pas un schéma de signature sécurisé. En production, il faut employer une bibliothèque éprouvée, de grands modules et des mécanismes standardisés comme RSA-PSS pour la signature ou RSA-OAEP pour le chiffrement (RFC 8017 [1]). Le premier exercice sert uniquement à comprendre la relation entre les clés.

## 4. Courbes elliptiques et ECDSA

### 4.1 Principe et génération des clés

La cryptographie sur courbes elliptiques (ECC) utilise des points sur une courbe définie sur un corps fini. Une équation courante est :

**y² = x³ + ax + b**

Les opérations sont effectuées modulo un grand nombre premier. Les points possèdent une opération d'addition particulière : 3G signifie G + G + G, et non une multiplication ordinaire des coordonnées.

La clé privée est un entier secret d ; la clé publique est un point Q :

**Q = dG**

Calculer Q est efficace, mais retrouver d à partir de Q et du point public G est considéré comme difficile. C'est le problème du logarithme discret sur courbe elliptique. Notre atelier utilise P-256, également appelée secp256r1 ou prime256v1 [2].

### 4.2 Signature ECDSA

ECDSA (Elliptic Curve Digital Signature Algorithm) permet de signer, mais pas de chiffrer directement. Soit z la représentation de l'empreinte du message, n l'ordre de G et k un entier temporaire secret généré ou dérivé de manière sûre :

1. Calculer R = kG.
2. Calculer r à partir de la coordonnée x de R, modulo n.
3. Calculer s = k⁻¹(z + rd) mod n.
4. Retourner la signature (r, s), en rejetant les valeurs nulles.

Le vérificateur contrôle les paramètres, calcule w = s⁻¹ mod n puis R' = zwG + rwQ. La signature est valide si les conditions du standard sont satisfaites, notamment si la coordonnée x de R', réduite modulo n, correspond à r.

La clé privée n'est jamais nécessaire au vérificateur. Une mauvaise gestion de k peut toutefois compromettre cette clé. Il faut donc utiliser une bibliothèque cryptographique plutôt qu'implémenter ECDSA soi-même. FIPS 186-5 décrit cet algorithme [3].

## 5. Hachage et signatures numériques

### 5.1 Fonctions de hachage

Une fonction de hachage cryptographique transforme un message en une empreinte de taille fixe. SHA-256 produit 256 bits, soit 32 octets. Il doit être difficile de retrouver un message à partir de son empreinte ou de trouver deux messages différents ayant la même empreinte.

```javascript
const crypto = require("node:crypto");
console.log(crypto.createHash("sha256").update("Bonjour").digest("hex"));
```

Le hachage n'est pas du chiffrement et une empreinte seule ne prouve pas l'identité de son auteur. Pour stocker des mots de passe, on privilégie des fonctions spécialisées comme Argon2id ou scrypt plutôt que SHA-256 seul.

### 5.2 Signature numérique

Une signature numérique combine un message et une clé privée au moyen d'un algorithme de signature. Le destinataire utilise la clé publique correspondante pour vérifier la signature. Les algorithmes modernes intègrent généralement une fonction de hachage dans cette opération.

```mermaid
flowchart LR
 M[Message] --> H[Hachage]
 H --> S[Signature]
 P[Clé privée] --> S
 S --> V[Vérification]
 M --> V
 Q[Clé publique] --> V
 V --> R[Valide ou invalide]
```

Une signature valide indique que le message correspond à la signature produite avec la clé privée associée. Cependant, la confiance dans l'identité de l'auteur dépend également de la manière dont la clé publique a été associée à cette identité.

### 5.3 Utilisation dans Node.js

Le module `node:crypto` fournit les opérations nécessaires à la génération des clés, à la signature et à la vérification [4]. Voici un exemple de génération d'une paire de clés ECDSA :

```javascript
const crypto = require("node:crypto");

const { publicKey, privateKey } = crypto.generateKeyPairSync("ec", {
    namedCurve: "prime256v1"
});
```

Node.js peut manipuler directement des objets représentant les clés. Lorsqu'il faut les échanger avec une autre application, il est nécessaire de sélectionner un format compatible. SPKI représente notamment une clé publique et PKCS8 permet de représenter une clé privée. PEM est une représentation textuelle de données encodées, accompagnée de délimiteurs.

Base64 est également un encodage, et non un chiffrement. Il permet de transporter des données binaires dans des chaînes de caractères, par exemple dans une réponse JSON. Dans notre laboratoire, nous utilisons l'encodage de signature IEEE-P1363, qui représente les valeurs r et s par leur concaténation, afin d'assurer la compatibilité entre Node.js et la Web Crypto API du navigateur.

## 6. Authentification challenge-response

### 6.1 Pourquoi utiliser un challenge ?

Imaginons qu'un serveur demande à un utilisateur de signer toujours le même message, par exemple « connexion ». Une personne ayant enregistré une signature valide pourrait la transmettre à nouveau sans connaître la clé privée. Cette situation est appelée attaque par rejeu.

Pour empêcher cette réutilisation, le serveur génère un nouveau message imprévisible à chaque tentative d'authentification. Ce message est appelé challenge. Il joue le rôle d'un nonce, c'est-à-dire une valeur destinée à être utilisée une seule fois dans un contexte donné.

### 6.2 Inscription et authentification

Lors de l'inscription dans notre prototype, le navigateur génère une paire de clés. Il transmet l'identifiant et la clé publique au serveur. La clé privée reste dans le navigateur. Le serveur associe ensuite la clé publique à l'identifiant.

Lors d'une connexion, le serveur génère un challenge et le conserve temporairement. Le navigateur signe cette valeur avec la clé privée. Le serveur vérifie la signature en utilisant la clé publique enregistrée et le challenge qu'il a lui-même généré.

```mermaid
sequenceDiagram
 participant C as Client
 participant S as Serveur
 C->>S: Identifiant
 S->>S: Génération et stockage du challenge
 S-->>C: Challenge
 C->>C: Signature avec la clé privée
 C->>S: Identifiant et signature
 S->>S: Vérification avec la clé publique
 S-->>C: Authentification acceptée ou refusée
```

Un challenge n'a pas besoin d'être confidentiel. Il doit toutefois être imprévisible, associé à la bonne tentative d'authentification, limité dans le temps et invalidé après son utilisation réussie.

Dans Node.js, `crypto.randomBytes(32)` permet de générer 32 octets aléatoires adaptés à un usage cryptographique. L'utilisation de `Math.random()` n'est pas appropriée pour cette opération.

### 6.3 Sécurité du protocole

Une signature valide ne suffit pas : le serveur doit vérifier l'identité associée à la clé et le contexte du challenge. Dans un système concurrent, sa consommation doit être atomique pour éviter deux utilisations simultanées.

Dans CryptoAuth Lab, les challenges sont conservés dans une Map. Le protocole initial est volontairement vulnérable au rejeu. Les étudiants ajoutent ensuite une expiration de 60 secondes et une invalidation après réussite. Cette durée est pédagogique, non imposée par WebAuthn. En production, il faut également sécuriser l'inscription, les sessions et les communications HTTPS.

## 7. WebAuthn, FIDO2 et Passkeys

### 7.1 Définitions et architecture

WebAuthn est une spécification du W3C qui définit une API permettant aux applications Web de créer et d'utiliser des identifiants cryptographiques à clé publique [5]. Une Passkey est un identifiant FIDO découvrable, conçu pour permettre une connexion sans mot de passe. FIDO2 combine WebAuthn et CTAP (Client to Authenticator Protocol), qui définit la communication avec des authentificateurs compatibles [6]. Ces termes ne sont donc pas synonymes.

Trois acteurs interviennent :

- La **Relying Party (RP)** : le service Web qui enregistre les clés publiques et vérifie les réponses.
- Le **client** : le navigateur et la plateforme, qui contrôlent le contexte Web et transmettent les demandes.
- L'**authentificateur** : le composant qui gère les identifiants et effectue les signatures. Il peut être intégré à la plateforme ou externe, comme une clé USB.

```mermaid
flowchart LR
 S[Serveur RP] <-->|HTTPS| B[Navigateur et plateforme]
 B <-->|Interface locale ou CTAP| A[Authentificateur]
 U[Utilisateur] -->|PIN ou biométrie| A
```

Le RP ID est un nom de domaine, par exemple `example.com`. L'origine comprend également le protocole et éventuellement le port, par exemple `https://login.example.com`. Le navigateur impose des règles sur le RP ID utilisable par une origine ; le serveur doit aussi vérifier explicitement l'origine attendue. WebAuthn nécessite un contexte sécurisé, généralement HTTPS, avec une exception de développement pour localhost.

### 7.2 Inscription : création d'une Passkey

Supposons qu'Alice souhaite ajouter une Passkey à son compte. Le serveur doit d'abord s'assurer qu'elle est autorisée à modifier ce compte. Sans cette précaution, un tiers pourrait enregistrer sa propre clé sur le compte d'Alice.

```mermaid
sequenceDiagram
 participant U as Utilisateur
 participant B as Navigateur
 participant S as Serveur
 participant A as Authentificateur
 B->>S: Demande d'inscription
 S-->>B: Options et challenge
 B->>A: Création du credential
 A->>U: Autorisation locale
 A-->>B: Credential et données d'attestation
 B->>S: Réponse d'inscription
 S->>S: Vérification et stockage de la clé publique
 S-->>B: Confirmation
```

Les options de création contiennent notamment :

| Champ | Rôle |
|---|---|
| `challenge` | Valeur aléatoire générée par le serveur |
| `rp` | Nom du service et RP ID |
| `user` | Identifiant opaque du compte, nom et nom affiché |
| `pubKeyCredParams` | Algorithmes de signature acceptés, par exemple ES256 |
| `authenticatorSelection` | Préférences de découvrabilité et de vérification locale |
| `excludeCredentials` | Identifiants déjà enregistrés à exclure |

Le navigateur appelle ensuite `navigator.credentials.create({ publicKey: optionsCreation })`. Les champs binaires doivent être convertis dans les types attendus par l'API. L'authentificateur crée une paire de clés associée à la RP et retourne un identifiant de credential ainsi que les données nécessaires à l'enregistrement de la clé publique.

La réponse comprend `clientDataJSON` et `attestationObject`. Ce dernier contient notamment les données de l'authentificateur, dont la clé publique au format COSE lors de la création. Le serveur vérifie le challenge, le type `webauthn.create`, l'origine, le hachage du RP ID, les indicateurs requis et les données d'attestation selon sa politique. L'attestation peut renseigner sur la provenance de l'authentificateur ; elle n'est pas une preuve universelle d'identité. Une politique `none` convient lorsque cette provenance n'est pas nécessaire.

Le serveur conserve l'identifiant du credential, la clé publique, le lien avec le compte, le compteur de signatures et éventuellement les transports et informations de sauvegarde. Un compte peut posséder plusieurs Passkeys. Le site ne reçoit jamais la clé privée dans ce protocole.

### 7.3 Authentification : utilisation de la Passkey

Lors d'une connexion, le serveur génère un nouveau challenge. Le navigateur appelle `navigator.credentials.get({ publicKey: optionsAuthentification })`. Si le serveur connaît déjà le compte, il peut proposer une liste `allowCredentials`. Sinon, une Passkey découvrable permet à l'authentificateur de proposer les comptes disponibles pour cette RP. Le serveur retrouve alors le compte à partir du credential et vérifie la cohérence du `userHandle` lorsqu'il est fourni.

```mermaid
sequenceDiagram
 participant B as Navigateur
 participant S as Serveur
 participant A as Authentificateur
 B->>S: Demande de connexion
 S-->>B: Nouveau challenge et options
 B->>A: Demande d'assertion
 A-->>B: Assertion signée
 B->>S: Credential ID et assertion
 S->>S: Vérification du contexte et de la signature
 S-->>B: Session si validation réussie
```

Contrairement à CryptoAuth Lab, WebAuthn ne signe pas simplement le challenge. Les données signées sont :

**authenticatorData || SHA-256(clientDataJSON)**

Le symbole || représente une concaténation. `clientDataJSON` contient notamment le challenge, l'origine et le type `webauthn.get`. `authenticatorData` contient le hachage du RP ID, les indicateurs de présence (UP) et de vérification (UV), ainsi que le compteur de signatures et éventuellement des extensions. La réponse comprend aussi la signature et l'identifiant du credential.

Le serveur doit retrouver la clé publique associée au credential, vérifier le contexte et les indicateurs exigés, vérifier la signature, puis consommer le challenge. Le compteur peut aider à détecter certaines anomalies, mais certains authentificateurs, notamment synchronisés, ne fournissent pas de compteur utile. Il ne faut donc pas le considérer comme une protection universelle contre le clonage. Une fois la réponse validée, le serveur établit sa propre session, par exemple avec un cookie sécurisé.

### 7.4 Biométrie, synchronisation et récupération

La biométrie n'est pas la Passkey. Elle constitue une méthode locale d'autorisation de l'opération cryptographique, au même titre qu'un PIN. Le site ne reçoit ni empreinte digitale ni image du visage. UP indique une interaction de présence ; UV indique qu'une vérification locale a été effectuée. Une application exigeant cette dernière doit demander `userVerification: "required"` et vérifier le résultat côté serveur.

Une Passkey synchronisée peut être rendue disponible sur plusieurs appareils par un fournisseur de gestion d'identifiants. Une Passkey liée à un appareil reste sur son authentificateur. La synchronisation facilite la migration, mais sa sécurité dépend également de la protection du compte du fournisseur. Une connexion depuis un ordinateur peut aussi utiliser un téléphone compatible par un mécanisme inter-appareils, souvent initié par un code QR et utilisant une vérification de proximité.

La perte d'un appareil ne signifie donc pas nécessairement la perte du compte. Une application devrait permettre l'enregistrement de plusieurs Passkeys, leur révocation et une procédure de récupération adaptée au risque. Une récupération par mot de passe faible ou par assistance insuffisamment contrôlée peut compromettre les bénéfices de WebAuthn.

### 7.5 Résistance à l'hameçonnage

Un faux site peut récupérer un mot de passe saisi par Alice. Avec WebAuthn, un site sur un domaine non autorisé ne peut normalement pas obtenir une assertion pour la RP légitime. Le navigateur contrôle le RP ID et le serveur vérifie l'origine incluse dans les données signées. Même si un attaquant capture une assertion, le challenge à usage unique empêche sa réutilisation dans une autre connexion correctement implémentée.

Cette résistance ne signifie pas que toute attaque est impossible. Une session volée, un appareil compromis, une faille dans l'application ou une récupération de compte mal protégée restent des risques. WebAuthn protège l'étape d'authentification, pas l'ensemble de l'application.

### 7.6 Intégration JavaScript avec SimpleWebAuthn

Une bibliothèque telle que SimpleWebAuthn [9] évite de réimplémenter les conversions binaires et les vérifications complexes. L'architecture habituelle comporte quatre routes : génération des options d'inscription, vérification de l'inscription, génération des options de connexion et vérification de la connexion.

Exemple illustratif côté navigateur avec `@simplewebauthn/browser` :

```javascript
import { startRegistration, startAuthentication } from '@simplewebauthn/browser';

async function inscrire() {
    const optionsJSON = await fetch('/register/options').then(r => r.json());
    const response = await startRegistration({ optionsJSON });
    return fetch('/register/verify', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(response)
    });
}

async function connecter() {
    const optionsJSON = await fetch('/login/options').then(r => r.json());
    const response = await startAuthentication({ optionsJSON });
    return fetch('/login/verify', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(response)
    });
}
```

Côté serveur, `@simplewebauthn/server` fournit notamment `generateRegistrationOptions`, `verifyRegistrationResponse`, `generateAuthenticationOptions` et `verifyAuthenticationResponse`. Les fonctions de vérification doivent recevoir le challenge attendu, l'origine attendue et le RP ID attendu ; la vérification de connexion utilise aussi le credential enregistré. Le serveur doit gérer le stockage, les autorisations, la consommation des challenges et les sessions. Cet extrait présente le flux général et ne constitue pas une application exécutable autonome.

## 8. Cas d'utilisation et limites

Les Passkeys sont pertinentes pour les plateformes de commerce électronique, les portails professionnels et les services qui souhaitent réduire les risques associés aux mots de passe. Dans une entreprise, une politique peut privilégier des authentificateurs liés à un appareil ; pour un service grand public, la synchronisation peut faciliter l'adoption. Le choix dépend du niveau de risque, des appareils disponibles et des exigences de récupération.

| Fonctionnalité | CryptoAuth Lab | WebAuthn |
|---|---|---|
| Signature asymétrique | ECDSA | Algorithme négocié |
| Challenge à usage unique | Après correction | À vérifier par le serveur |
| Association cryptographique à la RP | Non | Oui |
| Vérification locale | Non | Selon la politique |
| Identifiants persistants | Non | Possible |
| API standardisée | Non | Oui |

Notre laboratoire conserve la clé privée en mémoire dans le navigateur et les utilisateurs en mémoire sur le serveur. Un rechargement ou un redémarrage peut rendre les identifiants inutilisables. Une clé non exportable via Web Crypto ne bénéficie pas automatiquement d'une protection matérielle. Le laboratoire isole volontairement la cryptographie et le challenge-response pour permettre leur expérimentation avant d'aborder la complexité d'une véritable Passkey.

## 9. Conclusion

La cryptographie asymétrique permet de prouver la possession d'une clé privée sans la transmettre. L'atelier CryptoAuth Lab illustre cette propriété avec RSA, ECDSA et le challenge-response, tout en montrant l'importance de prévenir le rejeu.

WebAuthn complète ces mécanismes par des règles standardisées concernant le contexte Web et les authentificateurs. Les Passkeys rendent ainsi possible une authentification sans mot de passe résistante à l'hameçonnage, à condition de protéger également les sessions, l'inscription et la récupération des comptes.

## 10. Sources

1. IETF — [RFC 8017 : PKCS #1, RSA Cryptography Specifications Version 2.2](https://www.rfc-editor.org/rfc/rfc8017). Spécification de RSA-OAEP et RSA-PSS.
2. NIST — [SP 800-186 : Recommendations for Discrete Logarithm-Based Cryptography](https://csrc.nist.gov/pubs/sp/800/186/final). Paramètres des courbes elliptiques.
3. NIST — [FIPS 186-5 : Digital Signature Standard](https://csrc.nist.gov/pubs/fips/186-5/final). Standard des signatures numériques, notamment ECDSA.
4. Node.js — [Documentation du module Crypto](https://nodejs.org/api/crypto.html). Référence des opérations cryptographiques utilisées dans le laboratoire.
5. W3C — [Web Authentication: An API for accessing Public Key Credentials, Level 3](https://www.w3.org/TR/webauthn-3/). Spécification de WebAuthn et des procédures de vérification.
6. FIDO Alliance — [FIDO Specifications](https://fidoalliance.org/specifications/). Standards FIDO et CTAP.
7. MDN — [Web Authentication API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Authentication_API). Documentation pédagogique des interfaces du navigateur.
8. MDN — [Web Crypto API](https://developer.mozilla.org/en-US/docs/Web/API/Web_Crypto_API). Documentation des opérations cryptographiques côté navigateur.
9. SimpleWebAuthn — [Documentation officielle](https://simplewebauthn.dev/docs/). Exemple de bibliothèque d'intégration WebAuthn.
10. NIST — [SP 800-63B-4 : Authentication and Authenticator Management](https://pages.nist.gov/800-63-4/sp800-63b.html). Recommandations relatives à l'authentification et à la gestion des authentificateurs.
11. NIST — [FIPS 180-4 : Secure Hash Standard](https://csrc.nist.gov/pubs/fips/180-4/upd1/final). Spécification de SHA-256.
12. NIST — [FIPS 197 : Advanced Encryption Standard](https://csrc.nist.gov/pubs/fips/197/final). Spécification d'AES.
