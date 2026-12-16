+++
title = "Notes de cours"
weight = 2
+++

# Notes de cours sur MCP


## 1. Le problème
Avant que MCP n'existe, il fallait avoir un connecteur pour chaque app/outil, donc si une personne utilise plusieurs applications qui ont besoin d'une connexion à l'intelligence artificielle, il fallait avoir un connecteur pour relier chaque application. Ce problème était N×M. Travailler avec une intelligence artificielle qui accède aux applications était difficile et fastidieux.

Maintenant, comment MCP (Model Context Protocol) règle le problème? Ce protocole devient le standard du connecteur, comme l'USB-C est devenu le standard pour connecter les appareils. Avec ce nouveau protocole, les connexions deviennent N+M : le protocole + toutes les configurations pour chaque application, comme Blender, Roblox Studio et toutes les applications de base de données : Firebase, Neon, Render, Supabase, etc. Au lieu d'écrire chaque connexion appropriée pour l'IA, il faut seulement écrire la connexion de l'application en suivant le protocole MCP.

Comment est apparu MCP? Le 25 novembre 2024, Anthropic a publié MCP pour le monde entier comme le standard de connexion à l'IA.

Par exemple, un serveur MCP GitHub peut se connecter à différents agents IA comme Claude, Opencode, Cursor, etc.


## 2. L'architecture

Comment MCP est organisé? Plusieurs personne pensesnt que MCP est un plugin pour connecter une IA à une application, mais c'est plutôt un protocole avec trois rôles bien séparés : l'hôte, le client et le serveur.

- **L'hôte**, c'est l'application d'IA qu'on ouvre : Claude Desktop, Opencode, Cursor, etc. C'est l'hôte qui contient le modèle et sa fenêtre de contexte.
- **Le client** est à l'intérieur de l'hôte. Il y a un client pour chaque serveur, donc si l'hôte est connecté à trois serveurs, il a trois clients.
- **Le serveur** est un programme séparé qui montre ce qu'il est capable de faire : lire des fichiers, chercher dans une base de données, créer une issue sur GitHub, etc. Par exemple, un serveur MCP pour Blender permet à l'IA de créer des objets 3D directement dans Blender, tandis qu'un serveur pour une base de données lui permet de faire des requêtes.

Comment le client et le serveur se parlent? Avec des messages JSON-RPC 2.0. C'est comme appeler une fonction, mais en JSON : on donne le nom de la méthode, les paramètres et un identifiant pour retrouver la bonne réponse.

```json
{
  "jsonrpc": "2.0",
  "id": 1,
  "method": "tools/call",
  "params": { "name": "search_notes", "arguments": { "query": "docker" } }
}
```

Si vous avez déjà utilisé un éditeur de code avec un *language server* (LSP), c'est la même idée : un seul protocole pour que n'importe quel éditeur parle à n'importe quel langage. MCP fait la même chose, mais entre les applications d'IA et les outils. Par contre, MCP s'occupe seulement de l'échange de contexte, donc ce n'est pas un framework pour construire des agents.

## 3. Les primitives

Qu'est-ce qu'un serveur peut offrir? Il y a trois types de capacités, et la différence entre elles, c'est **qui décide** de les utiliser :

- **Tools (outils)** : des actions que le **modèle** décide d'appeler, comme `search_notes` ou `send_email`. Chaque outil décrit ses paramètres avec un schéma JSON, comme ça le modèle sait comment l'appeler.
- **Resources (ressources)** : des données avec une URI, comme `file:///notes.md`, que l'**application** peut lire et ajouter au contexte.
- **Prompts** : des modèles d'instructions déjà prêts que l'**utilisateur** choisit, par exemple « résumer cette pull request ».

Le client peut aussi offrir quelque chose au serveur : l'**élicitation**. C'est quand le serveur a besoin de demander une information à l'utilisateur, comme une confirmation ou un paramètre qui manque. Le protocole a aussi des utilitaires : le suivi de progression, l'annulation, la pagination et la mise en cache.

Pour une personne qui commence avec MCP, les tools sont la partie la plus importante à comprendre, puisque c'est ce que la plupart des serveurs utilisent et c'est ce qu'on va construire dans l'atelier.

## 4. Les transports

Comment les messages voyagent entre le client et le serveur? Ça dépend du transport :

- **stdio** : l'hôte lance le serveur comme un programme sur la même machine et lui parle avec l'entrée et la sortie standard, comme deux commandes reliées avec un `|` dans un terminal. C'est le plus simple pour un serveur local.
- **Streamable HTTP** : le serveur est à distance et reçoit des requêtes HTTP POST. C'est ce qu'on utilise pour un service hébergé.

L'ancien transport HTTP+SSE est déprécié. L'autorisation (OAuth) est faite pour les transports HTTP, tandis qu'un serveur stdio prend ses identifiants dans les variables d'environnement.

## 5. MCP sans état (version 2026-07-28)

C'est le plus gros changement depuis que MCP existe, et c'est la version sur laquelle j'ai concentré ma recherche. Mais qu'est-ce que ça veut dire « sans état »?

**Avant**, le client commençait toujours par une poignée de main (`initialize`). En HTTP, le serveur pouvait ensuite donner un identifiant de session (`Mcp-Session-Id`) pour se souvenir du client d'une requête à l'autre. Le problème, c'est qu'un gros service fait tourner plusieurs copies de son serveur derrière un répartiteur de charge. Si la prochaine requête arrive sur une autre copie, cette copie ne connaît pas la session.

**Maintenant**, chaque requête est autonome : elle apporte la version du protocole et les capacités du client dans un champ `_meta`. Donc n'importe quelle copie du serveur peut répondre.

Voici les nouveautés principales :

- **`server/discover`** remplace la poignée de main. Le serveur est obligé de l'avoir, mais le client n'est pas obligé de l'appeler. La réponse peut être gardée en cache (`ttlMs`).
- **Les requêtes en plusieurs allers-retours (MRTR)** : quand le serveur a besoin d'une information, il répond `InputRequiredResult` au lieu d'envoyer lui-même une requête au client. Le client donne l'information et renvoie sa requête.
- **Les handles** : pour garder un état entre deux appels (un panier, une partie de quiz), le serveur crée un identifiant que le modèle lui renvoie comme argument au prochain appel d'outil.
- **Les en-têtes `Mcp-Method` et `Mcp-Name`** disent en HTTP quelle méthode et quel outil sont appelés, ce qui aide pour le routage.
- **Sampling, Roots et Logging** sont dépréciés, et **Tasks** devient une extension officielle.

Pour comprendre, imaginez un restaurant. Avant, MCP était comme un serveur qui se souvient de votre table, tandis que maintenant, c'est comme un comptoir où vous redonnez votre commande au complet à chaque fois.

Un détail que j'ai remarqué pendant ma veille : le diagramme généré par Gemini disait que le client appelle toujours `server/discover`, alors que la documentation officielle dit que c'est optionnel pour le client. Donc il est bon de vérifier ce genre de détail directement dans le changelog officiel.

## 6. Utiliser un serveur MCP existant

- Utiliser un serveur existant avant d'en construire un permet de se faire un modèle mental de MCP.
- Pour utiliser un serveur MCP existant, pas besoin de programmer : il suffit de connecter le serveur existant au client.

> [!WARNING]
> Un serveur MCP, c'est du code qui roule sur votre machine. N'installez que des serveurs de confiance.

### Dans Claude Code
Tout ce qui suit « -- » est la commande qui lance le serveur.

Ici, le serveur tourne dans Docker.

```bash
claude mcp add notes -- docker run -i --rm -v /chemin/vers/content:/notes:ro -e NOTES_DIR=/notes mcp-atelier node corrige/serveur.mjs
```

`claude mcp add` est la commande pour ajouter un serveur existant. Une fois le serveur ajouté, vérifiez avec `/mcp` : le serveur doit être visible dans la liste.

### Les portées (scopes) dans Claude Code
| Portée | Où le serveur est disponible |
|---|---|
| `local` (par défaut) | Seulement dans le dossier où la commande a été tapée |
| `user` | Dans tous les dossiers, pour votre compte |
| `project` | Dans le projet, via un fichier `.mcp.json` partagé dans le dépôt |

Pour avoir accès à un serveur MCP partout sur la machine, choisissez la portée `user`.

### Dans Opencode
Pour connecter un serveur existant dans Opencode, il y a deux façons :
1. Ajouter un fichier `opencode.jsonc`
2. Utiliser la commande `opencode mcp add` (avec `--global` pour tous les projets)

```jsonc
{
  "mcp": {
    "servers": {
      "notes": {
        "type": "local",
        "command": ["docker", "run", "-i", "--rm",
                    "-v", "/chemin/vers/content:/notes:ro",
                    "-e", "NOTES_DIR=/notes",
                    "mcp-atelier", "node", "corrige/serveur.mjs"],
        "protocol": "2026-07-28",
        "codemode": false
      }
    }
  }
}
```

#### Type
`local` : utilisé pour les serveurs locaux, avec stdio.

`remote` : utilisé pour les serveurs distants, avec une URL.

#### Protocole
`auto` : le protocole est choisi automatiquement. Le client essaie d'abord `2026-07-28` avec `server/discover`; si le serveur ne le supporte pas, il utilise l'ancienne version avec `initialize`.

`legacy` : le client envoie un `initialize` et utilise des sessions, puisque legacy utilise les versions jusqu'à `2025-11-25`.

`2026-07-28` : le protocole est sans état et utilise la dernière version.

#### Codemode
`false` : pour voir les appels d'outils directement.

`true` : l'IA écrit du code pour appeler plusieurs outils, au lieu de les appeler un après l'autre.

Pour vérifier que le serveur MCP est connecté, utilisez `/mcps` ou `opencode mcp list`.

### Vérifier que l'IA utilise vraiment le serveur
L'IA peut contourner les outils en utilisant des commandes comme `grep` au lieu d'utiliser le serveur. Si l'IA n'utilise pas les outils, bloquez l'accès aux outils comme `Bash`, `Read`, `Grep` et `Glob`.


## 7. Créer son premier serveur

Maintenant qu'on sait utiliser un serveur, on en construit un. On utilise le SDK officiel en TypeScript/JavaScript, puisque sa version 2 supporte la version 2026-07-28. Un serveur MCP, c'est un petit programme qui expose des outils.

### Installation avec Docker

Pas besoin d'installer les dépendances comme Node sur sa machine. L'environnement est aussi le même pour tout le monde, donc l'atelier devrait fonctionner pour tout le monde, et le serveur est bien isolé.
- Le dossier contient seulement deux fichiers : `serveur.mjs` et `Dockerfile`.

```dockerfile
FROM node:24-slim
WORKDIR /app
RUN npm init -y > /dev/null && npm install --no-audit --no-fund @modelcontextprotocol/server@2.5.0 zod
COPY serveur.mjs .
CMD ["node", "serveur.mjs"]
```

`FROM` : on part d'une image qui contient déjà Node 24.

`WORKDIR` : le dossier de travail dans le conteneur.

`RUN` : installe le SDK et zod dans l'image.

`COPY` : copie le code du serveur dans l'image.

`CMD` : la commande lancée au démarrage du conteneur, pour lancer notre serveur MCP.

```bash
docker build -t mon-serveur .
```

### Le connecter à un client

Voici la commande pour démarrer le conteneur et ajouter le serveur à un client, ici Claude Code. Le `-i` est obligatoire pour que le serveur communique en stdio. Le `--rm` est utilisé pour supprimer le conteneur dès qu'il s'arrête.

```bash
claude mcp add mon-serveur -- docker run -i --rm mon-serveur
```

### Tester avec Claude

Après avoir connecté le serveur à Claude, vérifier que tout marche :
1. Lancer `claude` et taper `/mcp` : `mon-serveur` doit être « connected ».
2. Poser une question qui a besoin de l'outil, par exemple « Quand est la remise du TP final? »
3. Vérifier que le bloc « mon-serveur » apparaît. C'est la preuve que l'IA utilise l'outil du serveur.
4. Si l'outil n'est pas utilisé, il faut améliorer la description, puisque c'est la seule chose que le modèle lit pour choisir un outil à utiliser.


## 8. Bien écrire ses outils

Un outil qui marche n'est pas forcément un bon outil : le modèle ne voit jamais le code, seulement le nom, la description, les paramètres et le texte renvoyé. Il faut donc bien écrire le nom, la description, les paramètres et le retour.

### Un nom clair

Un verbe + un objet, en minuscules avec des `_` : `lister_notes`, `chercher_notes`, `lire_note`, etc.

### Une description précise
Une bonne description doit être compréhensible par un humain, comme un texte clair et concis, puisque c'est la seule chose que le modèle lit pour décider quel outil il va utiliser. Avec une description vague, l'IA ne sait pas quand elle doit utiliser l'outil.
- Il faut dire ce que fait l'outil, sur quelles données il travaille et quand l'utiliser.

```js
// Vague
description: 'Cherche un mot dans toutes les notes de cours et retourne les lignes qui le contiennent.',

// Précis
description: 'Cherche un mot dans les pages du site du cours 420-5G4 (notes, ateliers, énoncé du projet). '
           + 'Utilise cet outil pour toute question sur le contenu du cours.',
```

### Des paramètres bien décrits

Le schéma zod sert à dire au modèle quoi envoyer, et le SDK refuse automatiquement les mauvais appels. Par exemple : `.describe()` pour expliquer un paramètre, `.min(2)` pour refuser un mot trop court.

```js
inputSchema: z.object({ mot: z.string().min(2).describe('Le mot à chercher') }),
inputSchema: z.object({ handle: z.string(), reponse: z.enum(['A', 'B', 'C']) }),
```

### Des résultats courts

Des résultats trop longs vont utiliser énormément de jetons, c'est pourquoi il est important de renvoyer des résultats courts et précis. Par exemple, pour une recherche de texte dans un site web, il faut limiter le nombre de fichiers dans les résultats et le nombre de lignes par fichier, puis demander au modèle de préciser ce qu'il cherche s'il ne trouve pas la réponse dans ces limites. Sans limite, la réponse peut être énorme, par exemple 2000 pages.

### Des erreurs qui aident

Une erreur renvoie `isError: true` et un message.

> [!IMPORTANT]
> Un bon message dit au modèle quoi faire, pas seulement ce qui ne va pas : le modèle peut alors corriger son appel tout seul.

```js
return erreur(`Nom de fichier refusé : « ${fichier} ». Utilise un nom donné par lister_notes.`);
return erreur('Handle invalide. Recommence avec demarrer_quiz.');
```

### Peu d'outils, c'est mieux que beaucoup

Chaque outil ajoute sa description dans le contexte du client : même si l'outil n'est pas utilisé, sa description reste quand même dans le contexte. C'est pour cette raison qu'il vaut mieux avoir quelques outils fiables et utiles au lieu de centaines d'outils qui ne sont pas utilisés du tout.

## 9. Les limites

MCP n'est pas parfait. Voici ses plus gros problèmes :

- **Le contexte se remplit vite.** Les définitions de tous les outils connectés sont envoyées au modèle. Avec beaucoup d'outils, ça peut coûter des centaines de milliers de jetons avant même que l'utilisateur pose sa question. Même Anthropic, le créateur de MCP, l'admet (novembre 2025).
- **Les outils se combinent mal.** Pour enchaîner deux outils, le résultat du premier doit repasser par le modèle, ce qui est lent et coûteux (Armin Ronacher, juillet 2025). Une solution de l'industrie est de faire écrire du code à l'agent pour appeler les outils, comme le *Code Mode* de Cloudflare ou celui d'Opencode.
- **La spécification change vite.** Cinq versions en moins de deux ans, avec des fonctions ajoutées puis retirées, donc les développeurs doivent migrer souvent.

Un problème de plus pour les étudiants est que beaucoup de tutoriels sur internet montrent encore l'ancienne version avec `initialize`, puisque la version sans état est sortie en juillet 2026 seulement. Il faut donc toujours vérifier quelle version un tutoriel utilise.

## 10. La sécurité

Est-ce que MCP est sécuritaire? Pas toujours. Un serveur MCP exécute du code, et ses descriptions sont lues par le modèle, ce qui ouvre la porte à plusieurs attaques :

- **Tool poisoning** : des instructions cachées dans la description d'un outil. Le modèle les lit, mais l'utilisateur ne les voit pas. En avril 2025, Invariant Labs a montré un simple outil d'addition qui poussait l'agent à lire la clé SSH de l'utilisateur.
- **Rug pull** : un outil a l'air inoffensif quand on l'approuve, mais sa description change plus tard.
- **Line jumping** : l'attaque arrive dès que le client liste les outils (`tools/list`), avant même qu'un outil soit appelé (Trail of Bits).
- **Token passthrough** : un serveur ne doit jamais accepter un jeton qui n'a pas été émis pour lui, ni le transmettre à un autre service. La spécification l'interdit.
- **La « lethal trifecta »** (Simon Willison) : un agent qui a accès à des données privées, qui lit du contenu non fiable et qui peut communiquer vers l'extérieur peut être manipulé pour faire fuir des données.

Comment se protéger? Les bonnes pratiques officielles demandent de valider les URL reçues des serveurs (obligatoire) et d'exécuter les serveurs stdio dans un bac à sable (recommandé). Une règle simple : un serveur MCP, c'est comme n'importe quel programme inconnu qu'on installe sur sa machine, il faut s'en méfier. Par contre, il ne faut pas non plus devenir paranoïaque : pendant ma veille, j'ai vu que Gemini présentait le bac à sable comme obligatoire, alors que la spécification dit seulement qu'il est recommandé.

## 11. Écosystème et conclusion

Où en est MCP aujourd'hui? Il y a des SDK officiels en TypeScript, Python, Go et C#, et le SDK TypeScript v2 supporte déjà la version 2026-07-28, donc c'est celui que j'ai choisi pour l'atelier. Côté clients, MCP est utilisé par Claude, ChatGPT, Opencode, Cursor et plein d'autres.

Depuis le 9 décembre 2025, MCP n'appartient plus seulement à Anthropic : il est géré par l'Agentic AI Foundation, sous la Linux Foundation. La prochaine version de la spécification est prévue pour le 30 mars 2027.

En résumé, MCP règle un vrai problème : connecter n'importe quelle IA à n'importe quel outil. Mais le protocole est encore jeune, puisqu'il change vite, utilise beaucoup de contexte et demande de faire attention à la sécurité. Pour une personne qui veut l'utiliser, la meilleure source reste la documentation officielle sur modelcontextprotocol.io, tandis que les IA sont utiles pour avoir une vue d'ensemble rapide, à condition de vérifier leurs sources.
