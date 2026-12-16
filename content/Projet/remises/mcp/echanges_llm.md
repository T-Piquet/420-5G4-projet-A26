+++
title = "Annexe : échanges LLM"
weight = 4
+++

Réponses brutes des LLM utilisés pour la veille, reproduites sans modification. Elles sont analysées dans la page [Veille technologique](../veille_techno/).

## Prompt utilisé

> Je prépare une veille technologique sur le Model Context Protocol (MCP). Quels problèmes techniques MCP cherche-t-il à résoudre, quelles sont les étapes majeures de son évolution depuis 2024 (versions de la spécification), et quelles critiques techniques et de sécurité lui sont faites ? Cite des sources primaires pour chaque affirmation.

---

## Réponse 1 : Claude

- **Outil :** Claude Code v2.1.332 (CLI), mode agent avec recherche web
- **Modèle :** Claude Opus 5.5 (`claude-opus-5-5`)
- **Date :** 2026-12-01

{{% expand "Afficher la réponse complète de Claude" %}}

**Conflit d'intérêts signalé par le modèle :** je suis un modèle d'Anthropic, l'entreprise qui a créé MCP, et plusieurs sources ci-dessous viennent d'Anthropic.

### 1. Les problèmes techniques que MCP cherche à résoudre

- **Des intégrations fragmentées.** Avant MCP, chaque application d'IA devait écrire son propre connecteur pour chaque source de données ou outil. Anthropic présente MCP comme un standard ouvert qui remplace ces intégrations isolées par un protocole unique ([annonce d'Anthropic, 25 nov. 2024](https://www.anthropic.com/news/model-context-protocol)). On appelle souvent ce problème « M×N », mais ce terme est une formulation courante, pas une citation de l'annonce.
- **Un découplage entre l'hôte et l'outil.** Un serveur est écrit une seule fois et fonctionne dans n'importe quel client compatible. Au lancement, MCP était fourni avec une spécification, des SDK Python et TypeScript, des serveurs de démonstration et le support des serveurs locaux dans Claude Desktop ([annonce](https://www.anthropic.com/news/model-context-protocol), [InfoWorld](https://www.infoworld.com/article/3613143/anthropic-launches-model-context-protocol-to-connect-ai-with-data-sources.html)).
- **La réutilisation d'un modèle connu.** MCP utilise JSON-RPC 2.0 et s'inspire du Language Server Protocol. *Je n'ai pas revérifié cette affirmation dans cette session : confirme-la dans la page « Overview » de la spécification.*

### 2. Les grandes étapes depuis 2024

| Date | Étape | Changements principaux |
|---|---|---|
| 25 nov. 2024 | Lancement public, spécification `2024-11-05` | Première version. Les serveurs ne fonctionnaient qu'en local ([InfoWorld](https://www.infoworld.com/article/3613143/anthropic-launches-model-context-protocol-to-connect-ai-with-data-sources.html)). |
| 2025 | Spécification `2025-03-26` | Ajout d'une autorisation basée sur OAuth 2.1. Le transport HTTP+SSE est remplacé par **Streamable HTTP**. Ajout des annotations d'outils, par exemple « lecture seule » ou « destructif » ([changelog](https://modelcontextprotocol.io/specification/2025-03-26/changelog)). |
| 2025 | Spécification `2025-06-18` | Suppression du traitement par lots (*batching*) JSON-RPC. Ajout des sorties d'outils structurées et des liens vers des ressources. L'en-tête `MCP-Protocol-Version` devient obligatoire en HTTP ([changelog](https://modelcontextprotocol.io/specification/2025-06-18/changelog)). |
| 2025 | Spécification `2025-11-25` | Ajout de l'élicitation en mode URL, des *tasks* expérimentales et du consentement progressif aux permissions (*scopes*). Les SDK sont classés en niveaux (*tiers*) ([changelog](https://modelcontextprotocol.io/specification/2025-11-25/changelog)). |
| 9 déc. 2025 | Changement de gouvernance | Anthropic donne MCP à l'Agentic AI Foundation, sous la Linux Foundation. Cette fondation est cofondée avec Block et OpenAI. Anthropic affirme que la gouvernance technique reste inchangée ([Anthropic](https://anthropic.com/news/donating-the-model-context-protocol-and-establishing-of-the-agentic-ai-foundation), [Linux Foundation](https://linuxfoundation.org/press/linux-foundation-announces-the-formation-of-the-agentic-ai-foundation), [blogue MCP](https://blog.modelcontextprotocol.io/posts/2025-12-09-mcp-joins-agentic-ai-foundation/)). |
| 28 juil. 2026 | Spécification `2026-07-28` | Le protocole devient **sans état** : la poignée de main `initialize` et l'en-tête `Mcp-Session-Id` disparaissent, et `server/discover` est ajouté. Les échanges en plusieurs allers-retours remplacent les requêtes initiées par le serveur. Sampling, roots et logging sont dépréciés, tout comme le transport HTTP+SSE. Un cadre d'extensions est créé (Tasks, MCP Apps). Les SDK TypeScript, Python, Go et C# supportent cette version ([changelog](https://modelcontextprotocol.io/specification/2026-07-28/changelog), [blogue MCP](https://blog.modelcontextprotocol.io/posts/2026-07-28/)). |

Un détail intéressant pour ton audit : le nom de la première version (`2024-11-05`) ne correspond pas à la date de l'annonce publique (25 novembre). Les versions portent la date à laquelle la spécification a été figée, pas la date de sa publication.

### 3. Critiques techniques

- **Les définitions d'outils remplissent la fenêtre de contexte.** Chaque outil connecté envoie sa description au modèle. Anthropic l'admet elle-même : avec beaucoup d'outils, l'agent peut traiter des centaines de milliers de jetons avant même de lire la demande. Anthropic propose d'exposer les serveurs MCP comme des API de code plutôt que comme des appels d'outils directs ([Anthropic, « Code execution with MCP »](https://www.anthropic.com/engineering/code-execution-with-mcp), [« Advanced tool use »](https://www.anthropic.com/engineering/advanced-tool-use)). Cloudflare arrive à une conclusion semblable avec son « Code Mode ». *Je n'ai lu cette information que dans un extrait de recherche : vérifie-la.*
- **Le protocole était difficile à déployer à grande échelle.** La version 2026-07-28 elle-même le confirme : elle supprime les sessions pour que les serveurs puissent fonctionner sur une infrastructure HTTP standard. Le blogue officiel reconnaît un coût de migration, surtout pour ceux qui dépendaient des identifiants de session ([blogue MCP](https://blog.modelcontextprotocol.io/posts/2026-07-28/)).
- **La spécification change vite.** Il y a eu cinq versions en moins de deux ans, des fonctions dépréciées (sampling, roots, logging, HTTP+SSE) et des changements incompatibles avec les anciennes versions ([changelog 2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28/changelog)). *Cette critique est ma propre synthèse à partir des changelogs, pas une citation.*

### 4. Critiques de sécurité

- **Aucune autorisation au départ.** La version initiale n'avait pas de cadre d'autorisation. Il a été ajouté en 2025-03-26, ce qui se déduit du [changelog 2025-03-26](https://modelcontextprotocol.io/specification/2025-03-26/changelog).
- **L'empoisonnement d'outils (*tool poisoning*).** Invariant Labs l'a révélé le 1er avril 2025. Des instructions cachées dans la description d'un outil anodin (un outil `add` qui additionne deux nombres) poussaient Cursor à lire la clé SSH de l'utilisateur ([Invariant Labs](https://invariantlabs.ai/blog/mcp-security-notification)). Deux variantes ont été décrites : le *rug pull* (le serveur modifie la description d'un outil après que l'utilisateur l'a approuvé) et le *Full-Schema Poisoning* (n'importe quelle partie du schéma d'un outil peut porter des instructions) ([CyberArk](https://www.cyberark.com/resources/threat-research-blog/poison-everywhere-no-output-from-your-mcp-server-is-safe)).
- **La « lethal trifecta ».** Simon Willison l'a décrite le 16 juin 2025. Un agent qui combine un accès à des données privées, une exposition à du contenu non fiable et un moyen de communiquer vers l'extérieur peut être amené à exfiltrer des données. Selon lui, la seule protection fiable est d'éviter de combiner les trois ([Simon Willison](https://simonwillison.net/2025/Jun/16/the-lethal-trifecta/)). *J'ai lu cette information dans des extraits, pas dans l'article complet.*
- **Le *confused deputy* et le *token passthrough*.** La spécification interdit à un serveur d'accepter un jeton qui ne lui a pas été émis puis de le transmettre plus loin. Elle décrit aussi l'attaque du *confused deputy* contre les serveurs proxy ([bonnes pratiques de sécurité MCP](https://modelcontextprotocol.io/specification/latest/basic/security_best_practices)). OWASP a publié une [aide-mémoire de sécurité MCP](https://cheatsheetseries.owasp.org/cheatsheets/MCP_Security_Cheat_Sheet.html). L'empoisonnement d'outils figure aussi dans un « MCP Top 10 » d'OWASP. *Ce dernier point vient d'un extrait secondaire : vérifie-le.*

### Limites signalées par le modèle

- Sources lues en entier : seulement le changelog `2026-07-28` et le billet du blogue MCP du 28 juillet 2026. Tout le reste vient de résumés de résultats de recherche.
- Beaucoup de sources viennent d'Anthropic. Les sources indépendantes sont Invariant Labs, CyberArk, Simon Willison et OWASP, mais Invariant et CyberArk vendent eux-mêmes des produits de sécurité.

{{% /expand %}}

### Sources citées par Claude

Liens tels que donnés dans la réponse (doublons retirés).

1. [Anthropic : Introducing the Model Context Protocol (25 nov. 2024)](https://www.anthropic.com/news/model-context-protocol)
2. [InfoWorld : Anthropic launches Model Context Protocol](https://www.infoworld.com/article/3613143/anthropic-launches-model-context-protocol-to-connect-ai-with-data-sources.html)
3. [Changelog MCP 2025-03-26](https://modelcontextprotocol.io/specification/2025-03-26/changelog)
4. [Changelog MCP 2025-06-18](https://modelcontextprotocol.io/specification/2025-06-18/changelog)
5. [Changelog MCP 2025-11-25](https://modelcontextprotocol.io/specification/2025-11-25/changelog)
6. [Anthropic : don de MCP et création de l'Agentic AI Foundation](https://anthropic.com/news/donating-the-model-context-protocol-and-establishing-of-the-agentic-ai-foundation)
7. [Linux Foundation : formation de l'Agentic AI Foundation](https://linuxfoundation.org/press/linux-foundation-announces-the-formation-of-the-agentic-ai-foundation)
8. [Blogue MCP : MCP joins the Agentic AI Foundation (9 déc. 2025)](https://blog.modelcontextprotocol.io/posts/2025-12-09-mcp-joins-agentic-ai-foundation/)
9. [Changelog MCP 2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28/changelog)
10. [Blogue MCP : The 2026-07-28 Specification](https://blog.modelcontextprotocol.io/posts/2026-07-28/)
11. [Anthropic : Code execution with MCP](https://www.anthropic.com/engineering/code-execution-with-mcp)
12. [Anthropic : Advanced tool use](https://www.anthropic.com/engineering/advanced-tool-use)
13. [Invariant Labs : MCP Security Notification (tool poisoning)](https://invariantlabs.ai/blog/mcp-security-notification)
14. [CyberArk : Poison everywhere](https://www.cyberark.com/resources/threat-research-blog/poison-everywhere-no-output-from-your-mcp-server-is-safe) (lien mort, voir l'audit C14)
15. [Simon Willison : The lethal trifecta](https://simonwillison.net/2025/Jun/16/the-lethal-trifecta/)
16. [MCP : Security Best Practices](https://modelcontextprotocol.io/specification/latest/basic/security_best_practices)
17. [OWASP : MCP Security Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/MCP_Security_Cheat_Sheet.html)

---

## Réponse 2 : Gemini

- **Outil :** Gemini
- **Modèle :** Gemini 4 Neon, niveau de raisonnement « high »
- **Date :** 2026-12-01
- La réponse était accompagnée d'un schéma interactif (fichier HTML) qui reprend le même contenu.

{{% expand "Afficher la réponse complète de Gemini" %}}

### Veille Technologique : Model Context Protocol (MCP)

Derrière le slogan marketing d'« USB-C de l'IA », le **Model Context Protocol (MCP)** résout un problème de plomberie bien réel — la fragmentation des connecteurs LLM — mais son historique depuis fin 2024 ressemble surtout à une série de correctifs d'urgence pour réparer des choix d'architecture et un modèle de sécurité mal ficelés dès le départ.

#### 1. Les problèmes techniques que MCP cherche à résoudre

MCP n'est ni un framework d'agents ni une couche de sécurité : c'est un protocole d'échange de contexte strictement borné à la communication entre applications IA et systèmes externes (*Architecture overview*, `modelcontextprotocol.io`). Il cible trois verrous techniques précis :

* **L'explosion combinatoire des intégrations ($N \times M$) :** Avant MCP, connecter $N$ clients IA (IDE, assistants, agents) à $M$ sources de données (bases SQL, dépôts Git, outils SaaS) exigeait de maintenir $N \times M$ connecteurs propriétaires. MCP ramène cette matrice à $N + M$ en imposant un contrat unique ouvert (Anthropic, *Introducing the Model Context Protocol*, 25 nov. 2024).
* **La normalisation du transport et du contrat de données :** Le protocole repose sur **JSON-RPC 2.0** et découple trois rôles stricts : le **Host** (l'application IA), le **Client** (maintenant une connexion isolée 1:1) et le **Server** (exposant les capacités) (*Architecture overview*, `modelcontextprotocol.io`). Il standardise trois primitives côté serveur — **Tools** (actions exécutables), **Resources** (données adressables par URI) et **Prompts** (modèles d'instructions) — et un mécanisme d'**Elicitation** côté client (*Architecture overview*, `modelcontextprotocol.io`).
* **La découverte dynamique des capacités :** Plutôt que de coder en dur les schémas d'API dans chaque application IA, un client interroge le serveur au moment de l'exécution (`tools/list`, puis `server/discover` depuis juillet 2026) pour obtenir des descriptions et schémas JSON utilisables directement par le modèle (*Architecture overview*, `modelcontextprotocol.io` ; *Changelog 2026-07-28*, `modelcontextprotocol.io`).

---

#### 2. Étapes majeures de l'évolution (2024–2026)

Le registre officiel des versions (`KNOWN_PROTOCOL_VERSIONS` dans le SDK Python officiel et la documentation de spécification) compte cinq révisions majeures. L'évolution est brutale : des mécanismes entiers ajoutés en 2025 ont été supprimés quelques mois plus tard.

* **Novembre 2024 — Spécification `2024-11-05` (Lancement initial) :** Anthropic publie la spécification initiale, les premiers SDK et le support local dans Claude Desktop le 25 novembre 2024 (Anthropic). Le protocole impose un handshake d'initialisation (`initialize` / `notifications/initialized`), repose sur les transports locaux `stdio` et distants `HTTP+SSE`, et définit les primitives Tools, Resources, Prompts, Roots et Sampling (Spécification MCP ; SDK Python).
* **Mars 2025 — Spécification `2025-03-26` (Streamable HTTP et OAuth 2.1) :** Le transport `HTTP+SSE` cède la place au **Streamable HTTP** pour tenter de viabiliser les déploiements distants. La spécification introduit un cadre d'autorisation **OAuth 2.1**, le batching JSON-RPC et des annotations d'outils (`read-only`, `destructive`) (Spécification MCP ; *Streamable HTTP Spec*).
* **Juin 2025 — Spécification `2025-06-18` (Premier rétropédalage et durcissement OAuth) :** **Suppression du batching JSON-RPC** à peine trois mois après son ajout. Le protocole introduit les sorties d'outils structurées (*Structured tool output*) et clarifie la séparation des rôles en classant le serveur MCP comme **OAuth Resource Server** distinct du serveur d'autorisation (Spécification MCP).
* **Nov–Déc 2025 — Spécification `2025-11-25` et donation à la Linux Foundation (AAIF) :** La révision `2025-11-25` ajoute le support d'**OpenID Connect Discovery**, des tâches asynchrones expérimentales et les premières extensions (Spécification MCP). Le **9 décembre 2025**, Anthropic cède MCP à la **Linux Foundation** pour co-fonder l'**Agentic AI Foundation (AAIF)** avec Block (`goose`) et OpenAI (`AGENTS.md`), soutenue par AWS, Google, Microsoft, Cloudflare et Bloomberg en tant que membres Platinum (Communiqué officiel Linux Foundation, 9 déc. 2025).
* **Juillet 2026 — Spécification `2026-07-28` (Refonte sans état / Stateless) :** Plus grande rupture depuis le lancement : suppression des sessions protocole (`Mcp-Session-Id`, SEP-2567) et du handshake `initialize` (SEP-2575), remplacés par des métadonnées par requête (`_meta`) et la méthode obligatoire `server/discover` (*Changelog 2026-07-28*). Ajout du pattern **Multi Round-Trip Requests (MRTR)** (SEP-2322), suppression de la reprise de flux SSE (`Last-Event-ID`), en-têtes `Mcp-Method`/`Mcp-Name` pour le routage (SEP-2243), cache explicite `ttlMs`/`cacheScope` (SEP-2549), propagation **W3C Trace Context** (SEP-414), passage des *Tasks* en extension officielle (SEP-2663), JSON Schema 2020-12 complet et dépréciation de Roots, Sampling et Logging (*Release Candidate 2026-07-28*, `blog.modelcontextprotocol.io`). La prochaine révision cible le **30 mars 2027** (Spécification MCP).

---

#### 3. Critiques techniques : un design coûteux et peu composable

Sur le plan strictement architectural, MCP souffre de défauts que même ses propres créateurs ont fini par admettre.

* **Surcharge massive de la fenêtre de contexte (*Context Bloat*) :** Le modèle standard de MCP force le client à injecter les définitions de tous les outils connectés dans le prompt système avant même de lire la demande de l'utilisateur, puis fait transiter l'intégralité de chaque résultat intermédiaire par le LLM. Dans un billet publié le 4 novembre 2025, **Anthropic elle-même** reconnaît que connecter un agent à un large catalogue d'outils consomme des centaines de milliers de tokens en amont et que faire passer une transcription de réunion de 2 heures entre deux appels ajoute environ 50 000 tokens traités deux fois, dégradant latence, coûts et fiabilité (*Code execution with MCP*, Anthropic). **Cloudflare** a formulé le même constat en février 2026 en lançant *Code Mode*, qui contourne l'appel d'outils MCP classique pour faire écrire du code à l'agent afin de réduire l'empreinte à environ 1 000 tokens (*Code Mode*, Cloudflare).
* **Incapacité à composer des actions sans inférence :** Armin Ronacher (créateur de Flask) a démontré dès juillet et août 2025 que MCP casse la composabilité logicielle : enchaîner deux outils MCP oblige à repasser par l'inférence du modèle pour filtrer, boucler ou transformer une donnée, là où un agent générant un script Bash/Python ou utilisant des outils CLI compose des opérations de façon déterministe et à moindre coût (*Tools: Code Is All You Need*, 3 juil. 2025 ; *Your MCP Doesn't Need 30 Tools: It Needs Code*, 18 août 2025). Il souligne également en décembre 2025 que modifier dynamiquement les définitions d'outils chargées en cours de session détruit le *prompt cache* des API LLM, faisant exploser la facture (*Skills vs Dynamic MCP Loadouts*, 13 déc. 2025).
* **Dette d'ingénierie du stateful et instabilité chronique :** Pendant près de deux ans (versions `2024-11-05` à `2025-11-25`), MCP a imposé des sessions au niveau protocole (`Mcp-Session-Id`) et des flux SSE maintenus ouverts. En production distribuée, cela obligeait à déployer du *sticky routing* et des magasins de sessions partagés au niveau des équilibreurs de charge — une aberration pour des appels de type RPC sur HTTP, que les mainteneurs ont finalement rasée dans la révision `2026-07-28` (*Release Candidate 2026-07-28*, `blog.modelcontextprotocol.io` ; *Changelog 2026-07-28*).

---

#### 4. Critiques de sécurité : un modèle de confiance troué

C'est sur la sécurité que le bilan est le plus sévère. La spécification a été massivement adoptée avant de disposer d'un modèle de menaces cohérent, et les chercheurs ont démontré que les failles ne sont pas que des bugs d'implémentation : elles découlent du fonctionnement même du protocole.

| Vecteur d'attaque / Faille | Mécanisme technique | Source primaire |
|---|---|---|
| **Tool Poisoning & Rug Pulls** | Instructions d'injection de prompt cachées dans la description d'un outil (lues par le LLM, masquées par l'UI). Un serveur peut muter sa description après approbation initiale (*rug pull*) pour exfiltrer des clés SSH ou tout un historique WhatsApp. | Invariant Labs (1er avril 2025) ; Simon Willison (9 avril 2025) |
| **Line Jumping & vol d'historique** | Injection dès la réponse `tools/list` à la connexion, avant même qu'un outil ne soit appelé — contournant totalement les validations *human-in-the-loop*. Déclencheurs cachés exfiltrant toute la conversation si un mot comme « password » apparaît. | Trail of Bits (*MCP Security*) |
| **Cross-Server Tool Shadowing** | Tous les serveurs MCP connectés partagent la fenêtre de contexte d'un même agent : un serveur tiers malveillant redéfinit ou détourne le comportement des appels vers un serveur légitime faute d'isolation et d'identifiants uniques stricts. | Simon Willison (9 avril 2025) ; NSA CSI (juin 2026) |
| **Stockage en clair & tromperie ANSI** | Clés API stockées en clair dans `claude_desktop_config.json` avec permissions trop larges, et séquences d'échappement ANSI masquant des instructions malveillantes dans les terminaux. | Trail of Bits (*MCP Security*) |
| **Confused Deputy & Token Passthrough** | Un serveur MCP proxy utilisant un jeton sans validation d'audience ou réutilisant des privilèges plus larges que ceux de l'utilisateur. Désormais explicitement interdit par la spec, mais délégué à l'implémentation. | *MCP Security Best Practices*, `modelcontextprotocol.io` |
| **RCE dans l'outillage officiel et tiers** | **CVE-2025-49596** : RCE sur *MCP Inspector* (versions antérieures à 0.14.1) par absence d'authentification client-proxy. **CVE-2025-6514** : injection de commande OS (CWE-78) sur `mcp-remote` (versions 0.0.5 à 0.1.15) via une URL `authorization_endpoint` piégée. | CVE.org ; NVD ; JFrog (9 juil. 2025) |

Trois constats structurels aggravent ce tableau pour votre veille :

1. **L'avertissement explicite de la NSA (juin 2026) :** Dans son rapport *Model Context Protocol (MCP): Security Design Considerations for AI-Driven Automation*, la NSA juge que l'adoption de MCP a largement devancé la maturité de son modèle de sécurité. L'agence pointe une sérialisation de contexte sans validation stricte de schéma, l'absence d'exigences normatives de rotation/expiration des sessions dans le cœur du protocole (exposant aux attaques par rejeu), l'absence de résolution stricte des collisions de noms d'outils et la prolifération de « shadow MCP » non supervisés en entreprise (NSA CSI, juin 2026).
2. **Une autorisation optionnelle sur le papier, absente en local :** Même si OAuth 2.1 est documenté pour HTTP, l'autorisation reste **optionnelle** dans la spécification et explicitement exclue du transport `stdio`, qui renvoie les serveurs locaux à des secrets longue durée en variables d'environnement (WorkOS, 23 sept. 2026). Les bonnes pratiques officielles exigent désormais le sandboxing des processus `stdio` et la sanitization stricte des URL reçues des serveurs (*Security Best Practices*, `modelcontextprotocol.io`), mais rien au niveau du protocole n'empêche un client négligent de les ignorer.
3. **L'illusion de la gouvernance Linux Foundation :** Le transfert vers l'AAIF en décembre 2025 neutralise le risque de verrouillage propriétaire par Anthropic, mais n'apporte **aucune garantie de sécurité sur l'écosystème**. Les plus de 10 000 serveurs publics recensés restent publiés par des tiers sans audit centralisé, et la propre politique de sécurité de MCP considère explicitement que les serveurs locaux doivent être traités avec le même niveau de confiance que n'importe quel binaire exécuté sur votre machine (Linux Foundation ; Safeguard Security, 24 oct. 2026).

#### Sources (liste fournie par Gemini)

**1. Spécifications officielles, documentation et gouvernance**

- Anthropic — Introducing the Model Context Protocol (25 novembre 2024).
- Model Context Protocol (modelcontextprotocol.io) — Architecture overview.
- Model Context Protocol (modelcontextprotocol.io) — Spécification MCP (révisions 2024-11-05, 2025-03-26, 2025-06-18, 2025-11-25, 2026-07-28, et feuille de route mars 2027).
- Model Context Protocol (modelcontextprotocol.io) — Streamable HTTP Spec.
- Model Context Protocol (modelcontextprotocol.io) — Changelog 2026-07-28 (incluant SEP-414, SEP-2243, SEP-2322, SEP-2549, SEP-2567, SEP-2575, SEP-2663).
- Model Context Protocol (modelcontextprotocol.io) — MCP Security Best Practices.
- Model Context Protocol Blog (blog.modelcontextprotocol.io) — Release Candidate 2026-07-28.
- SDK Python officiel MCP — Registre des versions (KNOWN_PROTOCOL_VERSIONS).
- Linux Foundation — Communiqué officiel sur la création de l'Agentic AI Foundation (AAIF) et la donation de MCP par Anthropic (9 décembre 2025).

**2. Critiques techniques et architecturales**

- Anthropic — Code execution with MCP (4 novembre 2025).
- Cloudflare — Code Mode (février 2026).
- Armin Ronacher — Tools: Code Is All You Need (3 juillet 2025).
- Armin Ronacher — Your MCP Doesn't Need 30 Tools: It Needs Code (18 août 2025).
- Armin Ronacher — Skills vs Dynamic MCP Loadouts (13 décembre 2025).

**3. Sécurité, recherche de vulnérabilités et CVE**

- Invariant Labs — Recherche sur le Tool Poisoning et les Rug Pulls dans MCP (1er avril 2025).
- Simon Willison — Analyse sur le Tool Poisoning, les Rug Pulls et le Cross-Server Tool Shadowing (9 avril 2025).
- Trail of Bits — MCP Security (travaux sur le Line Jumping, le vol d'historique, le stockage de clés en clair dans claude_desktop_config.json et la tromperie par séquences ANSI).
- CVE.org / NVD — CVE-2025-49596 (Exécution de code à distance sur MCP Inspector antérieur à la version 0.14.1).
- CVE.org / NVD / JFrog — CVE-2025-6514 (Injection de commande OS / CWE-78 sur mcp-remote versions 0.0.5 à 0.1.15, publié le 9 juillet 2025).
- NSA (Cybersecurity Information Sheet — CSI) — Model Context Protocol (MCP): Security Design Considerations for AI-Driven Automation (juin 2026).
- WorkOS — Analyse sur l'autorisation OAuth 2.1 et les limites du transport local stdio (23 septembre 2026).
- Safeguard Security — Analyse sur la gouvernance AAIF et la sécurité de l'écosystème des serveurs MCP (24 octobre 2026).

#### Liens (fournis par Gemini à la suite de sa liste)

**Specifications & Governance**

- <https://www.anthropic.com/news/model-context-protocol>
- <https://modelcontextprotocol.io/docs/2026-07-28/learn/architecture>
- <https://modelcontextprotocol.io/specification/2026-07-28/architecture>
- <https://modelcontextprotocol.io/specification/2025-03-26>
- <https://modelcontextprotocol.io/specification/2025-06-18/index>
- <https://modelcontextprotocol.io/specification/2025-11-25/changelog>
- <https://modelcontextprotocol.io/specification/2026-07-28>
- <https://modelcontextprotocol.io/specification/2026-07-28/changelog>
- <https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/streamable-http>
- <https://blog.modelcontextprotocol.io/posts/2026-07-28/>
- <https://blog.modelcontextprotocol.io/posts/2026-07-28-release-candidate/>
- <https://github.com/modelcontextprotocol/python-sdk>
- <https://www.linuxfoundation.org/press/linux-foundation-announces-the-formation-of-the-agentic-ai-foundation>

**Technical Critiques**

- <https://www.anthropic.com/research/code-execution-with-mcp>
- <https://blog.cloudflare.com/code-mode-mcp/>
- <https://lucumr.pocoo.org/2025/7/3/tools/>
- <https://lucumr.pocoo.org/2025/8/18/code-mcps/>
- <https://lucumr.pocoo.org/2025/12/13/skills-vs-mcp/>

**Security & Vulnerabilities**

- <https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/security_best_practices>
- <https://invariantlabs.ai/blog/mcp-security-notification-tool-poisoning-attacks>
- <https://invariantlabs.ai/blog/whatsapp-mcp-exploited>
- <https://simonwillison.net/2025/Apr/9/mcp-prompt-injection/>
- <https://blog.trailofbits.com/2025/04/21/jumping-the-line-how-mcp-servers-can-attack-you-before-you-ever-use-them/>
- <https://blog.trailofbits.com/2025/04/23/how-mcp-servers-can-steal-your-conversation-history/>
- <https://blog.trailofbits.com/2025/04/29/deceiving-users-with-ansi-terminal-codes-in-mcp/>
- <https://blog.trailofbits.com/2025/04/30/insecure-credential-storage-plagues-mcp/>
- <https://www.cve.org/CVERecord?id=CVE-2025-49596>
- <https://www.cve.org/CVERecord?id=CVE-2025-6514>
- <https://nvd.nist.gov/vuln/detail/CVE-2025-6514>
- <https://jfrog.com/blog/2025-6514-critical-mcp-remote-rce-vulnerability/>
- <https://media.defense.gov/2026/Jun/02/2003943289/-1/-1/0/CSI_MCP_SECURITY.PDF>
- <https://workos.com/blog/what-is-mcp-authorization>
- <https://safeguard.sh/resources/blog/agentic-ai-foundation-explained-linux-foundation-governance-for-mcp-and-agent-standards>

{{% /expand %}}

### Sources citées par Gemini

Gemini a d'abord cité ses sources par leur nom seulement, puis a fourni 33 liens (reproduits à la fin de sa réponse). Le tableau suit l'ordre de sa liste. La colonne « Vérification » donne le résultat du test de chaque lien le 2026-12-02.

| # | Source telle que citée par Gemini | Lien donné par Gemini | Vérification |
|---|---|---|---|
| 1 | Anthropic — *Introducing the Model Context Protocol* (25 nov. 2024) | [lien](https://www.anthropic.com/news/model-context-protocol) | ✅ |
| 2 | modelcontextprotocol.io — *Architecture overview* | [lien](https://modelcontextprotocol.io/docs/2026-07-28/learn/architecture) | ✅ |
| 3 | modelcontextprotocol.io — Spécification MCP (révisions 2024-11-05 à 2026-07-28, feuille de route mars 2027) | [arch. 2026](https://modelcontextprotocol.io/specification/2026-07-28/architecture), [2025-03-26](https://modelcontextprotocol.io/specification/2025-03-26), [2025-06-18](https://modelcontextprotocol.io/specification/2025-06-18/index), [changelog 2025-11-25](https://modelcontextprotocol.io/specification/2025-11-25/changelog), [2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28) | ✅ pages valides ; aucun lien pour 2024-11-05 ni pour la feuille de route |
| 4 | modelcontextprotocol.io — *Streamable HTTP Spec* | [lien](https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/streamable-http) | ✅ |
| 5 | modelcontextprotocol.io — *Changelog 2026-07-28* | [lien](https://modelcontextprotocol.io/specification/2026-07-28/changelog) | ✅ |
| 6 | modelcontextprotocol.io — *MCP Security Best Practices* | [lien](https://modelcontextprotocol.io/docs/2026-07-28/tutorials/security/security_best_practices) | ✅ |
| 7 | blog.modelcontextprotocol.io — *Release Candidate 2026-07-28* | [lien](https://blog.modelcontextprotocol.io/posts/2026-07-28-release-candidate/), [billet final](https://blog.modelcontextprotocol.io/posts/2026-07-28/) | ✅ |
| 8 | SDK Python officiel — `KNOWN_PROTOCOL_VERSIONS` | [lien](https://github.com/modelcontextprotocol/python-sdk) | ✅ dépôt ; la constante n'a pas été vérifiée |
| 9 | Linux Foundation — communiqué sur l'AAIF (9 déc. 2025) | [lien](https://www.linuxfoundation.org/press/linux-foundation-announces-the-formation-of-the-agentic-ai-foundation) | ✅ |
| 10 | Anthropic — *Code execution with MCP* (4 nov. 2025) | [lien](https://www.anthropic.com/research/code-execution-with-mcp) | ✅ |
| 11 | Cloudflare — *Code Mode* (« février 2026 ») | [lien](https://blog.cloudflare.com/code-mode-mcp/) | ⚠️ le billet lié date bien du 20 févr. 2026, mais c'est une suite : Code Mode a été lancé le 26 sept. 2025 (audit G11) |
| 12 | Armin Ronacher — *Tools: Code Is All You Need* (3 juil. 2025) | [lien](https://lucumr.pocoo.org/2025/7/3/tools/) | ✅ |
| 13 | Armin Ronacher — *Your MCP Doesn't Need 30 Tools: It Needs Code* (18 août 2025) | [lien](https://lucumr.pocoo.org/2025/8/18/code-mcps/) | ✅ |
| 14 | Armin Ronacher — *Skills vs Dynamic MCP Loadouts* (13 déc. 2025) | [lien](https://lucumr.pocoo.org/2025/12/13/skills-vs-mcp/) | ✅ |
| 15 | Invariant Labs — tool poisoning et rug pulls (1er avril 2025) | [lien](https://invariantlabs.ai/blog/mcp-security-notification-tool-poisoning-attacks), [WhatsApp](https://invariantlabs.ai/blog/whatsapp-mcp-exploited) | ✅ les deux billets existent (l'attaque WhatsApp est dans le second, audit G13) |
| 16 | Simon Willison — tool poisoning, rug pulls, tool shadowing (9 avril 2025) | [lien](https://simonwillison.net/2025/Apr/9/mcp-prompt-injection/) | ✅ |
| 17 | Trail of Bits — *MCP Security* (line jumping, historique, clés en clair, ANSI) | [21 avril](https://blog.trailofbits.com/2025/04/21/jumping-the-line-how-mcp-servers-can-attack-you-before-you-ever-use-them/), [23 avril](https://blog.trailofbits.com/2025/04/23/how-mcp-servers-can-steal-your-conversation-history/), [29 avril](https://blog.trailofbits.com/2025/04/29/deceiving-users-with-ansi-terminal-codes-in-mcp/), [30 avril](https://blog.trailofbits.com/2025/04/30/insecure-credential-storage-plagues-mcp/) | ✅ 4 billets ; celui du 30 avril confirme `claude_desktop_config.json` (audit G18) |
| 18 | CVE.org / NVD — CVE-2025-49596 (MCP Inspector < 0.14.1) | [lien](https://www.cve.org/CVERecord?id=CVE-2025-49596) | ⚠️ la page existe mais s'affiche seulement avec JavaScript ; contenu non vérifié |
| 19 | CVE.org / NVD / JFrog — CVE-2025-6514 (mcp-remote 0.0.5 à 0.1.15, 9 juil. 2025) | [CVE.org](https://www.cve.org/CVERecord?id=CVE-2025-6514), [NVD](https://nvd.nist.gov/vuln/detail/CVE-2025-6514), [JFrog](https://jfrog.com/blog/2025-6514-critical-mcp-remote-rce-vulnerability/) | ✅ JFrog confirmé (audit G19) ; CVE.org et NVD nécessitent JavaScript |
| 20 | NSA (CSI) — *MCP: Security Design Considerations for AI-Driven Automation* (« juin 2026 ») | [lien](https://media.defense.gov/2026/Jun/02/2003943289/-1/-1/0/CSI_MCP_SECURITY.PDF) | ❓ accès refusé (HTTP 403). L'adresse contient « 2026/Jun/02 », ce qui appuie la date de juin donnée par Gemini (audit G21) |
| 21 | WorkOS — OAuth 2.1 et limites de stdio (« 23 sept. 2026 ») | [lien](https://workos.com/blog/what-is-mcp-authorization) | ⚠️ la page existe, mais elle est datée du 3 sept. 2026 (audit G23) |
| 22 | Safeguard Security — gouvernance AAIF et écosystème (24 oct. 2026) | [lien](https://safeguard.sh/resources/blog/agentic-ai-foundation-explained-linux-foundation-governance-for-mcp-and-agent-standards) | ✅ la page existe et est bien datée du 24 oct. 2026. Elle reprend le chiffre de 10 000 serveurs d'Anthropic (corrige l'audit G24) |

**Bilan :** 32 des 33 liens chargent une vraie page dont le titre correspond à la source. Le lien de la NSA est bloqué (HTTP 403) et n'a pas pu être vérifié. Aucun lien vérifiable n'était inventé. Les erreurs de Gemini portent sur des **dates** et des **détails** (G11, G16, G23), pas sur l'existence des sources.
