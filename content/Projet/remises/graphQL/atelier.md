+++
title = "Atelier"
weight = 3
+++

# Construire et comparer un serveur GraphQL

## Objectifs

Dans cet atelier, vous allez construire une API GraphQL devant une API REST déjà fonctionnelle pour simuler une vraie situation. Vous allez ensuite connecter l'API à l'application React et comparer les deux façons d'accéder aux mêmes données, soit GraphQL devant REST et REST seulement.

À la fin vous devriez pouvoir :

- définir un schéma GraphQL à partir d'un contrat et des données existantes;
- associer des résolveurs aux champs et réutiliser le contexte d'une requête;
- utiliser DataLoader pour regrouper des appels répétitifs;
- appeler une API externe et traiter les erreurs partielles;
- comparer les requêtes, les données transférées et le travail effectué côté serveur.

---

## Étape 1 - Récupérer et démarrer le projet

Faites un fork du dépôt :

[Lien GitHub](https://github.com/ZachLEws/cours_graphql)

Ensuite, clonez votre fork :

```bash
git clone <URL_DE_VOTRE_FORK>
cd <DOSSIER_DU_PROJET>
```

Le projet utilise Dev Containers pour fournir Node.js, React et les autres dépendances sans devoir les installer sur votre ordinateur. Le voici :

```dockerfile
FROM node:22-slim
WORKDIR /app

COPY package.json package-lock.json* ./
COPY backend-rest/package.json backend-rest/
COPY backend-graphql/package.json backend-graphql/
COPY frontend/package.json frontend/
RUN npm install

COPY . .
EXPOSE 5173 4000 4001
CMD ["npm", "run", "dev"]
```

### Ouvrir le projet dans un conteneur

Dans VS Code :

1. Ouvrez la palette de commandes avec `CTRL + SHIFT + P`.
2. Choisissez **Dev Containers: Open Folder in Container**.
3. Attendez la construction de l'image Docker.

> [!tip]
> Si une erreur se produit au lancement ou que vous préférez utiliser la version Windows :
>
> Dans un terminal à la racine du projet :
>
> 1. Entrer la commande `docker compose up --build`.
> 2. Attendez la construction de l'image Docker.
> 3. Pour l'arrêter, faites `CTRL + C` et ensuite entrez `docker compose down`.

La première construction peut prendre quelques minutes.

Avant de continuer, testez le bon fonctionnement des ports utilisés :

| Service           | Adresse                                                            |
| ----------------- | ------------------------------------------------------------------ |
| Application React | [http://localhost:5173](http://localhost:5173)                     |
| API REST          | [http://localhost:4000/api/posts](http://localhost:4000/api/posts) |
| API GraphQL       | [http://localhost:4001/graphql](http://localhost:4001/graphql)     |

Au début, l'adresse GraphQL ne répondra pas. Pour que ça fonctionne, le fichier du serveur doit être présent.
Le code est partagé avec le conteneur. Les modifications sont donc visibles sans reconstruire l'image.
Reconstruisez seulement après une modification de `package.json`.

### Comprendre le projet fourni

- `backend-rest/` : contient l'API REST et ses données. Ne modifiez pas ce dossier.
- `frontend/` : contient l'interface et l'implémentation REST de référence. Ne modifiez pas les composants React.
- `backend-graphql/package.json` est fourni. Au départ, aucun autre fichier n'est présent dans `backend-graphql/`.
- Dans `frontend/src/api/`, `index.js` décrit la forme des données attendues par l'interface et `rest.js` montre l'implémentation de référence. Votre travail côté client se fait dans `graphql.js`.

L'interface possède un bouton **REST / GraphQL** et un panneau de mesures en bas de page. Les vues à essayer sont **Articles**, le profil d'un auteur, le détail d'un article, **Écrire** et la recherche.

### Problèmes fréquents

- **`Cannot connect to the Docker daemon`** : démarrez Docker Desktop et réessayez.
- **`port is already allocated`** : fermez le programme qui utilise le port ou modifiez les ports utilisés dans le `Dockerfile`, `docker-compose.yml` et tous les fichiers qui contiennent la mention du port.
- **Les changements ne sont pas détectés sous Windows** : placez le projet dans le système de fichiers WSL (par exemple `~/lab-graphql`) plutôt que dans `C:\`.
- **Météo ou pays indisponible** : vérifiez la connexion Internet et l'accès à `open-meteo.com` et `restcountries.com`. Ces services peuvent aussi être temporairement indisponibles.
- **Dépendances manquantes après une modification de `package.json`** : reconstruisez le conteneur avec **Dev Containers: Rebuild and Reopen in Container** ou `docker compose up --build`.

---

## Étape 2 - Observer le contrat REST et celui du frontend

Avant de commencer à programmer :

1. Ouvrez `backend-rest/server.js` et repérez les routes de lecture, de création et de recherche.
2. Essayez quelques routes REST dans un navigateur.
3. Lisez les formes de données documentées dans `frontend/src/api/index.js`.
4. Comparez-les aux données produites par `frontend/src/api/rest.js`.

**À repérer** :

- quelles ressources sont nécessaires au fil, au profil et au détail d'un article;
- quels appels REST sont nécessaires pour obtenir les champs liés (auteur, commentaires);
- quels champs viennent des API externes;
- quelles données le frontend attend après une création ou une recherche.

Les composants React dépendent de ces formes de données. Le but est de remplacer la source des données, pas de réécrire l'interface.

---

Le point d'entrée doit démarrer GraphQL Yoga sur le port `4001` (ou le port que vous avez modifié pour l'API GraphQL), charger le schéma SDL, les résolveurs et créer un contexte neuf pour chaque requête.

Créez le fichier `backend-graphql/server.js`. L'installation de Yoga et le démarrage du serveur ne sont pas un objectif de cet atelier. Voici le code :

```javascript
import { createServer } from "node:http";
import { readFileSync } from "node:fs";
import { createYoga, createSchema } from "graphql-yoga";
import { resolvers } from "./resolvers.js";
import { creerContexte } from "./context.js";

const typeDefs = readFileSync(
  new URL("./schema.graphql", import.meta.url),
  "utf8",
);

const journal = {
  onExecute({ args }) {
    const debut = Date.now();
    const { stats } = args.contextValue;
    return {
      onExecuteDone() {
        console.log(
          `[GraphQL] ${args.operationName ?? "anonyme"} → ${stats.appelsRest} appel(s) REST, ` +
            `${stats.appelsExternes} appel(s) externe(s), ${Date.now() - debut} ms`,
        );
      },
    };
  },
};

const yoga = createYoga({
  schema: createSchema({ typeDefs, resolvers }),
  context: () => creerContexte(),
  graphqlEndpoint: "/graphql",
  maskedErrors: false,
  plugins: [journal],
});

createServer(yoga).listen(4001, () =>
  console.log(
    "API GraphQL prête sur http://localhost:4001/graphql (GraphiQL inclus)",
  ),
);
```

Le serveur importe des fichiers que vous créerez dans les prochaines étapes. Il peut donc afficher des erreurs de démarrage tant que `resolvers.js`, `context.js` et `schema.graphql` ne sont pas créés. Ce code journalise le travail interne du serveur. Le panneau réseau du navigateur voit seulement les requêtes faites par le navigateur.

---

## Étape 4 - Ajouter les appels aux API externes

Les détails d'Open-Meteo et de REST Countries ne sont pas abordés dans les notes. Créez `backend-graphql/externes.js` avec le code suivant :

> [!info]
> Pour utiliser REST Countries, vous n'avez pas besoin d'une clé API, mais son utilisation peut être intéressante.

```javascript
async function json(url, stats) {
  if (stats) stats.appelsExternes++;
  const res = await fetch(url);
  if (!res.ok) throw new Error(`API externe ${res.status} : ${url}`);
  return res.json();
}

export async function obtenirMeteo(ville, stats) {
  const geo = await json(
    `https://geocoding-api.open-meteo.com/v1/search?name=${encodeURIComponent(ville)}&count=1&language=fr`,
    stats,
  );
  const lieu = geo.results?.[0];
  if (!lieu) throw new Error(`Ville introuvable : ${ville}`);
  const m = await json(
    `https://api.open-meteo.com/v1/forecast?latitude=${lieu.latitude}&longitude=${lieu.longitude}&current=temperature_2m,wind_speed_10m`,
    stats,
  );
  return {
    temperature: m.current.temperature_2m,
    vent: m.current.wind_speed_10m,
  };
}

export async function obtenirPays(code, stats) {
  const r = await json(
    `https://restcountries.com/v3.1/alpha/${code}?fields=name,capital,flags,population,translations`,
    stats,
  );
  const p = Array.isArray(r) ? r[0] : r;
  return {
    code,
    nom: p.translations?.fra?.common ?? p.name.common,
    capitale: p.capital?.[0] ?? null,
    drapeau: p.flags.png,
    population: p.population,
  };
}
```

`obtenirMeteo` effectue deux requêtes successives : trouver les coordonnées d'une ville, puis obtenir sa météo. `obtenirPays` récupère les renseignements d'un pays à partir de son code. L'argument `stats` permet de compter les appels externes dans les journaux du serveur.

**Vérification :** les fonctions ne sont pas encore appelées. Elles seront utilisées par les résolveurs dans une étape ultérieure. Une ville introuvable ou une réponse HTTP en erreur doit produire une erreur explicite, et non une fausse météo.

---

## Étape 5 - Construire le contexte de requête

Créez `backend-graphql/context.js` et implémentez `creerContexte()`.

Votre contexte doit fournir :

1. **`stats`** : deux compteurs, un pour les appels REST et l'autre pour les appels externes.
2. **`rest(chemin, options)`** : une fonction qui appelle l'API REST sur `http://localhost:4000`, accepte une méthode HTTP et un corps JSON et retourne le JSON reçu. Une réponse `404` doit être représentée par `null`. Les autres réponses HTTP en erreur doivent produire une erreur.
3. **`loaders`** : les chargeurs DataLoader à ajouter à l'étape 8.

Utilisez `fetch` pour les appels HTTP. Incrémentez le compteur correspondant au moment de chaque appel. Retournez un nouvel objet de contexte et de nouveaux DataLoaders pour **chaque requête GraphQL**. Ne partagez pas leur cache entre des requêtes différentes.

**Pistes de vérifications** :

- un identifiant REST inexistant ne doit pas faire planter la requête GraphQL;
- une erreur REST autre que `404` ne doit pas être transformée en succès;
- les compteurs recommencent à zéro à la requête GraphQL suivante.

---

## Étape 6 - Définir le schéma SDL

Dans le fichier `backend-graphql/schema.graphql`, décrivez le contrat nécessaire à l'interface. Référez-vous aux sections sur les types objets, la nullabilité, les énumérations, les interfaces, les unions, les types d'entrée et `@oneOf` dans les notes. **Écrivez le SDL vous-même** : la liste ci-dessous est le cahier des charges, pas le schéma à recopier.

Le schéma doit contenir :

- les types `Utilisateur`, `Article` et `Commentaire`, avec les champs nécessaires aux vues;
- les champs supplémentaires des données complètes (coordonnées, préférences et métadonnées);
- les objets météo et pays, dont les champs peuvent être absents si un service externe échoue;
- les rôles présents dans les données REST;
- une interface commune aux contenus qui ont un identifiant et un titre;
- une union pour les résultats de recherche, qui peuvent être un utilisateur ou un article;
- un type d'entrée pour créer un article;
- un critère de recherche d'utilisateur qui accepte un identifiant **ou** un courriel;
- les opérations de lecture du fil, d'un utilisateur, d'un article, des commentaires et des résultats de recherche;
- l'opération de création d'article et l'abonnement à un nouvel article;
- un champ de démonstration `ping` qui retourne `pong`.

Vérifiez particulièrement :

- les champs réellement optionnels (bio, météo, pays, capitale, etc.);
- les listes dont les éléments ne doivent pas être `null`;
- les types scalaires compatibles avec les données REST;
- les arguments et valeurs par défaut utilisés par le frontend;
- le champ `nomAffichage`, qui doit coexister avec l'ancien champ `nom` marqué comme obsolète.

Une requête avec un champ absent du schéma doit être rejetée par GraphQL avant l'appel des résolveurs. Utilisez GraphiQL et son panneau de documentation pour inspecter votre schéma (voir [GitHub GraphiQL](https://github.com/graphql/graphiql)).

---

## Étape 7 - Écrire les résolveurs

Créez `backend-graphql/resolvers.js`. Pour chaque résolveur, identifiez les quatre paramètres présentés dans les notes : parent, arguments, contexte et informations d'exécution. Vous n'avez pas besoin d'écrire un résolveur pour les champs dont la valeur existe déjà sous le même nom dans l'objet parent.

### Opérations racines

Associez les opérations du schéma aux routes REST suivantes :

| Besoin GraphQL                               | Source REST                   |
| -------------------------------------------- | ----------------------------- |
| Lire un utilisateur par identifiant          | `GET /api/users/:id`          |
| Lire un utilisateur par courriel             | `GET /api/users?courriel=...` |
| Lire tous les utilisateurs                   | `GET /api/users`              |
| Lire les articles                            | `GET /api/posts`              |
| Lire tous les commentaires                   | `GET /api/comments`           |
| Lire un article                              | `GET /api/posts/:id`          |
| Rechercher dans les utilisateurs et articles | `GET /api/search?q=...`       |
| Créer un article                             | `POST /api/posts`             |

Encodez les valeurs utilisées dans les paramètres d'URL. La route de recherche renvoie un champ `type` qui distingue les deux types de résultats.

### Champs liés

Complétez les résolveurs qui nécessitent une autre source de données :

- les articles d'un utilisateur;
- l'auteur d'un article et l'auteur d'un commentaire;
- les commentaires d'un article;
- la météo du lieu d'un article;
- la météo et le pays du profil d'un utilisateur.

Les articles et les commentaires contiennent un identifiant d'auteur, pas nécessairement l'objet utilisateur complet. Utilisez le parent pour récupérer cet identifiant et le contexte pour obtenir les données correspondantes.

### Recherche polymorphe

La recherche retourne une union. Implémentez la résolution du type concret à partir du champ `type` fourni par la route REST, puis vérifiez que GraphiQL peut demander les champs propres à chaque type avec des fragments en ligne.

### Mutation et abonnement

- La mutation doit transmettre l'entrée à la route de création, retourner l'article créé, puis publier cet article pour l'abonnement.
- L'abonnement doit écouter les événements d'articles publiés et retourner l'article associé à chaque événement.

Vérifiez le comportement d'un identifiant inexistant. Les champs météo et pays doivent rester indépendamment optionnels : une panne d'un service externe ne devrait pas effacer tout le profil.

---

## Étape 8 — Regrouper les accès avec DataLoader

Une requête du fil ou du détail peut résoudre plusieurs auteurs et commentaires. Sans batching, les résolveurs risquent de refaire un appel REST pour chaque élément : c'est le problème N+1 décrit dans les notes.

Ajoutez des DataLoaders dans `creerContexte()` pour :

- charger plusieurs utilisateurs par identifiant;
- regrouper les articles par identifiant d'auteur;
- regrouper les commentaires par identifiant d'article;
- réutiliser le résultat météo pour les articles qui partagent le même lieu.

Pour chaque chargeur, respectez la contrainte des notes : retourner un résultat par clé, dans le même ordre que les clés reçues. Pour les chargeurs de groupes, une clé sans résultat doit recevoir une liste vide ou `null`, selon le champ défini dans votre schéma.

**À vérifier dans le terminal :**

1. Chargez le fil en mode GraphQL.
2. Observez les compteurs affichés par le serveur.
3. Vérifiez que plusieurs auteurs ou articles n'entraînent pas un appel REST individuel par élément.
4. Rechargez une vue et confirmez que les caches ne sont pas partagés entre les opérations.

Ne comparez pas uniquement le nombre affiché dans le panneau du navigateur : les appels REST faits par le serveur GraphQL sont visibles dans son terminal, pas dans le réseau du navigateur.

---

## Étape 9 — Brancher le frontend

Complétez `frontend/src/api/graphql.js` en utilisant `fetch` et les notions des notes sur les opérations, les variables et les réponses GraphQL. N'ajoutez pas de bibliothèque cliente.

Implémentez les fonctions attendues par `frontend/src/api/index.js` :

- `getUsers()`
- `getAllData()`
- `getFeed()`
- `getProfile(id)`
- `getArticle(id)`
- `createArticle(input)`
- `search(terme)`

Pour chaque fonction :

1. pour les fonctions des vues, demandez uniquement les champs utilisés par la vue correspondante;
2. utilisez des variables pour les valeurs dynamiques;
3. donnez un nom explicite à l'opération;
4. retournez exactement la forme attendue par le contrat dans `index.js`;
5. traitez séparément les erreurs HTTP/réseau et le tableau `errors` de GraphQL.

Une réponse GraphQL peut contenir à la fois `data` et `errors`. Pour le profil de Léa Tremblay, conservez les données disponibles et transmettez les erreurs partielles au champ `_erreurs` prévu par le frontend, plutôt que de rejeter tout le profil.

`getAllData()` doit retourner un objet contenant les trois listes `utilisateurs`, `articles` et `commentaires`, avec les champs complets décrits dans `frontend/src/api/index.js`. Cette fonction sert à récupérer les données complètes, contrairement aux fonctions des vues qui ne demandent que les champs nécessaires à l'affichage.

---

## Étape 10 — Tester et comparer

Quand le serveur démarre sans erreur, ouvrez GraphiQL à [http://localhost:4001/graphql](http://localhost:4001/graphql).

### Tests fonctionnels

Effectuez les opérations suivantes dans GraphiQL ou dans l'application :

- vérifier `ping`;
- récupérer les données complètes avec `getAllData()` et vérifier les listes d'utilisateurs, d'articles et de commentaires;
- afficher le fil avec le titre, le lieu, l'auteur, les commentaires et la météo;
- afficher un profil avec ses articles, son pays et sa météo;
- afficher un article avec son auteur et les auteurs de ses commentaires;
- rechercher un terme qui retourne des utilisateurs et des articles;
- créer un article et vérifier qu'il apparaît dans l'application;
- tester un identifiant inexistant et le profil ayant une ville introuvable;
- vérifier l'abonnement à un article publié, si votre éditeur GraphiQL prend en charge les abonnements.

Pour la recherche, utilisez `__typename` et les fragments en ligne, comme dans les notes. Pour les valeurs variables, ne les concaténez pas directement dans le texte de la requête.

### Comparaison REST / GraphQL

Pour les mêmes vues, chargez les données en mode REST puis en mode GraphQL. Notez :

- le nombre de requêtes visibles par le navigateur;
- la taille totale des réponses et la durée affichées par le panneau;
- le nombre d'appels REST et externes journalisés par le serveur GraphQL;
- les différences entre les données transférées et les données affichées;
- les effets du batching dans le fil et dans le détail d'un article.

Les mesures varient avec la latence et la disponibilité des API externes.

## Pour aller plus loin

Utilisez GraphiQL pour essayer des alias, des fragments nommés, `@include` ou `@skip`, et
l'introspection. Ces essais ne nécessitent pas de modifier l'application.

## Solutions

> [!warning]- Solution backend-graphql/context.js
>
> ```javascript
> //backend-graphql/context.js
> import DataLoader from "dataloader";
> import { obtenirMeteo } from "./externes.js";
>
> const REST_URL = "http://localhost:4000";
> const grouper = (cles, items, champ) =>
>   cles.map((c) => items.filter((i) => i[champ] === c));
>
> export function creerContexte() {
>   const stats = { appelsRest: 0, appelsExternes: 0 };
>
>   async function rest(chemin, { method = "GET", body } = {}) {
>     stats.appelsRest++;
>     const res = await fetch(REST_URL + chemin, {
>       method,
>       headers: { "Content-Type": "application/json" },
>       body: body ? JSON.stringify(body) : undefined,
>     });
>     if (res.status === 404) return null;
>     if (!res.ok) throw new Error(`REST ${res.status} sur ${chemin}`);
>     return res.json();
>   }
>
>   const loaders = {
>     utilisateurParId: new DataLoader(async (ids) => {
>       const us = await rest(`/api/users?ids=${ids.join(",")}`);
>       return ids.map((id) => us.find((u) => u.id === id) ?? null);
>     }),
>     articlesParAuteur: new DataLoader(async (ids) =>
>       grouper(
>         ids,
>         await rest(`/api/posts?auteurIds=${ids.join(",")}`),
>         "auteurId",
>       ),
>     ),
>     commentairesParArticle: new DataLoader(async (ids) =>
>       grouper(
>         ids,
>         await rest(`/api/comments?articleIds=${ids.join(",")}`),
>         "articleId",
>       ),
>     ),
>
>     meteoParLieu: new DataLoader((lieux) =>
>       Promise.all(lieux.map((l) => obtenirMeteo(l, stats).catch((e) => e))),
>     ),
>   };
>
>   return { rest, stats, loaders };
> }
> ```

> [!warning]- Solution backend-graphql/externes.js
>
> ```javascript
> //backend-graphql/externes.js
> async function json(url, stats) {
>   if (stats) stats.appelsExternes++;
>   const res = await fetch(url);
>   if (!res.ok) throw new Error(`API externe ${res.status} : ${url}`);
>   return res.json();
> }
>
> export async function obtenirMeteo(ville, stats) {
>   const geo = await json(
>     `https://geocoding-api.open-meteo.com/v1/search?name=${encodeURIComponent(ville)}&count=1&language=fr`,
>     stats,
>   );
>   const lieu = geo.results?.[0];
>   if (!lieu) throw new Error(`Ville introuvable : ${ville}`);
>   const m = await json(
>     `https://api.open-meteo.com/v1/forecast?latitude=${lieu.latitude}&longitude=${lieu.longitude}&current=temperature_2m,wind_speed_10m`,
>     stats,
>   );
>   return {
>     temperature: m.current.temperature_2m,
>     vent: m.current.wind_speed_10m,
>   };
> }
>
> export async function obtenirPays(code, stats) {
>   const r = await json(
>     `https://restcountries.com/v3.1/alpha/${code}?fields=name,capital,flags,population,translations`,
>     stats,
>   );
>   const p = Array.isArray(r) ? r[0] : r;
>   return {
>     code,
>     nom: p.translations?.fra?.common ?? p.name.common,
>     capitale: p.capital?.[0] ?? null,
>     drapeau: p.flags.png,
>     population: p.population,
>   };
> }
> ```

> [!warning]- Solution backend-graphql/resolvers.js
>
> ```javascript
> //backend-graphql/resolvers.js
> import { createPubSub } from "graphql-yoga";
> import { obtenirMeteo, obtenirPays } from "./externes.js";
>
> const pubSub = createPubSub();
>
> export const resolvers = {
>   Query: {
>     ping: () => "pong",
>     utilisateur: (_, { id }, { rest }) => rest(`/api/users/${id}`),
>     utilisateurParCritere: async (_, { critere }, { rest }) => {
>       if (critere.id) return rest(`/api/users/${critere.id}`);
>       const [u] = await rest(
>         `/api/users?courriel=${encodeURIComponent(critere.courriel)}`,
>       );
>       return u ?? null;
>     },
>     utilisateurs: (_, __, { rest }) => rest("/api/users"),
>     articles: async (_, { premier }, { rest }) => {
>       const articles = await rest("/api/posts");
>       return premier == null ? articles : articles.slice(0, premier);
>     },
>     commentaires: (_, __, { rest }) => rest("/api/comments"),
>     article: (_, { id }, { rest }) => rest(`/api/posts/${id}`),
>     rechercher: (_, { terme }, { rest }) =>
>       rest(`/api/search?q=${encodeURIComponent(terme)}`),
>   },
>
>   Mutation: {
>     creerArticle: async (_, { input }, { rest }) => {
>       const article = await rest("/api/posts", {
>         method: "POST",
>         body: input,
>       });
>       pubSub.publish("articlePublie", article);
>       return article;
>     },
>   },
>
>   Subscription: {
>     articlePublie: {
>       subscribe: () => pubSub.subscribe("articlePublie"),
>       resolve: (payload) => payload,
>     },
>   },
>
>   Utilisateur: {
>     nomAffichage: (u) => u.nom,
>     articles: async (u, { premier }, { loaders }) =>
>       (await loaders.articlesParAuteur.load(u.id)).slice(0, premier),
>     meteo: (u, _, { stats }) => obtenirMeteo(u.ville, stats),
>     pays: (u, _, { stats }) => obtenirPays(u.paysCode, stats),
>   },
>
>   Article: {
>     auteur: (a, _, { loaders }) => loaders.utilisateurParId.load(a.auteurId),
>     commentaires: (a, _, { loaders }) =>
>       loaders.commentairesParArticle.load(a.id),
>     meteo: (a, _, { loaders }) => loaders.meteoParLieu.load(a.lieu),
>   },
>
>   Commentaire: {
>     auteur: (c, _, { loaders }) => loaders.utilisateurParId.load(c.auteurId),
>   },
>
>   ResultatRecherche: { __resolveType: (o) => o.type },
> };
> ```

> [!warning]- Solution backend-graphql/schema.graphql
>
> ```graphql
> # backend-graphql/schema.graphql
> enum Role {
>   ETUDIANT
>   ENSEIGNANT
>   ADMIN
> }
>
> interface Contenu {
>   id: ID!
>   titre: String!
> }
>
> type Meteo {
>   temperature: Float!
>   vent: Float!
> }
>
> type Pays {
>   code: String!
>   nom: String!
>   capitale: String
>   drapeau: String!
>   population: Int
> }
>
> type Adresse {
>   rue: String
>   codePostal: String
> }
>
> type Preferences {
>   theme: String
>   notifications: Boolean
> }
>
> type Reseaux {
>   github: String
>   linkedin: String
> }
>
> type Utilisateur {
>   id: ID!
>   nom: String! @deprecated(reason: "Utiliser nomAffichage à la place.")
>   nomAffichage: String!
>   courriel: String!
>   bio: String
>   role: Role!
>   ville: String
>   paysCode: String
>   telephone: String
>   siteWeb: String
>   entreprise: String
>   langue: String
>   fuseauHoraire: String
>   dateInscription: String
>   derniereConnexion: String
>   nbConnexions: Int
>   adresse: Adresse
>   preferences: Preferences
>   reseaux: Reseaux
>   meteo: Meteo # nullable : l'API externe peut échouer
>   pays: Pays # nullable : idem
>   articles(premier: Int = 10): [Article!]!
> }
>
> type Article implements Contenu {
>   id: ID!
>   titre: String!
>   corps: String!
>   datePublication: String!
>   tags: [String!]!
>   lieu: String!
>   statut: String
>   vues: Int
>   langue: String
>   tempsLecture: Int
>   slug: String
>   meteo: Meteo # météo du lieu où l'article a été écrit (nullable : API externe)
>   auteur: Utilisateur!
>   commentaires: [Commentaire!]!
> }
>
> type Commentaire {
>   id: ID!
>   articleId: ID!
>   auteurId: ID!
>   texte: String!
>   date: String!
>   auteur: Utilisateur!
> }
>
> union ResultatRecherche = Utilisateur | Article
>
> input CreationArticleInput {
>   titre: String!
>   corps: String!
>   auteurId: ID!
>   lieu: String!
> }
>
> input CritereUtilisateur @oneOf {
>   id: ID
>   courriel: String
> }
>
> type Query {
>   ping: String!
>   utilisateur(id: ID!): Utilisateur
>   utilisateurParCritere(critere: CritereUtilisateur!): Utilisateur
>   utilisateurs: [Utilisateur!]!
>   articles(premier: Int): [Article!]!
>   commentaires: [Commentaire!]!
>   article(id: ID!): Article
>   rechercher(terme: String!): [ResultatRecherche!]!
> }
>
> type Mutation {
>   creerArticle(input: CreationArticleInput!): Article!
> }
>
> type Subscription {
>   articlePublie: Article!
> }
> ```

> [!warning]- Solution backend-graphql/server.js
>
> ```javascript
> //backend-graphql/server.js
> import { createServer } from "node:http";
> import { readFileSync } from "node:fs";
> import { createYoga, createSchema } from "graphql-yoga";
> import { resolvers } from "./resolvers.js";
> import { creerContexte } from "./context.js";
>
> const typeDefs = readFileSync(
>   new URL("./schema.graphql", import.meta.url),
>   "utf8",
> );
>
> const journal = {
>   onExecute({ args }) {
>     const debut = Date.now();
>     const { stats } = args.contextValue;
>     return {
>       onExecuteDone() {
>         console.log(
>           `[GraphQL] ${args.operationName ?? "anonyme"} → ${stats.appelsRest} appel(s) REST, ` +
>             `${stats.appelsExternes} appel(s) externe(s), ${Date.now() - debut} ms`,
>         );
>       },
>     };
>   },
> };
>
> const yoga = createYoga({
>   schema: createSchema({ typeDefs, resolvers }),
>   context: () => creerContexte(),
>   graphqlEndpoint: "/graphql",
>   maskedErrors: false,
>   plugins: [journal],
> });
>
> createServer(yoga).listen(4001, () =>
>   console.log(
>     "API GraphQL prête sur http://localhost:4001/graphql (GraphiQL inclus)",
>   ),
> );
> ```

> [!warning]- Solution frontend/src/api/graphql.js
>
> ```javascript
> // frontend/src/api/graphql.js
> import { tracked } from "./tracker.js";
>
> async function requete(query, variables = {}, operationName) {
>   const res = await tracked(
>     "/graphql",
>     {
>       method: "POST",
>       headers: {
>         "Content-Type": "application/json",
>         Accept: "application/graphql-response+json, application/json",
>       },
>       body: JSON.stringify({ query, variables, operationName }),
>     },
>     operationName,
>   );
>
>   const json = await res.json().catch(() => null);
>   if (json?.errors && !json.data)
>     throw new Error(json.errors.map((e) => e.message).join(" ; "));
>   if (!res.ok && !json) throw new Error(`HTTP ${res.status}`);
>   return {
>     data: json.data,
>     erreurs: (json.errors ?? []).map((e) => e.message),
>   };
> }
>
> export async function getUsers() {
>   const { data } = await requete(
>     "query Utilisateurs { utilisateurs { id nom } }",
>     {},
>     "Utilisateurs",
>   );
>   return data.utilisateurs;
> }
>
> export async function getAllData() {
>   const { data } = await requete(
>     `
>     query DonneesCompletes {
>       utilisateurs {
>         id nom courriel bio role ville paysCode telephone siteWeb entreprise
>         langue fuseauHoraire dateInscription derniereConnexion nbConnexions
>         adresse { rue codePostal }
>         preferences { theme notifications }
>         reseaux { github linkedin }
>       }
>       articles {
>         id auteurId titre corps datePublication tags lieu statut vues langue
>         tempsLecture slug
>       }
>       commentaires { id articleId auteurId texte date }
>     }`,
>     {},
>     "DonneesCompletes",
>   );
>   return {
>     utilisateurs: data.utilisateurs,
>     articles: data.articles,
>     commentaires: data.commentaires,
>   };
> }
>
> export async function getFeed() {
>   const { data } = await requete(
>     `
>     query Feed {
>       articles { id titre datePublication lieu meteo { temperature vent }
>         auteur { id nom } commentaires { id } }
>     }`,
>     {},
>     "Feed",
>   );
>   return data.articles;
> }
>
> export async function getProfile(id) {
>   const { data, erreurs } = await requete(
>     `
>     query Profil($id: ID!) {
>       utilisateur(id: $id) {
>         id nom bio role ville
>         pays { nom capitale drapeau population }
>         meteo { temperature vent }
>         articles { id titre commentaires { id } }
>       }
>     }`,
>     { id },
>     "Profil",
>   );
>   if (!data.utilisateur) throw new Error("Utilisateur introuvable");
>   return { ...data.utilisateur, _erreurs: erreurs };
> }
>
> export async function getArticle(id) {
>   const { data } = await requete(
>     `
>     query Article($id: ID!) {
>       article(id: $id) {
>         id titre corps datePublication tags lieu
>         meteo { temperature vent }
>         auteur { id nom }
>         commentaires { id texte date auteur { id nom } }
>       }
>     }`,
>     { id },
>     "Article",
>   );
>   if (!data.article) throw new Error("Article introuvable");
>   return data.article;
> }
>
> export async function createArticle(input) {
>   const { data } = await requete(
>     `
>     mutation PublierArticle($input: CreationArticleInput!) {
>       creerArticle(input: $input) { id titre auteur { id nom } }
>     }`,
>     { input },
>     "PublierArticle",
>   );
>   return data.creerArticle;
> }
>
> export async function search(terme) {
>   const { data } = await requete(
>     `
>     query Recherche($terme: String!) {
>       rechercher(terme: $terme) {
>         __typename
>         ... on Utilisateur { id nom }
>         ... on Article { id titre }
>       }
>     }`,
>     { terme },
>     "Recherche",
>   );
>   return data.rechercher;
> }
> ```
