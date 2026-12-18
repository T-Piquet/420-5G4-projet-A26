+++
title = "Veille technologique"
weight = 1
+++

## 1. Introduction et méthodologie

### 1.1. Objectifs de la veille

Pour ce projet, nous avons choisi d'étudier Godot Engine, un moteur de jeu libre et open source permettant de développer des jeux vidéo en 2D et en 3D.

L'objectif de cette veille technologique est de mieux comprendre les avantages et les limitations du moteur, son évolution, ainsi que sa place dans l'industrie du jeu vidéo. Nous visons à apprendre à l'utiliser, donc cette veille technologique sert aussi d'introduction au monde du développement de jeux vidéo.

Nous souhaitons également faire une introduction à GDScript, le principal langage de programmation utilisé par Godot, sans trop entrer dans les détails. Les explications supposeront que vous avez déjà des bases en programmation, notamment en C#, un langage qui est d'ailleurs aussi supporté par Godot. L'objectif est de comprendre les bases de GDScript tout en se concentrant principalement sur le fonctionnement du moteur de jeu.

### 1.2. Outils et modèles utilisés

Pour commencer notre veille technologique, nous avons posé quatre questions à deux LLM différents, ChatGPT et Claude. Le but d'utiliser deux LLM est de pouvoir comparer leurs réponses, de repérer les différences entre les informations obtenues et d'évaluer leur fiabilité tout en diversifiant nos sources d'information.

> [!INFO]- Modèles utilisés pour les prompts 1 et 2
>
> | Critère | ChatGPT | Claude |
> |---|---|---|
> | Entreprise | OpenAI | Anthropic |
> | Modèle et version | GPT-6.2 | Sonnet 5.5 |
> | Mode réflexion | High | Extra |
> | Recherche Web | Activée | Activée |
> | Date de consultation | 7 décembre 2026 | 14 décembre 2026 |

> [!INFO]- Modèles utilisés pour les prompts 3 et 4
>
> | Critère | ChatGPT | Claude |
> |---|---|---|
> | Entreprise | OpenAI | Anthropic |
> | Modèle et version | GPT-6.2 | Sonnet 5.5 |
> | Mode de réflexion | High | Extra |
> | Recherche Web | Activée | Activée |
> | Date de consultation | 12 décembre 2026 | 13 décembre 2026 |

### 1.3. Choix des prompts

Nous avons choisi quatre questions afin d'aborder différents aspects de Godot Engine. L'objectif est d'avoir une meilleure vue d'ensemble de la technologie et de sa place actuelle dans le monde du développement de jeux vidéo.

| Prompt | Sujet | Objectif |
|---|---|---|
| 1 | Limitations de Godot | Comprendre les faiblesses de Godot par rapport aux moteurs concurrents comme Unity et Unreal Engine. |
| 2 | Exportation multiplateforme | Comprendre les améliorations apportées à l'exportation des jeux vers différentes plateformes. |
| 3 | Fonctionnalités récentes | Découvrir les nouvelles fonctionnalités de Godot, évaluer leur pertinence et comprendre leur impact sur les méthodes de développement de jeux vidéo. |
| 4 | Adoption dans l'industrie | Comprendre l'évolution de la popularité de Godot dans l'industrie du jeu vidéo et déterminer s'il existe des statistiques fiables sur son utilisation. |

### 1.4. Méthodologie de recherche

Pour évaluer et comparer les performances de **Claude** et **ChatGPT** sur un sujet technique évolutif (le moteur de jeu *Godot Engine* en 2026), la démarche s'est articulée autour de quatre étapes :

1. **Formulation de requêtes ciblées :** Deux questions complémentaires ont été soumises aux deux modèles dans des conditions identiques :
   * Une **question factuelle et chronologique** portant sur des évolutions techniques précises (*les améliorations d'export de Godot des versions 4.5 à 4.8*).
   * Une **question analytique et comparative** évaluant le positionnement du moteur sur le marché (*les limites actuelles de Godot en 2026 face à Unity et Unreal*).
2. **Collecte des réponses brutes :** Les réponses générées par chaque modèle ainsi que l'ensemble des liens hypertextes fournis à l'appui de leurs affirmations ont été intégralement relevés.
3. **Audit systématique des citations :** Chaque URL citée a été vérifiée individuellement afin d'évaluer :
   * sa validité technique (lien actif, absence d'erreur ou de redirection trompeuse) ;
   * l'adéquation entre le contenu réel de la source et l'affirmation avancée par le modèle ;
   * la fiabilité et la fraîcheur éditoriale de la source (documentation officielle, presse spécialisée, littérature académique ou blogs secondaires).
4. **Grille d'analyse comparative :** Les résultats ont été confrontés selon trois axes : l'**exactitude temporelle et factuelle**, la **clarté structurelle** et la **qualité du sourçage**, aboutissant à un verdict par question.
---

## 2. Limitations de Godot Engine

### 2.1. Prompt

Voici le premier prompt envoyé au modèle :

> [!INFO]
>**Soit bref, quelles sont les limitations actuelles de Godot Engine par rapport aux moteurs concurrents comme Unity et Unreal Engine ?**

### 2.2. Réponse de ChatGPT

Voici la réponse générée par ChatGPT :

> [!INFO]-Réponse
>En 2026, Godot Engine est très performant pour les jeux 2D et les petits projets 3D, mais présente encore certaines limitations par rapport à Unity et Unreal Engine.
>
>**Principales limitations de Godot**
>
>1. **Graphismes 3D moins avancés** : moins performant pour les environnements photoréalistes, l'éclairage avancé et les mondes ouverts. Unreal possède notamment Nanite et Lumen.
>2. **Écosystème plus petit** : moins de plugins, d'extensions, de modèles 3D et de ressources disponibles que sur Unity et Unreal.
>3. **Support des consoles limité** : publier sur PlayStation, Xbox et Nintendo Switch nécessite généralement des solutions ou des partenaires externes.
>4. **Outils professionnels moins développés** : certaines fonctionnalités avancées d'animation, de physique, de collaboration et de production sont moins matures.
>5. **Support C# moins complet** : GDScript est le langage privilégié. Le support C# présente encore certaines limitations, notamment pour les plateformes mobiles et Web.
>6. **Communauté et marché de l'emploi plus petits** : moins de développeurs spécialisés et moins de ressources professionnelles que pour Unity et Unreal.
>
>**Comparaison rapide**
>
>| Critère | Godot | Unity | Unreal |
>|---|---|---|---|
>| Jeux 2D | Excellent | Très bon | Limité |
>| Jeux 3D | Bon | Excellent | Excellent |
>| Graphismes réalistes | Limité | Très bon | Excellent |
>| Plugins et ressources | Limité | Excellent | Très bon |
>| Jeux sur consoles | Limité | Excellent | Excellent |
>| Facilité d'apprentissage | Facile | Intermédiaire | Difficile |
>| Coût de licence | Gratuit | Gratuit sous conditions | Gratuit sous conditions |
>
>**Conclusion**
>
>- **Godot** : idéal pour les jeux 2D, les projets indépendants et les petits jeux 3D.
>- **Unity** : excellent compromis pour les jeux 2D, 3D et mobiles.
>- **Unreal Engine** : meilleur choix pour les jeux 3D ambitieux et photoréalistes.
>
>La principale faiblesse de Godot reste son écosystème moins développé et ses capacités 3D moins avancées.
>
>**Source** : [source 1](https://automaton-media.com/en/interviews/godot-engines-key-figures-answer-a-developers-questions-about-everything-from-console-porting-and-user-support-to-ai-and-the-engines-future/?utm_source=chatgpt.com), [source 2](https://trepo.tuni.fi/bitstream/handle/10024/227088/JarvenpaaSampo.pdf;jsessionid=D4625FD63AA9CB7D5CF4B6D35C9A3583?sequence=2#page=29) et [source3](https://dspace.vut.cz/server/api/core/bitstreams/63d461b4-2cd1-495f-86e6-3d164671622e/content?utm_source=chatgpt.com#page=13)

### 2.3. Réponse de Claude

Voici la réponse générée par Claude :

> [!INFO]- Réponse
> Voici les principales limites actuelles de Godot (version 4.7 en 2026) face à Unity et Unreal :
>
> - **Consoles** : Godot ne peut pas distribuer légalement de builds console à cause des NDA des plateformes ; il faut passer par un tiers comme W4 Games, alors qu'Unity et Unreal offrent un support officiel. [tech-insider](https://tech-insider.org/?p=8956)
> - **3D haut de gamme / grands mondes ouverts** : Godot reste en retrait d'Unreal pour le photoréalisme et les gros projets. Unity a démontré, notamment avec DOTS et le Jobs system, des scènes 3D détaillées et performantes que Godot n'a pas encore prouvées. [gamefromscratch](https://gamefromscratch.com/godot-vs-unity-which-to-choose-in-2025/)
> - **C# limité** : les projets C# de Godot 4 ne peuvent pas être exportés vers le web, et le support Android/iOS est expérimental. [techbloat](https://www.techbloat.com/?p=1934166)
> - **Écosystème** : communauté plus petite et moins de ressources ; asset store nettement moins riche que celui d'Unity. [pubnub](https://pubnub.com/blog/comparing-popular-game-engines)
> - **Outils** : moins de fonctionnalités qu'Unity, et le visual scripting a été abandonné dans Godot 4. [gamedesignskills](https://gamedesignskills.com/game-design/video-game-engines/)
> - **Maturité** : des retours de développeurs mentionnent des limites de rendu, des ralentissements de l'éditeur et des problèmes de scalabilité de GDScript, partiellement atténués par Godot 4. [dev.to](https://dev.to/richardpascoe/godot-4-in-practice-3ilj/comments)

### 2.4. Analyse et comparaison des réponses

| Critère | Claude | ChatGPT |
|---|---|---|
| **Pertinence du fond** | **Bonne.** Identifie les vrais blocages techniques (NDA consoles / W4 Games, export C# Web bloqué, abandon du visual scripting, DOTS/Jobs). | **Très bonne.** Couvre les mêmes points essentiels (Nanite/Lumen, écosystème, consoles, C#, marché de l'emploi). |
| **Structure et lisibilité** | **Dense.** Liste à puces directe avec des sources intégrées à chaque point. | **Très structurée.** Découpe en points numérotés, ajoute un tableau comparatif et une conclusion par cas d'usage. |
| **Qualité des sources** | **Médiocre.** Cite des blogs SEO à faible autorité (`techbloat`, `tech-insider`), des articles datés (2023–2024) et même une section commentaires sur Dev.to. | **Inégale mais plus sérieuse.** Cite une interview pertinente d'Automaton West, mais s'appuie aussi sur deux mémoires étudiants (PDF) de 2025. |

**Verdict :** **Léger avantage à ChatGPT.** Sur le fond, les deux modèles identifient les mêmes limites réelles de Godot, mais ChatGPT offre une synthèse beaucoup plus lisible (tableau comparatif et recommandations par profil) et s'appuie sur une interview de référence plus solide que les blogs SEO et commentaires cités par Claude.

### 2.5. Audit des citations

Afin de vérifier la fiabilité des informations obtenues, nous avons consulté les sources citées par les deux LLM.

> [!INFO]- Sources de ChatGPT (3 sources)
>
> | Source | Résultat de la vérification |
> |---|---|
> | [Interview sur Automaton West](https://automaton-media.com/en/interviews/godot-engines-key-figures-answer-a-developers-questions-about-everything-from-console-porting-and-user-support-to-ai-and-the-engines-future/?utm_source=chatgpt.com) | Confirme l'essentiel des limites évoquées (portage console via des partenaires tiers comme W4 Games, maturité 3D et écosystème/marketplace plus restreints que Unity et Unreal). L'article nuance toutefois fortement le point sur la communauté en soulignant qu'elle est très active et rivalise avec celles d'Unity et d'Unreal sur certains indicateurs d'engagement. |
> | [Mémoire de bachelor — Université de Tampere (p. 29)](https://trepo.tuni.fi/bitstream/handle/10024/227088/JarvenpaaSampo.pdf;jsessionid=D4625FD63AA9CB7D5CF4B6D35C9A3583?sequence=2#page=29) | Thèse académique de mai 2025 comparant Godot, Unity et Unreal. Confirme le positionnement général (Godot très performant en 2D, plus léger, mais moins mature que Unity et Unreal sur la 3D haut de gamme et l'écosystème), mais ne couvre pas l'état de Godot 4.7 en 2026. |
> | [Mémoire universitaire — Brno University of Technology (p. 13)](https://dspace.vut.cz/server/api/core/bitstreams/63d461b4-2cd1-495f-86e6-3d164671622e/content?utm_source=chatgpt.com#page=13) | Pointeur vers la page 13 d'un mémoire étudiant hébergé sur le dépôt institutionnel DSpace de VUT (Brno), utilisé comme référence généraliste sur la comparaison des moteurs de jeu. |

> [!INFO]- Sources de Claude (6 sources)
>
> | Source | Résultat de la vérification |
> |---|---|
> | [Tech-Insider](https://tech-insider.org/?p=8956) | Confirme l'impossibilité pour Godot de distribuer nativement des exports consoles sous licence MIT à cause des NDA propriétaires et le recours à des partenaires commerciaux comme W4 Games. Le lien utilise toutefois un permalien brut (`?p=8956`). |
> | [GameFromScratch](https://gamefromscratch.com/godot-vs-unity-which-to-choose-in-2025/) | Confirme que Godot est en retrait sur la 3D haut de gamme et moins éprouvé à grande échelle qu'Unity (DOTS/Jobs). L'article date d'août 2025 et non de 2026. |
> | [TechBloat](https://www.techbloat.com/?p=1934166) | Source secondaire de faible autorité (permalien brut `?p=1934166`) reprise pour résumer les limitations historiques de C# dans Godot 4 (absence d'export Web via .NET et statut expérimental sur mobile). |
> | [PubNub Blog](https://pubnub.com/blog/comparing-popular-game-engines) | Article comparatif de blog d'août 2024 qui reste très généraliste sur Unity, Unreal et Godot et ne détaille pas précisément l'écart d'écosystème ou de taille de l'asset store avancé par Claude. |
> | [Game Design Skills](https://gamedesignskills.com/game-design/video-game-engines/) | Guide d'introduction datant de 2023 confirmant l'écart d'outillage face à Unity et la suppression du Visual Scripting natif dans Godot 4. |
> | [Commentaires Dev.to (Richard Pascoe)](https://dev.to/richardpascoe/godot-4-in-practice-3ilj/comments) | Renvoie directement vers la section commentaires d'un billet de blog personnel sur Dev.to pour justifier des retours sur les ralentissements de l'éditeur et la scalabilité de GDScript — une source anecdotique plutôt qu'une documentation technique. |

---

## 3. Exportation multiplateforme

### 3.1. Prompt

Voici le deuxième prompt envoyé au modèle :

> [!INFO]
>**Soit bref, quelles améliorations ont été apportées à l'exportation des jeux vers Windows, Linux, macOS, Android, iOS et le Web ?**

### 3.2. Réponse de ChatGPT

Voici la réponse générée par ChatGPT :

> [!INFO]-Réponse
>Les versions récentes de Godot (4.x) ont amélioré l'exportation multiplateforme :
>
>- **Windows** : exportation simplifiée en exécutables .exe, avec prise en charge de x86-64 et ARM64.
>- **Linux** : meilleure compatibilité avec différentes architectures (x86-64 et ARM) et distributions.
>- **macOS** : prise en charge universelle des processeurs Intel et Apple Silicon, avec applications signées et notariées.
>- **Android** : amélioration de l'exportation APK, prise en charge des architectures ARM et intégration de plugins Java/Kotlin.
>- **iOS** : améliorations de l'intégration avec Xcode et de la génération des applications pour publication.
>- **Web** : exportation HTML5 améliorée, permettant de jouer directement dans un navigateur.
>
>**En résumé** : Godot facilite davantage la création et la distribution d'un même jeu sur plusieurs plateformes grâce à ses modèles d'exportation et à une meilleure compatibilité matérielle.
>
>**Source** : [source](https://godotengine.org/download/archive/4.7-stable/?utm_source=chatgpt.com)

### 3.3. Réponse de Claude

Voici la réponse générée par Claude :

> [!INFO]- Réponse
> Améliorations d'export de Godot (versions 4.5 à 4.8) :
>
> - **Windows** : Direct3D 12 est le pilote par défaut dans Godot 4.6, mais il reste optionnel dans la maintenance 4.5.2. Dans la 4.5, Metal et D3D12 ont réduit d'environ 20× les temps de chargement d'une démo. La 4.7 ajoute la sortie HDR. [godotengine.org 4.5](https://godotengine.org/releases/4.5/), [4.5.2 RC 1](https://godotengine.org/article/release-candidate-godot-4-5-2-rc-1), [linuxiac](https://linuxiac.com/godot-4-7-open-source-game-engine-released-with-linux-wayland-hdr-support/)
> - **Linux** : la 4.7 apporte le HDR sous Wayland et un premier support tactile Wayland. La 4.5.2 ajoute une vérification d'exécution du support SSE4.2 et corrige une régression de latence d'entrée sous X11. [linuxiac](https://linuxiac.com/godot-4-7-open-source-game-engine-released-with-linux-wayland-hdr-support/), [4.5.2 RC 1](https://godotengine.org/article/release-candidate-godot-4-5-2-rc-1)
> - **macOS** : la 4.7 ajoute le HDR. La 4.5.2 corrige un blocage d'environ 500 ms à la création d'une fenêtre OpenGL transparente sous macOS 26, ainsi qu'un problème de microphone. [linuxiac](https://linuxiac.com/godot-4-7-open-source-game-engine-released-with-linux-wayland-hdr-support/), [4.5.2 RC 1](https://godotengine.org/article/release-candidate-godot-4-5-2-rc-1)
> - **Android** : la 4.7 permet d'exporter et de publier des jeux directement depuis un appareil Android. Des symboles de débogage fournis avec les export templates facilitent l'analyse des crashs sur Google Play. La 4.8 en développement prévoit l'export en AAR et l'accessibilité via AccessKit. [linuxiac](https://linuxiac.com/godot-4-7-open-source-game-engine-released-with-linux-wayland-hdr-support/), [4.5.2 RC 1](https://godotengine.org/article/release-candidate-godot-4-5-2-rc-1), [4.8 dev 7](https://godotengine.org/article/dev-snapshot-godot-4-8-dev-7/)
> - **iOS** : la 4.7 ajoute le HDR. La 4.5.2 corrige le chargement des xcframework (GDExtension) et active automatiquement `iphone-ipad-minimum-performance-a12` avec les rendus Forward+/Mobile. AccessKit arrive dans la 4.8, sans champs de texte éditables. [linuxiac](https://linuxiac.com/godot-4-7-open-source-game-engine-released-with-linux-wayland-hdr-support/), [4.5.2 RC 1](https://godotengine.org/article/release-candidate-godot-4-5-2-rc-1), [4.8 dev 7](https://godotengine.org/article/dev-snapshot-godot-4-8-dev-7/)
> - **Web** : seul élément trouvé, un débogueur de l'éditeur web via MessagePort dans la 4.8 en développement. Aucune amélioration d'export web notable pour les versions stables n'est ressortie de ma recherche. [4.8 dev 7](https://godotengine.org/article/dev-snapshot-godot-4-8-dev-7/)

### 3.4. Analyse et comparaison des réponses

| Critère | Claude | ChatGPT |
|---|---|---|
| **Exactitude temporelle** | **Excellente.** Cible précisément les versions 4.5, 4.5.2, 4.7 et 4.8 (HDR, Direct3D 12, AccessKit, export sur Android, AAR). | **Hors sujet sur la période.** Décrit des fonctionnalités génériques présentes depuis le début de Godot 4.x (export `.exe`, ARM64, signature macOS, HTML5). |
| **Niveau de détail** | **Technique et précis.** Cite des éléments concrets (`MessagePort`, `xcframework`, `SSE4.2`, latence X11). | **Superficiel.** Énumère des généralités valables pour n'importe quel moteur multiplateforme. |
| **Qualité des sources** | **Très élevée.** S'appuie directement sur les *release notes* officielles de Godot et des médias spécialisés (Linuxiac).|**Faible.** Ne fournit qu'un seul lien pointant vers la page de téléchargement brut des binaires de Godot 4.7, sans aucune note de version. |

**Verdict :** **Claude l'emporte largement.** Il répond exactement à la fenêtre de versions demandée avec des faits techniques vérifiables et des sources officielles, là où ChatGPT se contente de généralités sur Godot 4.x accompagnées d'un lien de téléchargement sans rapport avec les notes de version.

### 3.5. Audit des citations

Afin de vérifier la fiabilité des informations obtenues, nous avons consulté les sources citées par les deux LLM.

> [!INFO]- Sources de ChatGPT (1 source)
>
> | Source | Résultat de la vérification |
> |---|---|
> | [Archive de téléchargement Godot 4.7](https://godotengine.org/download/archive/4.7-stable/?utm_source=chatgpt.com) | Le lien est valide mais pointe uniquement vers la page de téléchargement des binaires de Godot 4.7, et non vers des notes de version détaillant les six améliorations d'export listées (qui restent par ailleurs très génériques et couvrent l'ensemble de la branche 4.x plutôt que les versions récentes). |

> [!INFO]- Sources de Claude (4 sources)
>
> | Source | Résultat de la vérification |
> |---|---|
> | [Notes de publication de Godot 4.5](https://godotengine.org/releases/4.5/) | Confirme la réduction d'environ 20× des temps de chargement sur une démo grâce à Metal et Direct3D 12. |
> | [Godot 4.5.2 RC 1](https://godotengine.org/article/release-candidate-godot-4-5-2-rc-1) | Confirme les correctifs de maintenance (vérification SSE4.2 et latence X11 sous Linux, blocage de 500 ms et micro sous macOS 26, xcframework et `iphone-ipad-minimum-performance-a12` sur iOS, symboles de débogage Android). Cependant, l'article porte sur une *release candidate* du 23 janvier 2026, alors que la version stable 4.5.2 est sortie par la suite. |
> | [Linuxiac (Godot 4.7)](https://linuxiac.com/godot-4-7-open-source-game-engine-released-with-linux-wayland-hdr-support/) | Confirme la sortie de Godot 4.7 et l'ajout du support HDR (Windows, Linux Wayland, macOS, iOS), du support tactile Wayland et de l'export/publication directement depuis un appareil Android. |
> | [Godot 4.8 dev 7](https://godotengine.org/article/dev-snapshot-godot-4-8-dev-7/) | Confirme l'export Android en AAR, le support d'AccessKit sur Android et iOS (sans champs éditables sur iOS) ainsi que le débogueur de l'éditeur web via MessagePort. Cependant, l'article date du 29 septembre 2026 (version de développement), alors que Godot 4.8 est sorti en version stable le 10 décembre 2026. |

---

## 4. Fonctionnalités récentes de Godot

### 4.1. Prompt

Voici le troisième prompt envoyé au modèle : 

> [!INFO]
> **Sois bref, quelles sont les fonctionnalités les plus récentes de Godot qui pourraient modifier les méthodes de développement de jeux vidéos ?**

### 4.2. Réponse de ChatGPT

Voici la réponse générée par ChatGPT :

> [!INFO]- Réponse
> La dernière version stable, **Godot 4.8, publiée le 10 décembre 2026**, introduit plusieurs fonctionnalités susceptibles de modifier les méthodes de développement de jeux vidéo. ([Source](https://godotengine.org/blog/release/))
>
> - **Texture Streaming** : chargement dynamique des textures selon la distance de la caméra, facilitant le développement de grandes scènes 3D tout en optimisant la mémoire vidéo.
> - **Trail3D** : création native d'effets visuels, comme les traînées de projectiles, sans recourir à des extensions externes.
> - **Visual Shader Subgraphs** : réutilisation de groupes de nœuds graphiques, favorisant la modularité et la maintenance des shaders.
> - **Automatisation des SDK Android et Java** : simplification de la configuration et de l’exportation des jeux mobiles.
> - **Modification des objets 2D pendant l’exécution** : accélération du prototypage et des tests.
> - **Renommage intelligent des symboles** : simplification de la refactorisation du code, bien que cette fonctionnalité soit encore expérimentale. ([Source](https://godotengine.org/releases/4.8/))
>
> Ces innovations favorisent un développement plus rapide, modulaire et autonome, tout en réduisant la dépendance aux outils externes.
>
> **Source officielle** : [Godot 4.8 — Notes de publication](https://godotengine.org/releases/4.8/).

### 4.3. Réponse de Claude

Voici la réponse générée par Claude :

> [!INFO]- Réponse
> Voici ce qui change le plus dans Godot, entre la version stable 4.7 (juin 2026) et la 4.8 qui arrive.
>
> **Godot 4.7 (stable)**
>
> - AreaLight3D permet des lumières rectangulaires en temps réel, par exemple pour des écrans lumineux ou des fenêtres, sans passer par des matériaux émissifs et la GI. ([AlternativeTo](https://alternativeto.net/news/2026/6/godot-4-7-adds-arealight3d-asset-store-overhaul-gabe-support-and-hdr-output/))
> - La sortie HDR est prise en charge en 2D et en 3D sur Windows, macOS, iOS, visionOS et Linux (Wayland uniquement). ([Phoronix](https://www.phoronix.com/news/Godot-4.7-Released))
> - Le nouvel Asset Store intégré à l'éditeur remplace l'Asset Library. ([AlternativeTo](https://alternativeto.net/news/2026/6/godot-4-7-adds-arealight3d-asset-store-overhaul-gabe-support-and-hdr-output/))
> - GABE, l'environnement de build Android, est stable : on peut exporter et publier un jeu directement depuis un appareil Android. Cela ouvre la création de jeux sur mobile ou casque XR. ([AlternativeTo](https://alternativeto.net/news/2026/6/godot-4-7-adds-arealight3d-asset-store-overhaul-gabe-support-and-hdr-output/))
> - Les aperçus de shaders sont intégrés au code, et les nœuds Control ont des propriétés de décalage de transformation pour animer l'interface sans casser les layouts. ([AlternativeTo](https://alternativeto.net/news/2026/6/godot-4-7-adds-arealight3d-asset-store-overhaul-gabe-support-and-hdr-output/))
>
> **Godot 4.8 (en bêta, fonctionnalités gelées)**
>
> - Trail3D est un nœud de traînées visuelles. ([Godot Engine](https://godotengine.org/article/dev-snapshot-godot-4-8-dev-4/#export-automate-android--java-sdk-setup))
> - Le renommage de symboles arrive dans l'éditeur de code. ([Godot Engine](https://godotengine.org/article/dev-snapshot-godot-4-8-dev-7/))
> - AccessKit est étendu à iOS et Android pour l'accessibilité. ([Godot Engine](https://godotengine.org/article/dev-snapshot-godot-4-8-dev-7/))
>
> Côté plateformes, un exemple officiel Microsoft permet d'intégrer GDK et PlayFab pour développer pour Xbox, avec le support de Godot .NET. ([Microsoft](https://developer.microsoft.com/en-us/games/articles/2026/07/xbox-godot-sample-v0-2-0/))
>
> Mon dernier résultat sur la 4.8 date de la phase bêta. Je n'ai pas confirmé sa sortie finale, donc il vaut mieux vérifier sur godotengine.org.

### 4.4. Analyse et comparaison des réponses

Après avoir analysé les deux réponses, nous constatons directement des différences dans les informations et les sources présentées par les deux LLM.

Bien que les deux LLM nous présentent des réponses intéressantes qui nous permettent de découvrir plusieurs fonctionnalités récentes de Godot, on peut constater que ChatGPT se concentre principalement sur les nouveautés de Godot 4.8, tandis que Claude présente également celles de la version 4.7.

La différence la plus importante concerne la dernière version stable du moteur. En effet, ChatGPT affirme que Godot 4.8 est sorti le 10 décembre 2026, alors que Claude, malgré le fait qu'il ait été interrogé un jours plus tard (le 13 décembre 2026), présente encore cette version comme étant en bêta. En consultant les [archives officielles de Godot](https://godotengine.org/download/archive/), nous pouvons confirmer que ChatGPT avait raison sur ce point et que les informations de Claude n'étaient pas tout à fait à jour. Dans les communiqués officiels, la version 4.8 est bien indiquée comme étant stable. Il faut toutefois noter que Claude reconnaît ne pas avoir confirmé la sortie de cette version et nous invite à vérifier ses informations sur le site officiel de Godot, ce qui est un point positif.

ChatGPT répond également plus directement à notre question en expliquant l'impact des nouvelles fonctionnalités sur les méthodes de développement. Claude, de son côté, présente davantage de fonctionnalités différentes, mais explique moins leur impact.

Les deux réponses donnent une bonne vue d'ensemble, surtout si l'on considère que nous avons demandé des réponses courtes. Cependant, on remarque qu'elles ne suffisent pas pour approfondir le sujet. Les [notes de publication de Godot 4.8](https://godotengine.org/releases/4.8/) permettent d'obtenir des informations plus détaillées et proviennent directement du site officiel des développeurs du moteur, ce qui en fait une source primaire et fiable.

### 4.5. Audit des citations

Afin de vérifier la fiabilité des informations obtenues, nous avons consulté les sources citées par les deux LLM.

> [!INFO]- Sources de ChatGPT (2 sources)
>
> | Source | Résultat de la vérification |
> |---|---|
> | [Blog officiel de Godot](https://godotengine.org/blog/release/) | Confirme la sortie de Godot 4.8 le 10 décembre 2026. |
> | [Notes de publication de Godot 4.8](https://godotengine.org/releases/4.8/) | Confirment les six fonctionnalités présentées par ChatGPT, y compris le caractère expérimental du renommage des symboles. |

> [!INFO]- Sources de Claude (5 sources)
>
> | Source | Résultat de la vérification |
> |---|---|
> | [AlternativeTo](https://alternativeto.net/news/2026/6/godot-4-7-adds-arealight3d-asset-store-overhaul-gabe-support-and-hdr-output/) | Confirme les nouveautés présentées concernant Godot 4.7. |
> | [Phoronix](https://www.phoronix.com/news/Godot-4.7-Released) | Confirme les informations concernant le support du HDR. |
> | [Godot 4.8 dev 4](https://godotengine.org/article/dev-snapshot-godot-4-8-dev-4/#export-automate-android--java-sdk-setup) | Confirme l'existence de Trail3D, mais le lien redirige vers une autre section de l'article. |
> | [Godot 4.8 dev 7](https://godotengine.org/article/dev-snapshot-godot-4-8-dev-7/) | Confirme le renommage des symboles et l'intégration d'AccessKit sur iOS et Android. Cependant, l'article date du 29 septembre 2026, avant la sortie officielle de Godot 4.8. |
> | [Microsoft](https://developer.microsoft.com/en-us/games/articles/2026/07/xbox-godot-sample-v0-2-0/) | Confirme l'intégration de GDK, PlayFab et le support de C#. Cependant, l'article concerne le développement pour Xbox sur PC et non directement pour les consoles Xbox. |

#### Conclusion de l'audit

Les informations fournies par ChatGPT correspondent en général aux sources citées. Claude présente également des informations majoritairement correctes et s'appuie sur un plus grand nombre de sources. Cependant, on remarque que certaines de ses sources ne sont plus suffisamment récentes et que son affirmation concernant Xbox manque de précision.

Cet audit montre qu'une source peut être fiable sans nécessairement être à jour. Il est donc important de vérifier non seulement le contenu des sources, mais aussi leur date de publication, afin de s'assurer que les informations sont toujours d'actualité et qu'elles ne sont pas devenues désuètes à la suite de nouvelles mises à jour.

---

## 5. Adoption de Godot dans l'industrie

### 5.1. Prompt

Voici le quatrième prompt envoyé au modèle :

> [!INFO]
> **Sois bref, Quelle est la tendance actuelle de l'adoption de Godot dans l'industrie du jeu vidéo ? Existe-t-il des statistiques fiables sur son utilisation ?**

### 5.2. Réponse de ChatGPT

Voici la réponse générée par ChatGPT :

> [!INFO]- Réponse
> En décembre 2026, **l’adoption de Godot est en forte croissance**, particulièrement auprès des développeurs indépendants. Son caractère open source, sa gratuité et sa légèreté favorisent son adoption, notamment depuis la controverse sur la tarification de Unity en 2023. ([Game Developer](https://www.gamedeveloper.com/programming/godot-adoption-is-rising-what-are-devs-enjoying-about-the-engine-))
>
> **Statistiques récentes**
>
> - **GDC (novembre 2026)** : 11 % des répondants travaillent dans des studios indépendants utilisant Godot, contre 7 % précédemment. ([GDC](https://gdconf.com/state-of-the-game-industry-november-2026/))
> - **SteamDB** : le nombre de jeux développés avec Godot et publiés sur Steam augmente considérablement. ([SteamDB](https://steamdb.info/stats/releases/?tech=Engine.Godot))
>
> | Année | Nombre de jeux |
> |---|---:|
> | 2022 | 324 |
> | 2023 | 378 |
> | 2024 | 832 |
> | 2025 | 1388 |
> | 2026 | 1920 |
>
> *Données du graphique généré par ChatGPT.*
>
> - **Godot Engine (mai 2026)** : environ deux millions de téléchargements par version stable. ([Godot Engine](https://godotengine.org/article/godot-growth-stats-2026/))
>
> **Fiabilité des données**
>
> Ces sources constituent des indicateurs crédibles, mais restent imparfaites. Les sondages reposent sur des échantillons, SteamDB se limite à Steam et Godot ne dispose pas de télémétrie intégrée permettant de mesurer précisément son nombre d’utilisateurs.
>
> **Conclusion** : Godot gagne rapidement en popularité, mais demeure minoritaire face à Unity et Unreal Engine, particulièrement dans les grands studios.

### 5.3. Réponse de Claude

Voici la réponse générée par Claude :

> [!INFO]- Réponse
> **Tendance : forte croissance, surtout chez les petits studios indépendants.**
>
> - Le nombre de jeux Godot sortis sur Steam est passé d'environ 375 en 2023 à 819 en 2024, puis 1 229 en 2025 (via SteamDB). Un autre rapport donne des chiffres un peu plus élevés, 1 380 pour 2025, et plus de 900 jeux sortis à la mi-2026. Les données SteamDB sont approximatives et varient selon leur algorithme. ([Inkl](https://www.inkl.com/news/steam-stats-for-slay-the-spire-2-s-engine-godot-show-strong-signs-of-exponential-growth), [Perforce](https://www.perforce.com/p/resources/p4/state-of-real-time-workflows))
> - Lors de la GMTK Game Jam 2026, Godot a été le moteur le plus utilisé, avec 47 % des 10 511 jeux. Il a aussi été utilisé par 25 % des participants à la Global Game Jam 2026. ([Pocket Gamer](https://www.pocketgamer.biz/w4-games-hopes-to-capitalise-on-godot-growth-with-18m-investment/), [Perforce](https://www.perforce.com/p/resources/p4/state-of-real-time-workflows))
> - Selon l'enquête GDC 2026 (plus de 2 300 professionnels), Unreal est le moteur principal de 42 % des répondants, Unity de 30 %, et Godot a gagné du terrain auprès des nouveaux studios indépendants (11 %), mais beaucoup moins auprès des studios établis. ([GDC](https://gdconf.com/article/gdc-2026-state-of-the-game-industry-reveals-impact-of-layoffs-generative-ai-and-more/))
> - Côté vitrine, Slay the Spire 2 a été entièrement développé avec Godot, MegaCrit ayant quitté Unity après la polémique sur les frais de licence. ([Perforce](https://www.perforce.com/p/resources/p4/state-of-real-time-workflows))
>
> **Fiabilité des statistiques**
>
> - Les mesures les plus solides viennent de SteamDB, des game jams et de l'enquête GDC.
> - Le rapport de croissance de la fondation Godot lui-même reconnaît que sa mesure est approximative : environ 3 millions d'installations cumulées sur Steam et Google Play en février 2026, doublons de téléchargement compris. ([Pocket Gamer](https://www.pocketgamer.biz/w4-games-hopes-to-capitalise-on-godot-growth-with-18m-investment/))
> - Aucune source ne couvre tout le secteur, y compris les studios qui ne publient pas sur Steam. Les gros studios AA et AAA restent peu mesurés.


### 5.4. Analyse et comparaison des réponses

Les deux LLM arrivent à la même conclusion concernant l'adoption de Godot dans l'industrie du jeu vidéo. Selon leurs réponses, Godot gagne en popularité, principalement auprès des développeurs indépendants, mais il reste moins utilisé que Unity et Unreal Engine, surtout chez les studios déjà établis.

Cependant, on remarque des différences dans les statistiques que les deux LLM nous présentent, notamment concernant le nombre de jeux publiés sur Steam.

En consultant directement [SteamDB](https://steamdb.info/stats/releases/?tech=Engine.Godot) le 13 décembre 2026, le jour même où nous avons posé le prompt à Claude et un jour après l'avoir posé à ChatGPT, nous obtenons les résultats suivants :

| Année | ChatGPT | Claude | SteamDB |
|---|---:|---:|---:|
| 2022 | 324 | - | 324 |
| 2023 | 378 | 375 | 378 |
| 2024 | 832 | 819 | 833 |
| 2025 | 1388 | 1229 ou 1380 | 1388 |
| 2026 | 1920 | Plus de 900 à la mi-année | 1921 |

On constate donc que les chiffres présentés par ChatGPT sont plus proches des données actuelles de SteamDB que ceux présentés par Claude. Ces différences pourraient s'expliquer par les dates de collecte des données ou par d'autres raisons liées aux algorithmes utilisés par les LLM.

Encore une fois, Claude présente cependant une plus grande variété de statistiques en abordant les game jams et en donnant un exemple concret de jeu développé avec Godot, Slay the Spire 2.

Les deux LLM répondent bien à notre question. Il faut cependant faire attention à ne pas confondre le nombre de jeux publiés, le nombre de téléchargements du moteur et le nombre réel de développeurs qui l'utilisent. Nous verrons dans l'audit ci-dessous certaines limites liées à l'utilisation des LLM, puisqu'elles peuvent avoir un impact important sur les travaux qu'ils nous aident à réaliser.

L'article [Godot usage and engine growth](https://godotengine.org/article/godot-growth-stats-2026/), publié sur le site officiel de Godot, aide à mieux comprendre le sujet, la manière dont ces statistiques sont obtenues ainsi que leurs limites.

### 5.5. Audit des citations

Afin de vérifier la fiabilité des statistiques présentées par les deux LLM, nous avons consulté les sources citées dans leurs réponses.

> [!INFO]- Sources de ChatGPT (4 sources)
>
> | Source | Résultat de la vérification |
> |---|---|
> | [Game Developer](https://www.gamedeveloper.com/programming/godot-adoption-is-rising-what-are-devs-enjoying-about-the-engine-) | Confirme la croissance de Godot depuis la controverse concernant la tarification de Unity en 2023, ainsi que l'intérêt des développeurs pour la légèreté du moteur. |
> | [GDC - Novembre 2026](https://gdconf.com/state-of-the-game-industry-november-2026/) | Confirme les statistiques de 11 % contre 7 % précédemment. Ces chiffres concernent les répondants travaillant dans des studios indépendants utilisant Godot et non l'ensemble de l'industrie. |
> | [SteamDB](https://steamdb.info/stats/releases/?tech=Engine.Godot) | Confirme la croissance du nombre de jeux développés avec Godot et publiés sur Steam. On remarque de légères différences avec les chiffres présentés par ChatGPT. |
> | [Godot Engine](https://godotengine.org/article/godot-growth-stats-2026/) | Confirme les quelque deux millions de téléchargements par version ainsi que l'absence de télémétrie intégrée au moteur. Il ne s'agit toutefois pas de deux millions d'utilisateurs uniques. |

> [!INFO]- Sources de Claude (4 sources)
>
> | Source | Résultat de la vérification |
> |---|---|
> | [Inkl](https://www.inkl.com/news/steam-stats-for-slay-the-spire-2-s-engine-godot-show-strong-signs-of-exponential-growth) | Confirme les statistiques de 375 jeux en 2023, 819 en 2024 et 1229 en 2025. Il s'agit toutefois de données antérieures à celles actuellement disponibles sur SteamDB. |
> | [Perforce](https://www.perforce.com/p/resources/p4/state-of-real-time-workflows) | Confirme les 1380 jeux publiés en 2025, le dépassement des 900 jeux à la mi-2026, les 25 % de participants à la Global Game Jam 2026 ainsi que l'utilisation de Godot pour Slay the Spire 2. |
> | [Pocket Gamer](https://www.pocketgamer.biz/w4-games-hopes-to-capitalise-on-godot-growth-with-18m-investment/) | Confirme les statistiques concernant la GMTK Game Jam 2026. L'article mentionne également les trois millions d'installations sur Steam et Google Play, mais ne précise pas ce qu'il entend par « doublons ». |
> | [GDC - Rapport 2026](https://gdconf.com/article/gdc-2026-state-of-the-game-industry-reveals-impact-of-layoffs-generative-ai-and-more/) | Confirme les statistiques présentées par Claude concernant Unreal Engine, Unity et Godot. Cependant, ChatGPT utilise un rapport plus récent, publié en novembre 2026. |

#### Conclusion de l'audit

Les deux LLM présentent des informations généralement fidèles aux sources citées, mais encore une fois, ChatGPT s'appuie sur des statistiques plus récentes, tandis que Claude présente une plus grande variété de données.

Nous remarquons cependant un manque de précision concernant les trois millions d'installations mentionnées par Claude. En effet, l'article de Pocket Gamer indique que les doublons sont compris dans ces statistiques, ce qui confirme ce que Claude a dit, mais pose un autre problème : l'article ne précise pas ce qu'il entend par « doublons ».

En consultant la publication officielle de Godot, nous retrouvons plus de précisions sur les différentes méthodes de comptage. Par exemple, Steam comptabilise les installations par utilisateurs uniques, de même que Google Play, tandis que sur GitHub, c'est le nombre total de téléchargements, doublons compris, qui est comptabilisé. Il ne s'agit donc pas vraiment d'une information incorrecte, mais plutôt d'une information qui peut être mal interprétée ou mal comprise.

> [!INFO]
> La leçon qu'on retient de cet audit et de tous les autres audits est que les LLM sont des outils qui facilitent nos recherches, mais qu'ils peuvent se tromper. Il est donc très important de toujours valider et vérifier les sources, d'approfondir nos recherches et de ne pas se limiter à ce que nous disent les LLM.

---

## 6. Analyse globale et comparaison méthodologique

Les réponses obtenues à l'aide du LLM sont suffisamment développées pour donner une bonne vue d'ensemble de Godot Engine et de ses principales caractéristiques.

Cependant, pour obtenir des informations plus précises, détaillées et fiables, il serait préférable d'effectuer des recherches supplémentaires sur Google, en privilégiant notamment la documentation officielle de Godot Engine.

### 6.1. Comparaison entre les deux LLM

En comparant les réponses de ChatGPT et de Claude, nous remarquons que les deux LLM ne présentent pas nécessairement les mêmes informations et ne se basent pas toujours sur les mêmes sources et le même *nombre* de sources, même lorsqu'on leur pose exactement la même question.

En fait, dans les réponses aux prompts 3 et 4 par exemple, ChatGPT présente des informations plus récentes et répond plus directement à la question, tandis que Claude présente une plus grande variété d'informations et de sources.

Il serait donc préférable d'utiliser les points forts des deux LLM et de les combiner avec d'autres méthodes de recherche.

### 6.2. Comparaison avec une recherche manuelle

| Méthode | Avantages | Inconvénients |
|---|---|---|
| Recherche avec un LLM | Rapide, permet d'obtenir une synthèse et de découvrir plusieurs sources. | Risque d'obtenir des informations désuètes, incorrectes ou mal interprétées. |
| Recherche avec un moteur de recherche | Permet de consulter et de comparer directement plusieurs sources. | Demande plus de temps pour trouver et analyser les informations pertinentes. |
| Consultation de la documentation officielle | Informations détaillées provenant directement des développeurs de la technologie. | Demande davantage de lecture et nécessite parfois certaines connaissances techniques. |
| YouTube et réseaux sociaux | Permettent de découvrir des exemples concrets, des tutoriels et de suivre les nouveautés ainsi que les discussions de la communauté. | La fiabilité des informations varie selon les auteurs et certains contenus peuvent être désuets. |

### 6.3. Notre approche

Selon nous, la meilleure approche serait de combiner ces différentes méthodes de recherche. Les LLM permettent de découvrir rapidement un sujet et d'orienter ses recherches, alors que la recherche manuelle permet de vérifier les informations obtenues et d'approfondir ses connaissances. 

Les LLM sont un bon point de départ, mais ils ne devraient pas remplacer une recherche documentaire.

---

## 7. Source pivot

Nous avons choisi la [documentation officielle de Godot](https://docs.godotengine.org/en/stable/) comme source pivot pour notre projet.

En fait, elle présente le fonctionnement du moteur, son architecture, ses fonctionnalités et les langages de programmation supportés. Elle nous permet d'approfondir les informations obtenues auprès des LLM en nous basant sur une source officielle et fiable. Il s'agit, selon nous, de la meilleure source sur laquelle se baser, surtout en raison de sa fiabilité et de la variété des informations qu'elle contient concernant Godot.

Pour suivre les nouveautés du moteur, nous pouvons aussi consulter les [communiqués officiels de Godot](https://godotengine.org/blog/release/).

---

## 8. Plan de recherche

Pour notre projet, nous allons aborder les sujets suivants :

- L'architecture de Godot : les nœuds, les scènes, l'arbre de scènes et les signaux.
- Les langages de programmation, principalement GDScript.
- L'interface de développement et la gestion des ressources.
- Le développement de jeux en 2D et en 3D, notamment la physique, les collisions et les animations.
- L'exportation et le déploiement multiplateforme.
- Les avantages et les limitations de Godot par rapport aux moteurs concurrents.

Notre objectif est de présenter les concepts fondamentaux du moteur à des personnes qui ont déjà des bases en programmation, mais peu ou pas de connaissances en développement de jeux vidéo. En fait, nous pensons que Godot offre un grand potentiel pour quelqu'un qui souhaite s'initier au développement de jeux vidéo.

Nous allons nous concentrer sur le développement en 2D pour la partie pratique du projet, sans trop approfondir les concepts avancés de la programmation ou du développement en 3D.

---

## 9. Sources retenues pour les notes de cours

* **[Documentation officielle de Godot Engine](https://docs.godotengine.org/en/stable/)** — Référence technique principale sur les fonctionnalités du moteur, ses outils, ses langages et ses options d'exportation.
* **[Mémoire de bachelor — Université de Tampere (p. 29)](https://trepo.tuni.fi/bitstream/handle/10024/227088/JarvenpaaSampo.pdf?sequence=2#page=29)** — Travail universitaire comparant Godot, Unity et Unreal Engine sur le plan technique et fonctionnel.
* **[Mémoire universitaire — Brno University of Technology (p. 13)](https://dspace.vut.cz/server/api/core/bitstreams/63d461b4-2cd1-495f-86e6-3d164671622e/content?utm_source=chatgpt.com#page=13)** — Travail académique complémentaire analysant les avantages et les limitations de Godot face aux autres moteurs de jeu.
* **[Interview sur Automaton Media](https://automaton-media.com/en/interviews/godot-engines-key-figures-answer-a-developers-questions-about-everything-from-console-porting-and-user-support-to-ai-and-the-engines-future/?utm_source=chatgpt.com)** — Article spécialisé apportant un éclairage terrain sur le portage console, le support communautaire et l'évolution du moteur.

Pour élaborer nos notes de cours, nous avons sélectionné plusieurs sources documentaires et pédagogiques, chacune apportant une contribution spécifique aux informations présentées. La documentation officielle de Godot Engine constitue notre principale source de référence, puisqu'elle fournit des explications détaillées sur les fonctionnalités du moteur, ses outils, ses langages de programmation et ses différentes options d'exportation. Nous avons également consulté des travaux de recherche universitaires de niveau baccalauréat afin d'approfondir certains aspects techniques et de mieux comprendre les avantages et les limitations de Godot par rapport aux autres moteurs de jeu, notamment Unity et Unreal Engine. Enfin, un article spécialisé a été retenu pour apporter un point de vue complémentaire sur l'utilisation et l'évolution du moteur. L'ensemble de ces sources a été choisi pour leur pertinence, leur fiabilité et leur complémentarité, afin de produire des notes de cours claires, précises et adaptées au niveau attendu.

---

## 10. Sources réseaux sociaux / YouTube

> [!INFO]-Une Chaîne sur Godot
> https://www.youtube.com/channel/UCxboW7x0jZqFdvMdCFKTMsQ
>
> Dans cette chaîne, on apprend comment fonctionne Godot de façon claire et concrète. Au lieu de juste expliquer la théorie, les vidéos montrent directement l'éditeur et construisent un vrai projet étape par étape, ce qui aide à comprendre comment on crée un jeu. Ce que j'ai trouvé intéressant, c'est que la chaîne ne s'adresse pas seulement aux experts : elle est recommandée aux débutants, et il y a même un tutoriel interactif gratuit pour apprendre le GDScript, le langage de Godot. Les explications sont simples, même si le sujet peut sembler compliqué. On voit du code, des manipulations réelles et des projets complets, donc la théorie devient plus vivante. En gros, cette chaîne nous a surtout aidées à voir comment Godot s'utilise en vrai, et elle complète bien les cours plus théoriques

> [!INFO]- Reddit et Discord de Godot
> [Reddit de Godot](https://www.reddit.com/r/godot/)
> [Serveur Discord de Godot](https://discord.com/servers/godot-engine-1235157165589794909)
>
> Sur Reddit et sur le serveur Discord de Godot, nous pouvons nous rapprocher un peu plus de la réalité du développement avec Godot. Nous y retrouvons des exemples de projets réalisés par des membres de la communauté, leurs avis positifs et négatifs, des solutions aux problèmes rencontrés, des informations sur les mises à jour ainsi que des échanges constructifs sur les méthodes de développement utilisées avec Godot.
>
> Ces deux plateformes sont également de très bons endroits pour obtenir de l'aide. Si d'autres personnes ont déjà rencontré les mêmes problèmes que nous et demandé de l'aide, nous pouvons parfois trouver rapidement des réponses à nos questions.

> [!INFO]- Godot Wild Jam
> [https://godotwildjam.com/](https://godotwildjam.com/)
>
> Godot Wild Jam est un événement communautaire organisé en ligne chaque mois. Les participants ont neuf jours pour développer un jeu avec Godot, seuls ou en équipe, en respectant un thème imposé. Une fois leur jeu terminé, ils le publient sur la plateforme [itch.io](https://itch.io/profile/godot-wild-jam), où les autres participants peuvent le tester, l'évaluer et donner leur avis.
>
> Ce que nous trouvons intéressant avec ce genre d'événement, c'est qu'il nous permet de découvrir ce que d'autres développeurs sont capables de réaliser avec Godot en si peu de temps. Nous pouvons tester leurs jeux, découvrir différentes mécaniques de jeu et nous inspirer de leurs idées pour nos propres projets. Ça pourrait aussi être intéressant de participer nous-mêmes à ce genre d'événement une fois que nous aurons acquis les bases du développement avec Godot.

## 11. Synthèse

Cette veille technologique nous a permis de mieux comprendre Godot Engine, ses avantages, ses limitations, son évolution ainsi que sa place dans l'industrie du jeu vidéo.

En comparant les réponses de ChatGPT et de Claude, nous avons également constaté que les LLM sont de très bons outils pour commencer une recherche, mais qu'il ne faut pas se limiter aux informations qu'ils nous donnent. Il est important de consulter les sources directement et de vérifier si les informations sont toujours d'actualité.

Nous avons aussi découvert plusieurs ressources qui pourront nous accompagner dans notre apprentissage de Godot, que ce soit la documentation officielle ou les différentes communautés en ligne.

Cette veille nous a donc permis d'établir une bonne base pour la rédaction de nos notes de cours, la préparation de notre atelier et notre introduction au développement de jeux vidéo.