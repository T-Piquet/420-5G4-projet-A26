+++
title = "Notes de cours - GraphQL"
weight = 2
+++

## 1. Introduction

__GraphQL__ est l'une des technologies backend les plus utilisées dans les grandes applications web modernes. GraphQL est à la fois :

* un __langage de requête__ open source pour les API;
* un __environnement d'exécution__ du backend, qui répond à des requêtes avec les données existantes.

Il est utilisé par plusieurs grandes entreprises telles que __Meta, AWS, Github et PayPal__.

### 1.1 Origines

GraphQL a été créé par __Meta (à l'époque Facebook)__ en 2012 pour répondre aux problèmes que leur application mobile rencontrait :

* __réseaux lents__;
* __écrans complexes__;
* __données relationnelles riches__.

En 2015, Meta publie son langage en open source. Trois ans après, GraphQL et ses spécifications sont gouvernés par la __GraphQL Foundation__, une sous-fondation de la __Linux Foundation__. À ce jour, la fondation continue de publier des mises à jour; la dernière mise à jour connue lors de la rédaction de ce cours date de septembre 2026.

### 1.2 Problématiques résolues

#### Over-fetching 

Une API REST retourne souvent toute une ressource (par exemple 25 champs pour un seul utilisateur), alors que le frontend avait seulement besoin du nom et de la photo de profil. L'API REST augmente la bande passante et le temps d'analyse du JSON inutilement.

#### Under-fetching 

Contrairement à l'`over-fetching`, il arrive qu'on veuille afficher plus d'une seule ressource, ce qui nécessite plusieurs appels d'API avec REST.

Imaginons que nous voulons afficher un article avec quelques données de l'utilisateur, les données de l'article et les commentaires de cet article :

1. `GET /users/42/` : aller chercher les données de l'utilisateur
2. ensuite `GET /users/42/posts/` : aller chercher les données des `posts` de l'utilisateur
3. finalement `GET /posts/9/comments/` : aller chercher les commentaires de l'article

>[!info]
>Pour tout ce cours nous allons utiliser un exemple simple d'application de publication d'articles

#### Évolution sans multiplication des versions 

Quand on utilise REST, une mise à jour majeure entraîne souvent la création d'une nouvelle version de l'API (`api/v1/...`, `/api/v2/...`, ...). GraphQL utilise un système de __graphe évolutif__. Le graphe évolutif consiste à ajouter de nouveaux champs et à rendre les anciens champs obsolètes (voir la section [2.4](#24-évolution-du-schéma)).

#### Un seul appel, exactement les champs voulus

Avec GraphQL, on décrit exactement ce qu'on a besoin, et l'API répond avec cette forme :

Dans un fichier .graphql :

```graphql
query {
  utilisateur(id: "42") {
    nom
    articles {
      titre
      commentaires {
        texte
      }
    }
  }
}
```
L'API retourne : 

```json
{
  "data": {
    "utilisateur": {
      "nom": "Zachary Lewis",
      "articles": [
        {
          "titre": "Découvrir GraphQL",
          "commentaires": [{ "texte": "Très clair, merci !" }]
        }
      ]
    }
  }
}
```

> [!info]
> Cet exemple est illustratif : le type `Commentaire` ne sera pas défini dans le schéma de ce cours, contrairement à utilisateur et articles.

### 1.3 Architecture générale et transport HTTP

Une API GraphQL repose sur __3 piliers__ :

1. __Un point d'entrée unique__ qui reçoit les opérations formulées par le client.
2. __Un contrat fortement typé__ (le schéma) qui définit précisément les données exposées et les opérations possibles.
3. __Un moteur d'exécution__ qui compare et valide la requête avec le schéma, puis appelle les fonctions de résolution (_resolvers_) correspondantes.

### 1.4 Transport HTTP

Dans la spécification officielle _GraphQL over HTTP_, le client est recommandé d'envoyer les opérations avec une requête HTTP `POST` dont le corps du JSON contient:

| Champ | Rôle | Obligatoire |
|-------|------|-----------|
| `query` | L'opération | Oui |
| `variables` | Les valeurs des paramètres contenues dans l'opération | Non, si l'opération n'a pas de paramètres |
| `operationName` | Le nom de l'opération à exécuter | Non, si le document contient seulement une opération (recommandé quand même) |

```json
{
  "query": "query Profil($id: ID!) { utilisateur(id: $id) { nom } }",
  "variables": { "id": "42" },
  "operationName": "Profil"
}
```

Les réponses utilisent le type de média (type MIME) `application/graphql-response+json` ou `application/json`, Le corps de la réponse contient la clé `data`, soit les résultats et en cas d'erreurs, la clé `errors`.

--- 

## 2. Modélisation et langage de définition de schéma (SDL)

Le __SDL__ (_Schema Definition Language_) permet de décrire le contrat de l'API quel que soit le langage de programmation utilisé par le serveur. Le contrat est écrit dans un ou plusieurs fichiers `.graphql`.

### 2.1 Types scalaires

GraphQL définit __5 types scalaires__ de base :

| Type | Description |
|------|-------------|
| `Int` | Entier signé de 32 bits |
| `Float` | Nombre à virgule flottante |
| `String` | Chaîne de caractères UTF-8 |
| `Boolean` | `true` ou `false` |
| `ID` | Identifiant unique, sérialisé comme une chaîne |

Des scalaires personnalisés peuvent être ajoutés par le backend (ex. `DateTime`, `Email`, ...).

### 2.2 Types objets

Un type objet est comme un objet dans la `POO`. On définit l'objet avec un nom et des champs typés. C'est la base du schéma GraphQL :

```graphql
type Utilisateur {
  id: ID!
  nom: String!
  courriel: String!
  bio: String
  articles: [Article!]!
}
```

#### Nullabilité et listes

Par défaut, tous les champs peuvent être `null`. Le `!` après le typage signifie qu'un champ est __non nullable__

| Déclaration | La liste peut être `null` ? | Un élément peut être `null` ? | Exemple de valeurs acceptées | Valeurs refusées |
|-------------|:---:|:---:|-------------------------------|------------------|
| `[Article]` | Oui | Oui | `null`, `[]`, `[a, null]` | (aucune) |
| `[Article!]` | Oui | Non | `null`, `[]`, `[a, b]` | `[a, null]` |
| `[Article]!` | Non | Oui | `[]`, `[a, null]` | `null` |
| `[Article!]!` | Non | Non | `[]`, `[a, b]` | `null`, `[a, null]` |

### 2.3 Énumérations, interfaces et unions

* Énumération (`enum`) : permet à une valeur d'être uniquement parmi la liste: 
```graphql
enum Role{
    ETUDIANT
    ENSEIGNANT
    ADMIN
}
```
* Interface (`interface`) : définit un ensemble de champs obligatoires partagés par plusieurs types objets :
```graphql
interface Contenu{
    id: ID!
    titre: String!
}

type Article implements Contenu{
    id: ID!
    titre: String!
    corps: String!
}
```
* Union (`union`) : exprime qu'un champ peut retourner un type objet ou l'autre sans exiger de champs communs :
```graphql
union ResultatRecherche = Utilisateur | Article
```

> [!tip]
> __Interface ou union ?__ Utilisez une `interface` quand les types partagent des champs (ex. `id` et `titre`). Utilisez une `union` quand ils n'ont rien en commun mais peuvent apparaître au même endroit (ex. un résultat de recherche).

### 2.4 Types d'entrée

Lors d'un envoi de données au serveur (par exemple une création d'article), on les regroupe dans un `input` :

```graphql
input CreationArticleInput{
    titre: String!
    corps: String!
    auteurId: ID!
}
```

C'est comme un formulaire, il fait une liste des champs que le client doit remplir.

>[!info]
> __Pourquoi n'utilise-t-on pas `type`?__
> Un type peut contenir des éléments qui ne fonctionnent pas avec JSON : 
>
> * des champs qui ont leurs propres __arguments__;
> * des __cycles__ (ex.: un utilisateur a des articles, chaque article a un auteur, qui est un utilisateur, etc. Une boucle infinie).

#### @oneOf

La directive `@oneOf` permet de remplir un seul champ parmi plusieurs déclarés. On utilise surtout ça pour les recherches, quand on peut chercher un objet par plusieurs champs :

```graphql
input CritereUtilisateur @oneOf {
  id: ID
  courriel: String
}
```

Ici on cherche l'utilisateur soit par son `id`, soit par son `courriel`, mais pas les deux en même temps.

| Valeur envoyée                     | Résultat             |
| ---------------------------------- | -------------------- |
| `{ id: "42" }`                     | Accepté              |
| `{ courriel: "a@b.ca" }`           | Accepté              |
| `{ id: "42", courriel: "a@b.ca" }` | Refusé (deux champs) |
| `{}`                               | Refusé (aucun champ) |

> [!warning]
> Les champs d'un input `@oneOf` doivent être **nullables** (sans `!`), puisqu'un seul des deux sera rempli et l'autre sera null.

### 2.5 Évolution du schéma

Lorsqu'on veut faire évoluer un schéma avec un champ qui ne sera plus utilisé, pour ne pas casser les applications qui utilisent l'API, on marque les anciens champs avec `@deprecated` :

```graphql
type Utilisateur {
  nomComplet: String!
  nom: String @deprecated(reason: "Utiliser nomComplet à la place.")
}
```

Les applications qui utilisent l'API fonctionnent encore et les outils (ex. éditeur de requêtes) avertissent les développeurs que le champ utilisé est rendu obsolète.

--- 

## 3. Opérations clientes et écriture de requêtes

Le client communique avec l'API en envoyant des __opérations__. GraphQL distingue trois types d'opérations, chacune correspond à un type racine du schéma : 

| Opération | Rôle | Type racine |
|-----------|------|-------------|
| `query` | Lecture | `Query` |
| `mutation` | Écriture | `Mutation` |
| `subscription` | Temps réel | `Subscription` |

### 3.1 Anatomie d'une requête

Une requête décrit la structure JSON qu'on attend en retour, la réponse prend la même forme que la requête.

La requête : 

```graphql
query ObtenirUtilisateur {
  utilisateur(id: "42") {
    nom
    articles {
      titre
    }
  }
}
```

La réponse :

```json
{
  "data": {
    "utilisateur": {
      "nom": "Alice Tremblay",
      "articles": [
        { "titre": "Découvrir GraphQL" },
        { "titre": "Les bases du SDL" }
      ]
    }
  }
}
```

| Élément | Exemple | Rôle |
|---------|---------|------|
| Type d'opération | `query` | Indique s'il s'agit d'une lecture, d'une écriture ou d'un abonnement |
| Nom de l'opération | `ObtenirUtilisateur` | Facultatif, mais recommandé (débogage, journaux, `operationName`) |
| Champ racine | `utilisateur` | Point d'entrée, défini dans le type `Query` |
| Argument | `(id: "42")` | Paramètre du champ |
| Ensemble de sélection | `{ nom articles { titre } }` | Les champs demandés, imbriqués autant que nécessaire |

> [!info]
> Un champ ne peut recevoir des arguments que si le schéma les déclare :
>
> ```graphql
> type Utilisateur {
>   articles(premier: Int = 10): [Article!]!
> }
> ```

### 3.2 Variables

Plutôt qu'écrire les valeurs directement dans la requête, on les déclare comme __variables__ pour pouvoir réutiliser la requête :

```graphql
query ObtenirTableauDeBord($idProf: ID!, $limite: Int = 5) {
  enseignant: utilisateur(id: $idProf) {
    nom
    articles(premier: $limite) {
      id
      titre
    }
  }
}
```

Les valeurs des variables sont envoyées séparément, dans le champ `variables` du corps JSON (voir la section [1.4](#14-transport-http)) :

```json
{
  "query": "query ObtenirTableauDeBord($idProf: ID!, $limite: Int = 5) { ... }",
  "variables": { "idProf": "u-17" }
}
```

Les variables : 

* évitent la __concaténation de chaînes__ dans le frontend;
* préviennent les __injections__;
* facilitent la __mise en cache__ (le texte de la requête reste identique peu importe l'appel);
* ont un __type__ obligatoire (`$idProf: ID!`) et peuvent avoir une __valeur par défaut__ (`$limite: Int = 5`).


### 3.3 Alias

Les __alias__ renomment un champ dans la réponse JSON (ex: `enseignant:`). Ils permettent d'utiliser le même champ plusieurs fois avec des arguments différents dans une seule requête : 

```graphql
query {
  enseignant: utilisateur(id: "u-17") {
    nom
  }
  etudiantVedette: utilisateur(id: "u-102") {
    nom
  }
}
```

```json
{
  "data": {
    "enseignant": { "nom": "Marie Gagnon" },
    "etudiantVedette": { "nom": "Karim Haddad" }
  }
}
```

> [!warning]
> Sans alias, ces deux utilisations de `utilisateur` entreraient en conflit, car elles produiraient la même clé dans la réponse.

### 3.4 Fragments

Les fragments permettent de réutiliser des sélections de champs et d'interroger des __types spécifiques__ dans une interface ou dans une union.

#### Fragments nommés

Un fragment avec un nom est déclaré une fois et pour le réutiliser on l'appelle avec l'opérateur `...` :

```graphql
fragment InfosBaseUtilisateur on Utilisateur {
  id
  nom
}
```

#### Fragments en ligne

Un fragment en ligne (`... on Type`) applique une sélection seulement si l'objet retourné est du type indiqué. C'est obligatoire pour les champs qui retournent une __union__ ou une __interface__ (comme `ResultatRecherche`, voir la section [2.3](#23-énumérations-interfaces-et-unions)) :

```graphql
query Recherche($terme: String!) {
  rechercher(terme: $terme) {
    __typename
    ... on Utilisateur {
      ...InfosBaseUtilisateur
    }
    ... on Article {
      id
      titre
    }
  }
}
```

> [!tip]
> Le méta-champ `__typename` retourne le nom du type de chaque objet. Le client s'en sert pour savoir s'il a reçu un `Utilisateur` ou un `Article`.


### 3.5 Directives `@include` et `@skip`

Deux directives permettent d'inclure ou d'exclure un champ selon une valeur booléenne :

```graphql
query Profil($id: ID!, $avecArticles: Boolean!) {
  utilisateur(id: $id) {
    nom
    articles @include(if: $avecArticles) {
      titre
    }
  }
}
```

* `@include(if: true)` : le champ est inclus seulement si la condition est vraie.
* `@skip(if: true)` : le champ est ignoré si la condition est vraie.

### 3.6 Mutations

Une mutation __modifie les données__ du backend :

```graphql
mutation PublierArticle($input: CreationArticleInput!) {
  creerArticle(input: $input) {
    id
    titre
    auteur {
      nom
    }
  }
}
```

```json
{
  "input": {
    "titre": "Découvrir GraphQL",
    "corps": "GraphQL est un langage de requête...",
    "auteurId": "u-17"
  }
}
```

>[!info]
> Deux points importants :
>
> * Les champs racines d'une `Query` peuvent être résolus en parallèle, alors que ceux d'une `Mutation` sont exécutés en file, soit un après l'autre, dans l'ordre d'écriture de la demande. Cela permet d'éviter les conflits d'état.
> * Une mutation retourne généralement l'objet affecté que ce soit par la création ou la modification. Le client peut aussi mettre à jour son cache immédiatement, sans refaire de demande à l'API.

### 3.7 Abonnements

Les abonnements permettent au backend d'__envoyer des événements__ vers le client comme des notifications ou des suivis en direct : 

```graphql
subscription SurveillerArticles {
  articlePublie {
    id
    titre
    auteur {
      nom
    }
  }
}
```

>[!warning]
> Une opération `subscription` ne doit contenir qu'un seul champ racine.

Les requêtes et les mutations produisent __une seule réponse__, par contre, un abonnement produit __une réponse à chaque événement__, tant qu'on ne ferme pas la connexion.

Cela repose sur un service de connexion persistante, tel que __WebSockets__ ou __Server-Sent Events__ (SSE).

> [!info]
> Le choix du protocole de transport n'est pas défini par la spécification GraphQL elle-même : il dépend de l'implémentation du serveur et du client.

### 3.8 Introspection

GraphQL intègre des __méta-champs__ qui permettent au client ou à un outil (comme GraphiQL) d'interroger le schéma pour avoir des informations sur ce dernier :

| Méta-champ | Rôle |
|------------|------|
| `__schema` | Décrit l'ensemble du schéma (types, directives, types racines) |
| `__type(name: "...")` | Décrit un type précis |
| `__typename` | Retourne le nom du type de l'objet courant (utilisable partout) |

```graphql
{
  __type(name: "Utilisateur") {
    name
    fields {
      name
      type {
        name
        kind
      }
    }
  }
}
```

Cela rend possibles l'__autocomplétion__ et la __documentation générée__ en développement.

>[!warning]
> Avant de mettre l'application en production, vérifier s'il est nécessaire de garder l'introspection, car la garder activée peut permettre aux clients de voir toute la structure de l'API, ce qui peut être une source de vulnérabilité.

---

## 4. Développement côté serveur et résolution

### 4.1 Approches de conception

Il existe deux grandes approches pour construire un serveur GraphQL :

| | __Schema-first__ | __Code-first__ |
|---|---|---|
| Point de départ | Des fichiers `.graphql` écrits en SDL | Des classes, types ou décorateurs du code serveur |
| Schéma SDL | Écrit à la main | Généré automatiquement |
| Résolveurs | Associés ensuite à chaque champ | Définis avec les types |
| Avantage | Favorise la discussion autour du __contrat d'API__ avant l'implémentation | Une seule source de vérité, sans duplication entre le schéma et le code |

* __Schema-first__ : les développeurs écrivent le schéma en premier (voir la section [2](#2-modélisation-et-langage-de-définition-de-schéma-sdl)) et définissent ensuite une fonction de résolution pour chaque champ. Cette approche est celle recommandée dans la documentation officielle de GraphQL.
* __Code-first__ : le schéma est dérivé du code. Il existe plusieurs bibliothèques qui fonctionnent comme ça (ex. NestJS, Pothos ou Strawberry).

![VS approche](approches.png)

### 4.2 Cycle de vie d'une requête

Quand un serveur reçoit une demande, il exécute __3 étapes__ :

1. il transforme le texte en arbre syntaxique abstrait (AST). C'est ici que les erreurs syntaxiques sont détectées;
2. il vérifie que la demande respecte le schéma (les champs existent, les types, les arguments et les fragments sont corrects);
3. il parcourt l'arbre et appelle des résolveurs.

> [!info]
> Si l'analyse ou la validation échoue, __aucun résolveur n'est appelé__ : le serveur retourne directement des erreurs. C'est pourquoi le typage fort du schéma protège le backend contre les requêtes invalides.

### 4.3 Résolveurs

Un __résolveur__ est une fonction qui retourne la valeur d'un champ. Chaque résolveur reçoit __quatre paramètres standards__ :

| Paramètre | Contenu |
|-----------|---------|
| `parent` | Résultat du résolveur du champ parent |
| `args` | Arguments passés au champ dans la requête |
| `context` | Objet partagé par tous les résolveurs d'une même requête (connexion à la base de données, utilisateur authentifié, etc.) |
| `info` | Informations techniques sur l'exécution et l'AST (utile pour optimiser les requêtes SQL) |

```javascript
const resolvers = {
  Query: {
    utilisateur: (parent, args, context, info) => {
      return context.db.utilisateurs.findById(args.id);
    },
  },
  Utilisateur: {
    articles: (parent, args, context) => {
      // 'parent' contient l'objet Utilisateur retourné au niveau supérieur
      return context.db.articles.findByAuteurId(parent.id, args.premier);
    },
  },
};
```

> [!tip]
> Un résolveur peut retourner une valeur directe ou une __promesse__ (`async`).

#### Résolveurs par défaut

L'écriture d'un résolveur n'est pas nécessaire pour chaque champ. Si aucun résolveur n'est défini, le moteur lit la __propriété du même nom__ sur l'objet `parent`. Dans l'exemple ci-dessus, `Utilisateur.nom` et `Article.titre` n'ont pas besoin de résolveur. Seulement les champs qui demandent une certaine logique ou un accès à une autre source de données ont un résolveur défini.

#### Agrégation de sources

Un avantage majeur des résolveurs est l'__agrégation__. Chaque champ peut provenir d'une source différente. Par exemple, `utilisateur` peut venir d'une base MySQL, alors que `articles` vient d'une API REST interne.

### 4.4 Exécution pas à pas

Prenons cette requête :

```graphql
{
  utilisateur(id: "42") {
    nom
    articles {
      titre
    }
  }
}
```

Le moteur parcourt l'arbre de haut en bas :

1. `Query.utilisateur` est appelé avec `args.id = "42"` et retourne un objet `Utilisateur`.
2. Pour cet objet, `nom` (résolveur par défaut) et `Utilisateur.articles` sont résolus. Le `parent` de `articles` est l'objet de l'étape 1.
3. Pour __chaque__ `Article` retourné, `titre` est résolu (résolveur par défaut).

### 4.5 Le problème N+1 et DataLoader

Le fonctionnement de GraphQL a un piège. Imaginons qu'on a une requête qui retourne __N utilisateurs__ avec chacun leurs articles. Le résolveur `Utilisateur.articles` est appelé __une fois par utilisateur__, ce qui donne :

- __1__ requête pour obtenir la liste des utilisateurs;
- __N__ requêtes pour obtenir les articles de chaque utilisateur.

C'est cela qu'on appelle le __problème N+1__. Il peut faire exploser le nombre d'accès à la base de données.

> [!info]
> Cet exemple est illustratif : notre schéma n'a pas de champ retournant une liste d'utilisateurs.

La solution la plus utilisée est le __batching__. Il consiste à regrouper les demandes faites pendant le même cycle d'exécution en une seule demande. L'outil classique pour faire du batching est le __DataLoader__ :

```javascript
const DataLoader = require('dataloader');

// Appelé UNE fois avec tous les identifiants collectés
const chargeurArticles = new DataLoader(async (idsAuteurs) => {
  const articles = await db.articles.findByAuteurIds(idsAuteurs);
  // Doit retourner un résultat par identifiant, dans le même ordre
  return idsAuteurs.map((id) => articles.filter((a) => a.auteurId === id));
});

const resolvers = {
  Utilisateur: {
    articles: (parent, args, context) =>
      context.chargeurs.articlesParAuteur.load(parent.id),
  },
};
```

> [!warning]
> Il faut créer les loaders __à chaque requête__ dans le `context` et pas juste une fois pour tout le serveur. Sinon, le cache interne pourrait servir des données d'un utilisateur à un autre.

### 4.6 Erreurs et nullabilité

Si notre résolveur échoue, GraphQL __ne fait pas échouer toute la réponse__. L'erreur produite est ajoutée au tableau `errors` et le champ qui produit l'erreur devient `null`.

Si jamais notre champ est défini comme __non nullable__ dans notre schéma avec le `!` (voir la section [2.2](#22-types-objets)), l'erreur __remonte__ jusqu'au premier parent nullable qui devient `null` à sa place.

Par exemple, si le résolveur de `courriel: String!` échoue :

```json
{
  "data": { "utilisateur": null },
  "errors": [
    {
      "message": "Impossible de lire le courriel",
      "path": ["utilisateur", "courriel"]
    }
  ]
}
```

Ici, `utilisateur` peut être `null`. C'est lui qui devient `null` et pas juste `courriel`.

---

## 5. Consommation côté client et outillage

### 5.1 Appels directs

Une requête GraphQL est une __requête HTTP classique__ (voir la section [1.4](#14-transport-http)). On peut donc l'exécuter sans bibliothèque spécialisée, avec `fetch` :

```javascript
const response = await fetch('/graphql', {
  method: 'POST',
  headers: {'Content-Type': 'application/json'},
  body: JSON.stringify({
    query: 'query($id: ID!) {utilisateur(id: $id) {nom}}',
    variables: {id: 'u-102'},
  }),
});

const {data, errors} = await response.json();
```

Il faut gérer __deux niveaux d'erreurs__ :

| Niveau | Comment le détecter | Exemple |
|--------|---------------------|---------|
| __HTTP / réseau__ | `response.ok` est faux, ou `fetch` lance une exception | Serveur injoignable, erreur 500 |
| __GraphQL__ | Le tableau `errors` est présent dans le JSON | Un résolveur a échoué (voir la section [4.6](#46-erreurs-et-nullabilité)) |

> [!warning]
> Selon le serveur et le type de réponse, une erreur GraphQL peut arriver avec un code HTTP `200`. Il ne suffit donc pas de vérifier `response.ok`. Il faut aussi regarder `errors`. De plus, `data` et `errors` peuvent être présents __en même temps__ (résultat partiel).

### 5.2 Clients spécialisés

Pour une vraie application complète, on utilise généralement un __client GraphQL__. Il s'occupe de la partie redondante et ajoute certaines fonctionnalités que `fetch` n'offre pas :

- l'envoi des requêtes et la gestion des états (__chargement__, __erreur__, __succès__) ;
- un __cache côté client__ ;
- la mise à jour de l'interface après une mutation ;
- l'intégration avec le framework front-end (hooks React, par exemple).

| Client | Particularités |
|--------|----------------|
| __Apollo Client__ | Très répandu, cache normalisé, écosystème riche |
| __urql__ | Plus léger et modulaire, extensible par des échangeurs (*exchanges*) |
| __Relay__ | Développé par Meta, très performant, impose des conventions strictes sur le schéma et les requêtes |
| __graphql-request__ | Client minimal : simplifie l'appel HTTP sans cache |

#### Le cache normalisé

Un cache __normalisé__ ne garde pas les réponses comme elles arrivent. Il les découpe en objets, chacun identifié par une clé construite selon le `__typename` et son `id` (par exemple `Utilisateur:42`). Si deux requêtes retournent le même objet, il sauvegarde qu'une seule copie en cache.

C'est ce qui explique deux conseils vus plus tôt :

- demander `id` et `__typename` dans les sélections (voir la section [3.4](#34-fragments)) ;
- faire retourner à une mutation l'objet modifié (voir la section [3.6](#36-mutations)) : le client met alors à jour l'objet en cache, et __toute l'interface qui l'affiche se rafraîchit__ sans nouvelle requête.

> [!info]
> Les clients ajoutent généralement `__typename` automatiquement aux requêtes. L'`id`, par contre, doit être demandé explicitement.

### 5.3 `fetch` ou client spécialisé ?

| | `fetch` | Client spécialisé |
|---|---|---|
| Dépendance à ajouter | Aucune | Oui |
| Cache | À écrire soi-même | Intégré |
| États de chargement et d'erreur | À gérer manuellement | Fournis |
| Adapté à | Un script, un test, une petite application | Une application avec beaucoup d'écrans et de données partagées |

### 5.4 Outils de test et de débogage

| Outil | Usage |
|-------|-------|
| __GraphiQL__ | Éditeur de requêtes dans le navigateur, avec autocomplétion et documentation |
| __Postman__ | Tester des requêtes GraphQL en plus d'autres types d'API |
| __Insomnia__ | Même usage, avec un focus sur les requêtes et les variables |

Ces outils permettent de :

- __explorer le schéma__ (grâce à l'introspection, voir la section [3.8](#38-introspection)) ;
- __tester des requêtes__ et leurs __variables__ ;
- __inspecter les en-têtes__ envoyés et reçus (authentification, type de contenu).

> [!info]
> Ces outils sont surtout utilisés pour le développement, car si l'introspection est désactivée en production, ces outils ne pourront plus charger le schéma automatiquement.

---

## 6. Comparaison avec REST et choix d'architecture

GraphQL ne remplace pas REST dans tous les cas. Ces deux types d'API ont des approches qui répondent à des besoins différents. Cette section aide à choisir lequel utiliser.

* __REST__ organise l'API autour de __ressources__. Chaque ressource est accessible par son propre URL et le serveur décide de la forme de la réponse.
* __GraphQL__ organise l'API autour d'un __graphe de données__. Le client décrit son besoin et le serveur répond avec la forme demandée.

### 6.1 Comparaison générale

| Critère | API REST | API GraphQL |
|---------|----------|-------------|
| __Points d'accès__ | Multiples URL (`/users`, `/posts/:id`) | Point d'entrée unique (`/graphql`) |
| __Structure des données__ | Fixée par le serveur | Définie par le client dans la requête |
| __Over-fetching / under-fetching__ | Fréquents (voir la section [1.2](#12-problématiques-résolues)) | Évités : le client demande les champs exacts |
| __Gestion des erreurs__ | Codes HTTP (`404`, `400`, `500`) | Souvent HTTP `200` avec un tableau `errors` et des données partielles |
| __Mise en cache__ | Cache HTTP natif par URL (`ETag`, CDN) | Plus complexe en HTTP ; repose sur le cache client normalisé ou les *persisted queries* |
| __Documentation / contrat__ | Externe (OpenAPI / Swagger) | Intégré nativement via le schéma SDL |
| __Évolution__ | Souvent par versions (`/v1`, `/v2`) | Évolution continue du schéma (`@deprecated`) |
| __Temps réel__ | Solutions à part (WebSockets, SSE) | Intégré au langage (`subscription`) |
| __Transfert de fichiers__ | Natif et simple (`multipart/form-data`) | Moins adapté (souvent délégué à un point d'accès REST dédié) |
| __Complexité côté serveur__ | Plus simple à mettre en place | Plus de concepts (schéma, résolveurs, N+1) |

![Comparaison REST et GraphQL](comparaison.png)

### 6.2 Points d'attention

#### Gestion des erreurs

Avec REST, le __code HTTP__ indique le résultat. Avec GraphQL, une requête peut réussir __en partie__. Le serveur retourne les données disponibles en plus d'un tableau `errors` (voir les sections [4.6](#46-erreurs-et-nullabilité) et [5.1](#51-appels-directs)).

> [!info]
> Le code HTTP dépend du type de réponse. Avec `application/json`, c'est souvent `200` même en cas d'erreur GraphQL. Avec `application/graphql-response+json`, les erreurs de requête (syntaxe, validation) utilisent des codes HTTP `4xx` plus significatifs.

#### Mise en cache

Avec REST, les caches HTTP et les CDN se basent sur l'__URL__ et sur la méthode `GET` pour identifier et mémoriser chaque réponse. Avec GraphQL, on utilise souvent __une seule URL__ avec des requêtes `POST`. Cela empêche les caches HTTP traditionnels de distinguer les requêtes et de les mettre en cache par défaut.

Plusieurs solutions existent :

- le __cache normalisé côté client__ (voir la section [5.2](#52-clients-spécialisés));
- les __persisted queries__ : le client envoie un __identifiant__ (un hash) plutôt que le texte complet de la requête, ce qui permet d'utiliser `GET` avec une URL stable que les CDN savent mettre en cache;
- un cache côté serveur, au niveau des résolveurs.

#### Transfert de fichiers

La spécification officielle GraphQL __ne définit pas__ le téléversement de fichiers. Il existe des solutions communautaires, mais on préfère :

- un __point d'accès REST dédié__ au téléversement;
- ou une mutation qui retourne une __URL pré-signée__ vers un service de stockage, où le client envoie ensuite le fichier directement.

#### Coût des requêtes et sécurité

GraphQL se base sur une approche où le client choisit la forme de la requête, il peut en écrire une __très coûteuse__, par exemple en imbriquant des champs sur plusieurs niveaux. Avec REST, le coût de chaque URL est plus prévisible.

On se protège avec :

- une __limite de profondeur__ des requêtes;
- une __analyse du coût__ (*query complexity*);
- des __persisted queries__ autorisées seulement (liste blanche);
- la __désactivation de l'introspection__ en production (voir la section [3.8](#38-introspection)).

> [!warning]
> La limitation du débit (*rate limiting*) par URL, courante en REST, ne fonctionne pas telle quelle avec GraphQL. Toutes les requêtes passent par la même URL et leur coût varie énormément. On va alors limiter selon le __coût calculé__ de chaque requête.

### 6.3 Quand choisir quoi ?

| Privilégier __GraphQL__ | Privilégier __REST__ |
|-------------------------|----------------------|
| Applications __mobiles__ ou __tableaux de bord riches__ | Services __CRUD simples__ |
| Besoins de données __très variables__ selon les écrans | __API publiques__ standards, où le cache HTTP / CDN est prioritaire |
| __Agrégation__ de multiples microservices ou sources de données | __Téléversement / téléchargement__ de fichiers binaires |
| Plusieurs clients différents (web, mobile, partenaires) avec des besoins distincts | Équipe qui connaît bien REST, avec peu de besoins de flexibilité |

> [!tip]
> __Ce n'est pas un choix exclusif.__ Une architecture courante place un serveur GraphQL __devant__ des services REST existants. Les résolveurs appellent ces services (voir « Agrégation de sources » à la section [4.3](#43-résolveurs)). Le client profite de la flexibilité de GraphQL sans réécrire le backend.

![GraphQL devant REST](graphqlInFront.png)

---

## 7. Sources

* **GraphQL Foundation — Redesign de GraphQL.org (sept. 2025) :** [https://graphql.org/blog/2025-09-08-announcing-graphqldotorg/](https://graphql.org/blog/2025-09-08-announcing-graphqldotorg/)
* **Spécification GraphQL officielle :** [https://spec.graphql.org/](https://spec.graphql.org/)
* **Annonce de la spécification GraphQL — septembre 2026 (nov. 2026) :** [https://graphql.org/blog/2026-11-13-september-2026-graphql-spec/](https://graphql.org/blog/2026-11-13-september-2026-graphql-spec/)
* **Spécification *GraphQL over HTTP* :** [https://http-spec.graphql.org/](https://http-spec.graphql.org/)
* **Annonce de la spécification *GraphQL over HTTP* (nov. 2026) :** [https://graphql.org/blog/2026-11-12-announcing-the-graphql-over-http-spec/](https://graphql.org/blog/2026-11-12-announcing-the-graphql-over-http-spec/)
* **Documentation officielle — Sécurité GraphQL (mise à jour nov. 2026) :** [https://graphql.org/learn/security/](https://graphql.org/learn/security/)
* **Répertoire officiel des fournisseurs et outils GraphQL :** [https://graphql.org/resources/vendors/](https://graphql.org/resources/vendors/)
* **Apollo Blog — Analyse du *Gartner Hype Cycle for APIs 2026* (juill. 2026) :** [https://www.apollographql.com/blog/what-we-think-the-2026-gartner-hype-cycle-gets-right-about-graphql](https://www.apollographql.com/blog/what-we-think-the-2026-gartner-hype-cycle-gets-right-about-graphql)
* **Guide de synthèse GraphQL 2026 (juill. 2026) :** [https://medium.com/@basukori8463/graphql-in-2026-the-complete-zero-to-hero-guide-5aed7ead1c4c](https://medium.com/@basukori8463/graphql-in-2026-the-complete-zero-to-hero-guide-5aed7ead1c4c)
* **Bonnes pratiques de sécurité API GraphQL (2026) :** [https://ammune.ai/blog/graphql-api-security-best-practices](https://ammune.ai/blog/graphql-api-security-best-practices)
* **Github de dataloader :** [https://github.com/graphql/dataloader](https://github.com/graphql/dataloader)