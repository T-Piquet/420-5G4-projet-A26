+++
title = "Veille technologique"
weight = 1
+++

<!-- Structure basée sur les exigences minimales de l'énoncé. -->

## 1. Requête initiale

- **Outil :** Claude Opus 5.5 (`claude-opus-5-5`, Anthropic), utilisé via l'extension Claude Code pour VS Code
- **Mode :** recherche web activée (outil WebSearch), pas de Deep Research
- **Date :** 8 décembre 2026
- **Prompt :**

```text
Je veux comprendre comment fonctionne Roblox Studio (architecture, langage,
modèle client-serveur) et le comparer à Unity et Unreal Engine en termes de
simplicité. Quelles sont les sources fiables et les concepts clés ? Cite tes sources.
```

**Réponse obtenue (résumé) :**

- **Architecture :** un jeu Roblox (« place ») est une hiérarchie d'objets appelée *data model*. Les conteneurs ont des comportements de réplication différents : `ServerScriptService` et `ServerStorage` restent sur le serveur, `ReplicatedStorage` est partagé avec les clients. ([Data model](https://create.roblox.com/docs/projects/data-model))
- **Client-serveur :** tous les jeux sont multijoueurs par défaut, et le serveur est l'autorité sur l'état du jeu. Un `Script` roule sur le serveur, un `LocalScript` sur le client, un `ModuleScript` des deux côtés. Les changements faits par un client ne sont pas répliqués au serveur. La communication passe par des `RemoteEvent` et `RemoteFunction`, qui ne sont pas sécurisés par défaut. ([Client-server runtime](https://create.roblox.com/docs/projects/client-server), [Onboarding](https://create.roblox.com/docs/onboarding/developers))
- **Langage :** Luau, dérivé de Lua 5.1, à typage graduel, open source (licence MIT) depuis novembre 2021. Il est aussi utilisé hors Roblox (ex. Alan Wake 2, Warframe). ([Wikipédia](https://en.wikipedia.org/wiki/Luau_(programming_language)), [luau.org](https://luau.org/2021/11/03/luau-goes-open-source.html))
- **Comparaison :** Roblox Studio est présenté comme le plus simple pour débuter (gratuit, physique et multijoueur intégrés, publication en un clic), mais on ne publie que sur la plateforme Roblox. Unity (C#) est l'entre-deux, et Unreal (C++ / Blueprints, 25 à 100 Go d'installation) est le plus exigeant. ([nilo.io](https://www.nilo.io/articles/roblox-studio-vs-beginner-engines), [tech-insider](https://tech-insider.org/roblox-studio-vs-unity-vs-godot-2026/), [Roblox for Unreal developers](https://create.roblox.com/docs/unreal))
- **Économie :** 10 000 Robux = 38 $ US via le DevEx. Les créateurs ont touché environ 1,7 milliard $ sur 12 mois, mais la médiane est d'environ 1 500 $ par an. ([Earning on Roblox](https://create.roblox.com/docs/production/earning-on-roblox), [TechSpot](https://www.techspot.com/news/113855-roblox-top-creators-making-65-million-year-while.html))
- **IA dans Studio (2026) :** Roblox Assistant est devenu agentique (Planning Mode, génération de maillages) et Studio intègre un serveur MCP qui permet d'y connecter Claude ou d'autres clients. ([Roblox Studio going agentic](https://about.roblox.com/newsroom/2026/04/roblox-studio-going-agentic), [Studio MCP server](https://create.roblox.com/docs/studio/mcp))

## 2. Discussion de la réponse

Ça fait déjà quelques années que j'utilise Roblox Studio pour faire des jeux sur Roblox. Je m'y connais donc assez bien et j'ai vu à quel point l'application a évolué au fil des années.

De ce que je vois, le LLM a bien expliqué les bases. Le langage que j'utilise pour programmer dans Studio, c'est bien le Luau, une version modifiée de Lua. Pour le *data model*, ça peut avoir l'air compliqué dit comme ça, mais c'est tout simplement la façon dont les objets de mon jeu sont organisés dans l'Explorateur de Studio.

Le LLM a aussi raison pour les `RemoteEvent`, qui permettent au client et au serveur de communiquer. Par exemple, si je fais une boutique dans mon jeu et qu'un joueur clique sur « Acheter », le client peut envoyer une demande au serveur avec un `RemoteEvent`. C'est ensuite au serveur de vérifier si le joueur a assez d'argent pour acheter l'objet. Même quand je teste mon jeu tout seul dans Studio, ça fonctionne quand même en client-serveur. La différence, c'est que les deux roulent sur mon ordi.

Par contre, je trouve qu'il manque un bout à son explication. Si je reprends l'exemple de la boutique, comment je fais pour que le joueur ait encore son objet quand il revient jouer le lendemain? Le LLM ne parle pas de `DataStoreService`, qui permet justement de sauvegarder ce genre de données d'une partie à l'autre.

Pour ce qui est du fonctionnement de Roblox Studio, je trouve que la page [Onboarding for developers](https://create.roblox.com/docs/onboarding/developers) couvre déjà une bonne partie de la réponse. La page [Client-server runtime](https://create.roblox.com/docs/projects/client-server) explique aussi ce qui se passe entre le client et le serveur. 

À mon avis, le LLM a bien résumer le fonctionnement de roblox studio en générale.

## 3. Audit des citations

Chaque source citée dans la réponse a été ouverte le 14 décembre 2026.

| Source citée par le LLM | Existe? | Fidèlement résumée? | Commentaire |
|---|---|---|---|
| [Data model](https://create.roblox.com/docs/projects/data-model) | Oui | Oui | La page décrit bien la hiérarchie d'objets et le rôle de `ServerScriptService`, `ServerStorage` et `ReplicatedStorage`. |
| [Client-server runtime](https://create.roblox.com/docs/projects/client-server) | Oui | Partiellement | La page confirme le multijoueur par défaut et l'autorité du serveur. Par contre, `Script` / `LocalScript` / `ModuleScript` et les `RemoteEvent` n'y sont pas : le LLM a fusionné des informations de plusieurs pages sous une seule citation. |
| [Onboarding for developers](https://create.roblox.com/docs/onboarding/developers) | Oui | Oui | « Remotes aren't secured by default. » La page précise aussi que les changements du client ne sont pas répliqués « with a few exceptions » (physique des pièces possédées), une nuance que le LLM a omise. |
| [Wikipédia : Luau](https://en.wikipedia.org/wiki/Luau_(programming_language)) | Oui | Oui | Tous les faits (Lua 5.1, typage graduel, MIT en 2021, Alan Wake 2, Warframe) y sont. Source secondaire marquée « needs more citations ». |
| [Luau Goes Open-Source](https://luau.org/2021/11/03/luau-goes-open-source.html) | **Non (404)** | Non vérifiable | Lien erroné : l'article original était publié sur le domaine `luau-lang.org` selon Wikipédia. Le LLM a donné une URL inventée ou périmée. |
| [nilo.io](https://www.nilo.io/articles/roblox-studio-vs-beginner-engines) | Oui | Partiellement | Confirme : gratuit, physique et multijoueur intégrés, jeu limité à l'écosystème Roblox. Mais l'article ne dit pas que Roblox est « le plus simple » : il parle d'un « scripting wall ». La « publication en un clic » est une fonction de Nilo, pas de Roblox. Article d'un concurrent. |
| [tech-insider.org](https://tech-insider.org/roblox-studio-vs-unity-vs-godot-2026/) | **Non (410 Gone)** | Non vérifiable | Page retirée. Le titre parle de Godot, pas d'Unreal : les chiffres sur Unreal (25 à 100 Go) ne viennent probablement pas de là. |
| [Roblox for Unreal developers](https://create.roblox.com/docs/unreal) | Oui | Oui | Tableau de correspondance des concepts (Level → Place, Actor → Part, Blueprint → Package…). Ne parle ni de difficulté ni de taille d'installation. |
| [Earning on Roblox](https://create.roblox.com/docs/production/earning-on-roblox) | Oui | Oui | « 10,000 Robux = $38 USD ». Conditions omises : 13 ans et plus, minimum de 30 000 Robux gagnés. |
| [TechSpot](https://www.techspot.com/news/113855-roblox-top-creators-making-65-million-year-while.html) | Accès bloqué (403) | Non vérifiable | La page *Earning on Roblox* donne une médiane de 1 550 $ en 2025, mais seulement pour les créateurs inscrits au DevEx, pas pour tous les créateurs comme le laissait entendre le LLM. |
| [Roblox Studio going agentic](https://about.roblox.com/newsroom/2026/04/roblox-studio-going-agentic) | Oui | Partiellement | Planning Mode et génération de maillages confirmés. Le 44 % concerne l'usage de l'Assistant **ou d'outils via MCP**, mesuré sur un mois. Le LLM a généralisé à « utilisent l'IA ». |
| [Studio MCP server](https://create.roblox.com/docs/studio/mcp) | Oui (erreur de chargement automatique) | Oui, indirectement | Le serveur MCP intégré est confirmé par la page *Onboarding* et le communiqué *going agentic* (Claude, Cursor, Codex). |

**Bilan :** sur 12 sources, 6 sont fidèles, 4 sont partiellement fidèles et 2 liens sont morts. Le LLM n'invente pas de faits majeurs, mais il **attribue souvent une information à la mauvaise page**, **retire les nuances** (exceptions, conditions, échantillon d'une statistique) et cite des **articles de blogue** pour des chiffres qu'il faut vérifier ailleurs.

## 4. Comparaison méthodologique

J'ai repris le prompt de la section 1 avec Codex (GPT-6), qui avait accès au Web. Pour ce qui est du fonctionnement de Roblox Studio, les deux modèles m'ont donné pas mal la même réponse. Les objets du jeu sont organisés dans le [data model](https://create.roblox.com/docs/projects/data-model), les scripts sont écrits en [Luau](https://create.roblox.com/docs/scripting) et c'est le [serveur](https://create.roblox.com/docs/projects/client-server) qui garde le jeu synchronisé entre les joueurs.

Là où j'ai vu la plus grosse différence, c'est quand j'ai demandé lequel des trois moteurs était le plus simple à utiliser. Claude les a classés du plus simple au plus compliqué en commençant par Roblox Studio, suivi de Unity et d'Unreal Engine. Codex a plutôt comparé ce que j'aurais à faire dans chacun des trois pour une même tâche.

Par exemple, si je veux faire tomber un bloc au sol dans Roblox Studio, j'ai juste à placer une `Part` dans les airs et à m'assurer que `Anchored` est décoché. Quand je lance le jeu, le bloc tombe tout seul. Dans [Unity](https://create.roblox.com/docs/unity), il faut ajouter un `Rigidbody` au cube pour qu'il tombe et dans [Unreal Engine](https://dev.epicgames.com/documentation/en-us/unreal-engine), il faut activer la simulation physique sur le composant du bloc.

Je trouve que l'exemple du bloc répond mieux à ma question. Le guide de Roblox pour Unity confirme l'étape du `Rigidbody`, mais celui pour Unreal Engine ne parle pas de la simulation physique. Il faut aller voir la documentation d'Epic pour le vérifier. Je vois donc en quoi Studio me simplifie la tâche dans ce cas-là. Par contre, ça ne me dit pas si Unity est vraiment plus simple qu'Unreal Engine pour faire un jeu au complet, comme Claude le laissait entendre.

## 5. Source pivot

Comme source pivot, j'ai choisi [Onboarding for developers](https://create.roblox.com/docs/onboarding/developers). Claude l'avait citée dans sa réponse. C'est un guide officiel de Roblox qui regroupe sur une même page une bonne partie de ce que Claude m'a expliqué sur l'organisation des objets, le client-serveur et les `RemoteEvent`. Le guide précise aussi ce que le serveur peut recevoir les mouvements d'un personnage quand c'est le client qui en gère la physique. Claude avait oublié de l'expliquer.

Pour comparer Roblox Studio à [Unity](https://create.roblox.com/docs/unity) et à [Unreal Engine](https://create.roblox.com/docs/unreal), il faut consulter les deux guides de la section 4. Je garde quand même en tête que c'est Roblox qui a écrit les deux, donc la comparaison n'est pas forcément neutre. Pour les revenus des créateurs, je me réfère à [Earning on Roblox](https://create.roblox.com/docs/production/earning-on-roblox) et pour les détails du langage, à [luau.org](https://luau.org/).

## 6. Corpus retenu pour les notes de cours

<!-- Sources trouvées et vérifiées (existent, 2026-12-08). Reformule la colonne « Pourquoi » avec tes mots. -->

| Source | Type | Pourquoi retenue |
|---|---|---|
| [Data model](https://create.roblox.com/docs/projects/data-model) – Roblox Creator Hub | Doc officielle | Hiérarchie des objets (Workspace, ReplicatedStorage, ServerScriptService…) |
| [Client-server runtime](https://create.roblox.com/docs/projects/client-server) – Roblox Creator Hub | Doc officielle | Modèle client-serveur, réplication, Script / LocalScript / ModuleScript |
| [Onboarding for developers](https://create.roblox.com/docs/onboarding/developers) – Roblox Creator Hub | Doc officielle | Vue d'ensemble pour développeurs, avertit que les RemoteEvents ne sont pas sécurisés par défaut |
| [Roblox for Unreal developers](https://create.roblox.com/docs/unreal) – Roblox Creator Hub | Doc officielle | Correspondance des concepts Unreal ↔ Roblox (base de la comparaison) |
| [Luau](https://luau.org/) et [dépôt GitHub](https://github.com/luau-lang/luau) | Doc officielle / code source | Langage dérivé de Lua 5.1, typage graduel, open source (MIT) depuis 2021 |
| [Luau Goes Open-Source](https://luau.org/2021/11/03/luau-goes-open-source.html) | Annonce officielle | Historique du langage |
| [Earning on Roblox](https://create.roblox.com/docs/production/earning-on-roblox) – Roblox Creator Hub | Doc officielle | Monétisation, taux DevEx (10 000 Robux = 38 $ US) |
| [Annonce hausse DevEx de 42 %](https://about.roblox.com/newsroom/2026/04/roblox-fuels-high-fidelity-games-over-18-players-increases-qualifying-devex-rate-42) – Roblox Newsroom, avril 2026 | Communiqué officiel | Évolution récente du modèle économique |
| [Top creators making 65 million a year](https://www.techspot.com/news/113855-roblox-top-creators-making-65-million-year-while.html) – TechSpot | Presse | Revenus concentrés : la médiane des créateurs est d'environ 1 500 $ par an |
| [Connect to the Roblox Studio MCP server](https://create.roblox.com/docs/studio/mcp) – Roblox Creator Hub | Doc officielle | Connecter un LLM externe (Claude, etc.) à Studio |
| [Roblox Studio going agentic](https://about.roblox.com/newsroom/2026/04/roblox-studio-going-agentic) – Roblox Newsroom, avril 2026 | Communiqué officiel | Aspect émergent : Assistant agentique, 44 % des 1000 meilleurs créateurs utilisent l'IA |
| Documentation [Unity](https://docs.unity3d.com/) et [Unreal Engine](https://dev.epicgames.com/documentation/en-us/unreal-engine) | Doc officielle | Points de comparaison (langage, installation, plateformes) |

> [!warning] Sources écartées
> Des articles comme [nilo.io](https://www.nilo.io/articles/roblox-studio-vs-beginner-engines) ou [tech-insider.org](https://tech-insider.org/roblox-studio-vs-unity-vs-godot-2026/) sortent en premier sur Google pour « Roblox vs Unity vs Unreal », mais ce sont des articles de blogue commerciaux ou optimisés pour le référencement, avec des chiffres non sourcés (ex. prix de Unity Pro). → à vérifier contre les sources officielles.

## 7. Suivre l'évolution du sujet

| Source | Type | Commentaire |
|---|---|---|
| [Roblox DevForum](https://devforum.roblox.com/) | Forum officiel de la communauté | Annonces des ingénieurs Roblox, débats entre développeurs |
| [Chaîne YouTube Roblox](https://www.youtube.com/@Roblox) | Officielle | Conférences RDC (Roblox Developers Conference) |
| [Luau RFCs](https://github.com/luau-lang/rfcs) | GitHub | Évolution du langage, processus public |
| [Fil DevForum : YouTubers recommandés](https://devforum.roblox.com/t/any-good-roblox-scripting-youtubers-that-explain-advance-apis-and-stuff/452984) | Forum | Recommandations de la communauté (avec mises en garde contre les tutos de mauvaise qualité) |
| Chaînes de tutoriels : TheDevKing, AlvinBlox, GnomeCode | YouTube (créateurs indépendants) | Souvent recommandées ; vérifier la date des vidéos (code obsolète : `wait()` au lieu de `task.wait()`) |
