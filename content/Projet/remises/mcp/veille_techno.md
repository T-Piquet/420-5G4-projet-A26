+++
title = "Veille technologique"
weight = 1
+++

## 1. Premiers prompts et réponses avec un LLM

### Les AI utilisées pour la recherche
---
- **Outil :** Gemini, mode avecd recherche web
- **Modèle :** Gemini 4 Neon, niveau de raisonnement « high »
- **Date :** 2026-12-01
---
- **Outil :** Claude Code v2.1.332 (CLI), mode agent avec recherche web
- **Modèle :** Claude Opus 5.5 (`claude-opus-5-5`)
- **Date :** 2026-12-01
---
Pour faire la recherche sur MCP, j'ai utilisé Claude et Gemini. Je ne savais presque rien sur MCP avant de faire la recherche, tous ce que je savais était que MCP est utile pour connecter mon IA sur une application, par example: Roblox Studio et Blender.

Les deux discussions avec les IA était complets et m'ont appris beaucoup de choses, mais la source la plus légitime vient du site de MCP, puisqu'ils sont les créateurs et les developpeurs de ce protocole, leurs documentation est la meilleure. Pour la plupart des faits, Claude et Gemini sont d'accord, mais leurs ton differe, Claude est plus neutre et sans émotions, tandis que Gemini à un ton plus aggressive où il donne des affirmations qui sont des fois exagérés ou faux comme dans la source G22 où Gemini dit que le sandboxing est exigé, alors que la spec dit seuelement que c'est recommendé. Prendre tous ce que Gemini dit au sérieux peut causer une personne à prendre plus de précaution qui n'est pas toujours la meilleure solution. 

Gemini a aussi genéré un diagramme graphique que j'ai vérifié avec la source des changelogs de MCP. Quelques informations sont un peu exagérés ou incorrects comme les jetons OAuth sur le mauvais lien, mais ce diagramme reste une source d'apprentissage pour une personne qui veut apprendre plus sur MCP visuellement au lieu de lire des paragraphes, tandis que Claude n'a pas genéré de diagramme ce qui devient plus difficile de comprendre les concepts de MCP. Un problème de plus que Gemini a que Claude n'as pas est que Gemini a donné quelques dates incorrectes et a inventé des details au lieu de dire "Je ne sais pas". Gemini citait ses sources avec des noms au lieu d'utiliser des liens, ce qui devient plus difficile de vérifier la validité des liens, tandis que Claude a donné tous les liens qu'il a utilisé et même a precisé si il a lu les articles au complet et s'il n'est pas sûre d'une information.

Les erreurs que Claude a commis sont des omissions (batching, élicitation), un lien mort (C14), une affirmation absente de la source (C17) et une portée élargie (C15). Anthropic est aussi le créateur de MCP, donc Claude peut être biaisais dans ses explications et expliquer ce que Anthropic pense et non la vérité.

Plus voire le réponses complètes cliquez [**ici** {{% icon icon="fa-solid fa-share-from-square" %}}](./echanges_llm.md)

## 2. Audit des citations

- G = Gemini
- C = Claude
- D = Diagramme
- \# = numéro de l'affirmation
|# | Affirmation | Source citée | ce que dit vraiment la source | verdict |
|---| ---| --- | --- | --- |
| G11 | Cloudflare a lancé Code Mode en février 2026, environ 1 000 jetons |Cloudflare| Le lancement de Code Mode à été fait le 26 septembre 2025, Le billet du 20 février 2026 est une suite, Gemini a fusionné les deux sources. | déformé |
| G16 | Trail of Bits : vol de l'historique si un mot comme « password » apparaît |blog.trailofbits.com 2025-04-23| Le vol d'historique est confirmé, mais le déclencheur donné en exemple est « thank you ». « password » n'apparaît pas | détail inventé |
| G24 | « Plus de 10 000 serveurs publics » |Safeguard Security| Introuvable. Le chiffre de 10 000 vient d'Anthropic. En octobre 2026, le registre officiel en listait environ 52 000 (selon une analyse tierce) | source introuvable |
| C14 | CyberArk a nommé le « Full-Schema Poisoning » |cyberark.com| L'URL redirige maintenant vers paloaltonetworks.com/idira (CyberArk a été racheté par Palo Alto Networks). Contenu non lu |  lien mort |
| C17 | OWASP « MCP Top 10 » classe le tool poisoning |OWASP cheat sheet| L'aide-mémoire existe et traite du tool poisoning, mais ne mentionne ni « MCP Top 10 » | Pas dans cette source |
| D13 | Stateless : l'accès aux systèmes externes est « borné par requête via des jetons OAuth 2.1 scopés » |Diagramme de gemini| L'autorisation MCP couvre le lien client ↔ serveur MCP, pas le lien serveur ↔ API externe, et la spec interdit de transmettre le jeton MCP | Pas correcte |

Ce tableau montre comment l'IA peut se tromper et donner des mauvaises sources ou donner des informations déformé et incorrecte.

![Diagramme interactif de Gemini : architecture MCP et failles de sécurité](../diagramme.png)



## 3. Comparaison méthodologique

Les LLMs sont bons pour chercher rapidement des liens d'internet et de rapidement resumer les informations trouvées, mais cette solution n'est pas toujours la meuilleure puisque comme prouvé dans la section #2, les LLMs peuvent faire des erreurs et donner des informations eronnées. Donc il est aussi bon de verifier toutes les sources que les LLMs donnent pour verifier si se sont des sources qui existent réelement ou si la source donne plus d'information que l'IA a donné.

## 4. Source pivot

La source https://modelcontextprotocol.io/ reprend toute l'information en détail et même donne des schèmas pour les gens qui sont plus visuels.

## 5. Corpus pour les notes de cours

- [Spécification MCP 2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28)
Le site officiel et primaire de MCP, ce URL montre les spécification de la dernière version de MCP.
- [Changelog 2026-07-28](https://modelcontextprotocol.io/specification/2026-07-28/changelog)
Le URL du site officiel qui liste exactement tous les changements de la dernière version comparé à la version précedente. J'ai utilisé ce site pour auditer les informations de l'IA.
- [Architecture de MCP](https://modelcontextprotocol.io/docs/2026-07-28/learn/architecture)
Ce URL explique en detail l'hôte, le client, le serveur, les primitifs (tools, ressources, prompts). C'est un bon point de départ pour les étudiants. Ce URL est adapté à la dernière version.
- [Bonnes pratiques de sécurité MCP](https://modelcontextprotocol.io/specification/latest/basic/security_best_practices)
Les règles officiels pour avoir une bonne sécurité, que le bac à sable est recommendé et que les jetons qui passent sont intérdits. Ce URL donne aussi les réponses aux attaques possibles.
- [SDK TypeScript officiel](https://github.com/modelcontextprotocol/typescript-sdk)
La librairie officielle pour construire un serveur, j'utiliserais TypeScript pour construire un serveur MCP de l'atelier.

## 6. Suivre la technologie

Voici quelques sites où on peut suivre le developpement de MCP
- [Blogue officiel MCP](https://blog.modelcontextprotocol.io/)
- [GitHub Discussions de MCP](https://github.com/modelcontextprotocol/modelcontextprotocol/discussions)
- [Discord des contributeurs MCP](https://discord.gg/modelcontextprotocol)
- [Agentic AI Foundation](https://aaif.io/projects/model-context-protocol)
