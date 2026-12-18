+++
title = "Veille technologique"
weight = 1
+++

## 1. Premiers prompts avec un LLM

**Prompt utilisé (identique pour les deux LLM) :**

> Je prépare une veille technologique sur Strands Agents, le SDK open source d'AWS pour créer des agents IA, pour des étudiants en informatique qui connaissent Python et ont déjà utilisé un chatbot, mais n'ont jamais programmé d'agent. Dresse une cartographie du sujet : (1) ce qu'est un agent IA et ce qui le distingue d'un simple appel à un LLM ; (2) l'historique et l'état actuel de Strands (versions, licence, Strands Harness) ; (3) les concepts techniques : boucle de l'agent, approche « model-driven », outils, fournisseurs de modèles, MCP, systèmes multi-agents ; (4) comment l'utiliser gratuitement avec un LLM local ; (5) les alternatives (LangGraph, CrewAI, OpenAI Agents SDK) ; (6) les sources primaires de référence. Cite une source vérifiable pour chaque affirmation.

### 1.1 Premier LLM : Claude

| | |
|---|---|
| **Outil** | Claude Code (application de bureau Claude) |
| **Modèle et version** | Claude Opus 5.5 (`claude-opus-5-5`) |
| **Mode actif** | Recherche web et lecture de pages activées |
| **Date** | 14 décembre 2026 |

**Réponse obtenue :**

{{% expand "Afficher la réponse complète de Claude" %}}

**1. Agent IA et appel à un LLM**

Un appel simple à un LLM produit une réponse en une étape. Un agent, lui, fonctionne en boucle : le modèle raisonne, demande un outil si nécessaire, le SDK exécute l'outil et renvoie le résultat, qui est ajouté à l'historique. La boucle se répète jusqu'à ce que le modèle produise une réponse finale. [Strands : boucle de l'agent](https://strandsagents.com/docs/user-guide/sdk/agents/agent-loop/)

**2. Historique et état actuel**

- **Mai 2025 :** AWS publie Strands Agents, un SDK Python *open source* pour créer des agents. [AWS Open Source Blog](https://aws.amazon.com/blogs/opensource/introducing-strands-agents-an-open-source-ai-agents-sdk/)
- **15 juillet 2025 :** version 1.0, avec quatre primitives multi-agents (*Agents as Tools*, *Handoffs*, *Swarms*, *Graphs*) et le protocole A2A. [AWS : Strands Agents 1.0](https://aws.amazon.com/blogs/opensource/introducing-strands-agents-1-0-production-ready-multi-agent-orchestration-made-simple)
- **21 septembre 2026 :** AWS publie Strands Harness, un agent complet et préconfiguré construit sur le SDK, sous licence Apache 2.0. AWS affirme qu'il réduit les coûts de 28 % à 45 % par rapport à d'autres agents, selon ses propres tests. [SiliconANGLE](https://siliconangle.com/2026/09/21/aws-debuts-strands-harness-an-open-source-ai-agent-that-can-be-deployed-in-any-environment/), [The New Stack](https://thenewstack.io/aws-strands-harness-agent/)
- **Version actuelle :** `strands-agents` 1.69.0 (3 décembre 2026), Python 3.10 ou plus, licence Apache 2.0. [PyPI](https://pypi.org/project/strands-agents/)

**3. Concepts techniques**

- **Approche « model-driven » :** le dépôt présente Strands comme une approche pilotée par le modèle pour créer des agents en quelques lignes de code. Le développeur fournit un modèle, des outils et un prompt ; le modèle décide des étapes. [GitHub](https://github.com/strands-agents/sdk-python)
- **Outils :** une fonction Python décorée avec `@tool` devient un outil. Sa docstring et ses annotations de type servent à décrire l'outil au modèle. [Strands : outils personnalisés](https://strandsagents.com/docs/user-guide/sdk/tools/custom-tools/)
- **Fournisseurs de modèles :** Amazon Bedrock est le fournisseur par défaut, ce qui exige un compte AWS. D'autres fournisseurs sont pris en charge, dont Ollama pour les modèles locaux. [Strands : démarrage rapide](https://strandsagents.com/docs/user-guide/sdk/quickstart/python/)
- **MCP :** la classe `MCPClient` permet de brancher les outils d'un serveur MCP à un agent, en local (stdio) ou à distance (HTTP). [Strands : outils MCP](https://strandsagents.com/docs/user-guide/sdk/tools/mcp-tools/)
- **Multi-agents :** la documentation présente cinq patrons : *Agents as Tools*, *Workflow*, *Graph*, *Swarm* et *Agent2Agent (A2A)*. [Strands : patrons multi-agents](https://strandsagents.com/docs/user-guide/sdk/multi-agent/multi-agent-patterns/)

**4. Utilisation gratuite avec un LLM local**

On installe `strands-agents[ollama]`, puis on crée un `OllamaModel` avec l'adresse du serveur Ollama et le nom du modèle (par exemple `llama3.1`). Aucun compte AWS n'est alors nécessaire. [Strands : Ollama](https://strandsagents.com/docs/user-guide/sdk/model-providers/ollama/)

**5. Alternatives**

LangGraph (LangChain), CrewAI et OpenAI Agents SDK sont les principales alternatives. LangGraph met davantage l'accent sur des graphes d'états définis par le programmeur, alors que Strands laisse plus de décisions au modèle.

**6. Sources primaires**

La documentation officielle (strandsagents.com), le dépôt GitHub, la page PyPI, les billets du blogue *open source* d'AWS et la spécification MCP.

{{% /expand %}}

**Discussion :**

La réponse couvre les six points demandés, et presque chaque affirmation renvoie à une page précise de la documentation officielle. Elle est à jour : elle connaît Strands Harness (septembre 2026) et la version 1.69.0 publiée ce mois-ci. Le résumé de la boucle de l'agent et des patrons multi-agents est clair et directement utilisable pour les notes de cours.

Elle a toutefois des faiblesses :

- **Le point 5 (alternatives) n'a aucune source.** La comparaison avec LangGraph vient des connaissances du modèle, pas d'une page consultée.
- **Les chiffres de Strands Harness (28 % à 45 % moins cher) proviennent des tests d'AWS lui-même.** La réponse le précise, mais ne dit pas qu'aucune vérification indépendante n'existe.
- **Elle ne mentionne pas que le dépôt GitHub a changé de structure** : le lien `sdk-python` affiche maintenant un dépôt regroupé (`harness-sdk`), ce qui peut dérouter un débutant.

Avant cette recherche, je connaissais les chatbots, mais pas le fonctionnement interne d'un agent. La réponse m'a surtout appris que la « magie » d'un agent est une simple boucle, et que les outils sont décrits au modèle par leur docstring. C'est un bon point de départ, mais la documentation officielle reste nécessaire pour les détails du code.

### 1.2 Second LLM : ChatGPT

| | |
|---|---|
| **Outil** | ChatGPT (chatgpt.com) |
| **Modèle et version** | GPT-6 |
| **Mode actif** | Recherche web avec réflexion (« Worked for 1m 35s ») |
| **Date** | 14 décembre 2026 |
| **Conversation complète** | [Lien de partage ChatGPT](https://chatgpt.com/share/6b203d69-cda8-83ea-961b-4e4a677bf193) |

**Réponse obtenue :** la réponse est très longue (environ 3 500 mots). Voici sa structure et ses principaux contenus ; le texte intégral est accessible par le lien de partage.

{{% expand "Afficher le résumé de la réponse de ChatGPT" %}}

**Introduction.** La réponse distingue trois notions : le LLM (génère du texte), le chatbot (application qui utilise un LLM) et l'agent IA (application qui utilise un LLM pour raisonner, choisir des outils et agir). Elle insiste : un agent n'est pas un nouveau modèle, mais une architecture logicielle autour d'un modèle existant.

**1. Appel à un LLM et agent.** Deux exemples comparés : « Combien font 25 × 4 ? » (un seul appel) et « Analyse les dépenses de mon projet » (plusieurs étapes avec un outil). Un tableau résume les différences.

**2. Historique et état actuel.**

- Lancement le 16 mai 2025, dans un billet de Clare Liguori sur le blogue *open source* d'AWS. Des équipes internes l'utilisaient déjà (Amazon Q Developer, AWS Glue, VPC Reachability Analyzer).
- Le 1er décembre 2026, publication du SDK Rust et du Harness Rust en version 0.1.0, présentés comme un « aperçu développeur ».
- Un tableau des versions au 14 décembre 2026 : SDK Python 1.69.0, SDK TypeScript 1.28.0, SDK Rust 0.1.0, Harness Python et TypeScript 0.7.0, CLI 0.7.0. La réponse précise que ce sont des composants distincts, avec des versions indépendantes.
- Licence Apache 2.0, avec une mise en garde : le SDK est gratuit, mais le modèle a sa propre licence et un service cloud comme Bedrock peut coûter de l'argent.
- Strands Harness (agent préassemblé) et Strands Harness SDK (boîte à outils pour construire son propre harness). Le Harness est en version 0.x : ses versions mineures peuvent introduire des changements incompatibles.

**3. Concepts techniques.**

- La boucle de l'agent, avec un schéma en cinq étapes et les mécanismes de limitation (nombre de tours, budget de jetons, annulation).
- L'approche *model-driven*, comparée à une logique programmée avec des `if/elif`. Mise en garde : le modèle décide, mais le développeur fixe les outils, les permissions et les limites.
- Les outils avec `@tool`, un exemple de code, et un avertissement de sécurité : un outil s'exécute avec les permissions du processus.
- Les fournisseurs de modèles : Bedrock, Anthropic, OpenAI, Google, Ollama, LiteLLM, Mistral, llama.cpp, etc. Ollama n'est pris en charge qu'en Python.
- MCP, avec un schéma client / serveurs et l'exemple du serveur MCP de documentation d'AWS.
- Les systèmes multi-agents : *Agents as Tools*, *Graph*, *Swarm* et *Workflow*, avec un tableau « qui contrôle l'organisation ? ». Mise en garde : plusieurs agents ajoutent de la complexité et des coûts.

**4. Utilisation gratuite.** Un guide pas à pas : installer Ollama, `ollama pull llama3.1`, créer un environnement virtuel, `pip install "strands-agents[ollama]"`, un premier agent, puis un agent avec un outil `addition`. Limite signalée : tous les modèles locaux ne savent pas appeler des outils.

**5. Alternatives.** LangGraph (graphes et état partagé, licence MIT), CrewAI (équipes d'agents et *Flows*, MIT) et OpenAI Agents SDK (*handoffs*, *guardrails*, *tracing*, MIT), avec un tableau comparatif à neuf critères.

**6. Sources primaires.** La documentation Strands, le dépôt `strands-agents/harness-sdk`, les versions GitHub, le billet de lancement, ainsi que les documentations de MCP, LangGraph, CrewAI, OpenAI Agents SDK et Ollama.

**7-8. Synthèse et conclusion.** Un schéma de l'écosystème, un tableau des « 10 notions à connaître » et un parcours d'apprentissage en cinq étapes.

{{% /expand %}}

**Vérification des affirmations précises de ChatGPT :**

| Affirmation | Vérification | Résultat |
|---|---|---|
| Lancement le 16 mai 2025 par Clare Liguori ; utilisé par Amazon Q Developer, AWS Glue et VPC Reachability Analyzer | Billet de lancement sur le blogue d'AWS | Exact |
| Versions du 3 décembre 2026 (Python 1.69.0, TypeScript 1.28.0, Harness 0.7.0) et CLI 0.7.0 le 4 décembre | [Page des versions GitHub](https://github.com/strands-agents/harness-sdk/releases) | Exact |
| SDK Rust et Harness Rust 0.1.0 le 1er décembre 2026, en « aperçu développeur » | Page des versions GitHub | Partiel : la date et la version sont exactes, mais les notes de version disent seulement « first release ». L'expression « aperçu développeur » n'apparaît nulle part. |
| Harness en version 0.x, versions mineures avec changements incompatibles | [Strands : versions du Harness](https://strandsagents.com/docs/user-guide/harness/versioning/) | Exact |
| Ollama pris en charge en Python, mais pas en TypeScript ni en Rust, « selon la matrice de fonctionnalités » | Strands : page Ollama | Partiel : l'information est exacte, mais elle vient d'un bandeau sur la page Ollama. Il n'y a pas de matrice. |
| LangGraph, CrewAI et OpenAI Agents SDK sous licence MIT | Dépôts GitHub des trois projets | Exact |

## 2. Audit des citations

Chaque source citée dans la réponse de Claude a été ouverte le 14 décembre 2026 et comparée à l'affirmation qu'elle devait appuyer.

| Affirmation du LLM | Source citée | Fidèle ? | Commentaire |
|---|---|---|---|
| La boucle se répète jusqu'à ce que le modèle produise une réponse finale | Strands : boucle de l'agent | Oui | La page décrit les mêmes étapes et précise aussi que l'annulation ou une limite de budget peut arrêter la boucle. |
| Publication en mai 2025 | AWS Open Source Blog | Oui | Le billet de lancement le confirme. |
| Version 1.0 le 15 juillet 2025, avec quatre primitives et A2A | AWS : Strands Agents 1.0 | Oui | Les quatre primitives et le protocole A2A sont décrits dans le billet. |
| Strands Harness publié le 21 septembre 2026, sous Apache 2.0 ; 28 % à 45 % moins cher | SiliconANGLE, The New Stack | Partiel | La date et la licence sont exactes. Les chiffres varient selon le média : 45 % dans un titre, 28 % une fois tous les concurrents inclus. Ils viennent des propres tests d'AWS ; The Register souligne qu'ils ne sont pas vérifiés de façon indépendante. |
| Version 1.69.0 du 3 décembre 2026, Python 3.10+, Apache 2.0 | PyPI | Oui | Confirmé sur la page. Le résumé automatique de l'outil de lecture indiquait 1.52.0 : il a fallu lire la page elle-même pour avoir le bon chiffre. |
| « Model-driven approach » | GitHub | Partiel | La formule est bien le slogan du dépôt. Par contre, le lien `sdk-python` affiche maintenant le dépôt regroupé `harness-sdk`, où le SDK Python se trouve dans un sous-dossier. La page sur la boucle de l'agent n'emploie jamais l'expression. |
| `@tool` : la docstring et les types décrivent l'outil | Strands : outils personnalisés | Oui | La page explique que le premier paragraphe de la docstring devient la description de l'outil, et la section « Args » celle des paramètres. |
| Bedrock par défaut, compte AWS requis | Strands : démarrage rapide | Oui | Le démarrage rapide exige des identifiants AWS et l'accès aux modèles Bedrock. |
| `MCPClient`, stdio et HTTP | Strands : outils MCP | Oui | Les transports stdio, Streamable HTTP et SSE sont présentés. |
| Cinq patrons multi-agents | Strands : patrons multi-agents | Oui | Les cinq noms figurent dans le menu de la documentation. |
| Ollama avec `OllamaModel`, `host` et `model_id` | Strands : Ollama | Oui | Le code de la documentation correspond. |
| LangGraph met l'accent sur les graphes définis par le programmeur | Aucune | Non vérifiable | Aucune source n'est citée pour ce point. |

**Bilan de l'audit :** sur 12 affirmations, 9 sont fidèles, 2 sont partiellement fidèles et 1 n'a pas de source. Aucune n'est fausse. Les sources citées sont presque toutes officielles, ce qui rend la réponse fiable. Trois leçons ressortent pourtant :

- **les chiffres promotionnels** (les économies de Strands Harness) sont repris sans esprit critique, même quand le LLM nomme sa source ;
- **les outils de lecture automatique peuvent se tromper** : le résumé de la page PyPI donnait une mauvaise version ;
- **les liens vieillissent vite** : le dépôt GitHub a déjà été réorganisé depuis le lancement.

## 3. Comparaison méthodologique

### 3.1 Claude et ChatGPT

| Critère | Claude (Opus 5.5) | ChatGPT |
|---|---|---|
| **Longueur** | Environ 700 mots : une cartographie concise | Environ 3 500 mots : presque un cours complet, avec schémas, tableaux et code |
| **Sources** | Un lien précis vers une page pour presque chaque affirmation | Des liens vers les pages officielles, souvent groupés (« Strands Agents +1 ») : on sait moins quelle page appuie quelle phrase |
| **Exactitude** | Aucune erreur trouvée lors de l'audit ; une affirmation sans source (les alternatives) | Aucune erreur, mais deux formulations ajoutées : « aperçu développeur » et « matrice de fonctionnalités » n'apparaissent pas dans les sources |
| **Versions** | La version du SDK Python seulement | Toutes les versions (Python, TypeScript, Rust, Harness, CLI), en précisant que ce sont des composants distincts |
| **Strands Harness** | La date, la licence et les chiffres d'économies (venant des tests d'AWS) | La différence entre le Harness et le Harness SDK, et le fait que le Harness est encore en 0.x. Ne mentionne pas les chiffres d'économies. |
| **Pédagogie** | Peu d'exemples | Beaucoup d'exemples : comparaison avec des `if/elif`, guide d'installation pas à pas, premier agent avec un outil |
| **Sécurité et limites** | Absentes | Présentes : permissions des outils, limites de la boucle, coût des systèmes multi-agents, modèles locaux qui gèrent mal les outils |
| **Alternatives** | Une phrase, sans source | Une section complète avec licences vérifiées et un tableau comparatif |

**Constat principal :** les deux réponses se complètent. Claude est plus **concis et plus facile à vérifier** : chaque phrase renvoie à sa page. ChatGPT est beaucoup plus **complet et pédagogique** : il pourrait presque servir de plan de cours, et il couvre la sécurité, le Harness SDK et les alternatives, des sujets que Claude a négligés. Par contre, sa longueur et ses citations groupées rendent l'audit plus long, et il **ajoute de petites précisions absentes des sources** (« aperçu développeur »), le même type d'extrapolation que celui relevé chez Claude.

**Ce que les deux LLM partagent :** la même description de la boucle de l'agent, de l'approche *model-driven*, des outils `@tool` et de l'utilisation d'Ollama. Les deux citent surtout la documentation officielle de Strands, ce qui confirme qu'elle est la source pivot.

**Ce que la comparaison apporte au projet :** la section sur la sécurité et les limites (section 10 des notes de cours) et la distinction entre Harness et Harness SDK seront reprises de la réponse de ChatGPT, après vérification dans la documentation officielle.

### 3.2 Recherche manuelle

Une recherche manuelle dans la documentation officielle et sur GitHub reste indispensable pour trois raisons :

- **le code change vite** : avec plus de 60 versions publiées en 18 mois, un exemple de code donné par un LLM peut être périmé (par exemple, la documentation contient maintenant une page de migration du paquet `strands-agents-tools` vers les outils intégrés `strands.vended_tools`) ;
- **la documentation contient le code exact** à utiliser, ce qu'un résumé de LLM ne garantit pas ;
- **une recherche Google classique** fait surtout remonter des articles de presse et des tutoriels de blogues, souvent basés sur la version de 2025, avant Strands Harness.

## 4. Source pivot

**Le guide de l'utilisateur de Strands** ([strandsagents.com](https://strandsagents.com/latest/)). Il couvre exactement la même étendue que la synthèse du LLM : démarrage rapide, boucle de l'agent, outils, fournisseurs de modèles, MCP et patrons multi-agents, avec du code testé pour chaque concept. La réponse de Claude cite d'ailleurs ce guide pour la majorité de ses affirmations.

## 5. Corpus pour les notes de cours

| Source | Type | Pourquoi ce choix |
|---|---|---|
| [Guide de l'utilisateur Strands](https://strandsagents.com/latest/) | Documentation officielle | La référence pour chaque concept, avec du code à jour |
| [Strands : boucle de l'agent](https://strandsagents.com/docs/user-guide/sdk/agents/agent-loop/) | Documentation officielle | Le fonctionnement interne d'un agent |
| [Strands : outils personnalisés](https://strandsagents.com/docs/user-guide/sdk/tools/custom-tools/) | Documentation officielle | Le décorateur `@tool` |
| [Strands : outils MCP](https://strandsagents.com/docs/user-guide/sdk/tools/mcp-tools/) | Documentation officielle | Le branchement de serveurs MCP |
| [Strands : patrons multi-agents](https://strandsagents.com/docs/user-guide/sdk/multi-agent/multi-agent-patterns/) | Documentation officielle | Les cinq patrons multi-agents |
| [Strands : Ollama](https://strandsagents.com/docs/user-guide/sdk/model-providers/ollama/) | Documentation officielle | L'utilisation d'un LLM local pour l'atelier |
| [Dépôt GitHub](https://github.com/strands-agents/sdk-python) | Code source | Le code, les versions et les problèmes signalés |
| [Lancement de Strands Agents](https://aws.amazon.com/blogs/opensource/introducing-strands-agents-an-open-source-ai-agents-sdk/) | Blogue officiel d'AWS | L'origine et la philosophie du projet |
| [Strands Agents 1.0](https://aws.amazon.com/blogs/opensource/introducing-strands-agents-1-0-production-ready-multi-agent-orchestration-made-simple) | Blogue officiel d'AWS | Les primitives multi-agents et A2A |
| [Building effective agents (Anthropic)](https://www.anthropic.com/research/building-effective-agents) | Article de fond | La distinction entre *workflows* et agents, indépendante de tout SDK |
| [Model Context Protocol](https://modelcontextprotocol.io/) | Spécification | Le standard MCP lui-même |

**Critère de sélection :** des sources primaires (l'éditeur du SDK, la spécification MCP) et un article de fond indépendant de Strands pour les concepts généraux. Les articles de presse servent seulement à dater les annonces.

## 6. Suivre l'évolution de la technologie

| Source | Type | Intérêt |
|---|---|---|
| [GitHub strands-agents](https://github.com/strands-agents) | Dépôts officiels | Les versions, les problèmes signalés et les discussions des développeurs |
| [AWS Open Source Blog](https://aws.amazon.com/blogs/opensource/) | Blogue officiel | Les annonces majeures (1.0, Strands Harness) |
| [Blogue Strands](https://strandsagents.com/blog/strands-agents-1-0/) | Blogue officiel | Les nouveautés expliquées par l'équipe |
| [AWS Developers (YouTube)](https://www.youtube.com/@awsdevelopers) | Chaîne YouTube | Des démonstrations et des présentations de re:Invent |
| [r/LocalLLaMA](https://www.reddit.com/r/LocalLLaMA/) | Communauté Reddit | Les LLM locaux et leur capacité à appeler des outils |
| [The New Stack](https://thenewstack.io/) | Média technique | Une couverture indépendante, parfois critique, des annonces |

**État de la communauté :**

La communauté autour de Strands est jeune, mais très active :

- **Un rythme de publication très rapide.** Le SDK est passé de la version 1.0 (juillet 2025) à 1.69.0 (décembre 2026), soit presque une version par semaine. C'est un signe de vitalité, mais aussi un défi : les tutoriels deviennent vite périmés.
- **Un projet porté par AWS, mais ouvert.** La licence Apache 2.0 et le support de fournisseurs concurrents (Ollama, OpenAI, Anthropic) montrent une volonté de ne pas enfermer les utilisateurs dans AWS.
- **Un écosystème plus large en croissance.** Les agents ont dominé re:Invent 2026, et des standards ouverts comme MCP et A2A se répandent, ce qui rend les compétences transférables d'un SDK à l'autre.
- **Une concurrence forte.** LangGraph, CrewAI et OpenAI Agents SDK occupent le même espace, et la presse reste prudente face aux chiffres de performance publiés par AWS lui-même.

En résumé, la technologie est émergente et prometteuse, mais encore instable. Elle exige une veille régulière.
