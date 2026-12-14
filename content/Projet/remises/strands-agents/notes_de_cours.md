+++
title = "Notes de cours"
weight = 2
+++

> [!note] Version de suivi
> Voici le plan des notes de cours. La rédaction complète (environ 3 800 mots) suivra.

## Plan

| # | Section | Contenu prévu | Mots |
|---|---|---|---|
| 1 | **Du chatbot à l'agent** | La différence entre un LLM qui répond et un agent qui agit. Ce qu'on appelle un « outil » (*tool*). Pourquoi les agents sont le sujet dominant de 2025-2026. | 350 |
| 2 | **Strands Agents dans l'écosystème** | L'origine (AWS, mai 2025), la version 1.0 (juillet 2025), Strands Harness (septembre 2026). La licence Apache 2.0. Les alternatives : LangGraph, CrewAI, OpenAI Agents SDK. | 350 |
| 3 | **La boucle de l'agent** | Le cycle : le modèle raisonne, demande un outil, le SDK l'exécute, le résultat revient dans l'historique, et on recommence jusqu'à la réponse finale. Schéma de la boucle. | 450 |
| 4 | **L'approche pilotée par le modèle** | Comparer un *workflow* codé à la main (le programmeur décide des étapes) et un agent (le modèle décide). Les avantages, les risques et quand choisir chaque approche. | 350 |
| 5 | **Les outils** | Le décorateur `@tool`. Comment la docstring et les annotations de type deviennent le schéma JSON que lit le LLM. L'appel d'outils (*tool calling*). Les outils fournis (`http_request`, `file_editor`, `shell`…). | 450 |
| 6 | **Les fournisseurs de modèles** | Amazon Bedrock par défaut, mais aussi Ollama, Anthropic, OpenAI, etc. Les LLM locaux : avantages (gratuit, confidentiel) et limites (taille, qualité de l'appel d'outils). | 350 |
| 7 | **MCP (Model Context Protocol)** | Le standard ouvert pour brancher des outils externes à un agent. Le client MCP de Strands. Les transports stdio et HTTP. | 400 |
| 8 | **Les systèmes multi-agents** | Les patrons de Strands : *Agents as Tools*, *Workflow*, *Graph*, *Swarm*, et le protocole A2A entre agents de plateformes différentes. | 450 |
| 9 | **Strands Harness** | Ce qu'est un *harness* : un agent complet (boucle, outils, gestion du contexte, sessions) prêt à l'emploi. La différence avec le SDK. | 250 |
| 10 | **Limites et sécurité** | Le coût en jetons, les hallucinations, les boucles infinies, l'injection de prompt, le danger des outils comme `shell`. Le principe du moindre privilège appliqué aux agents. | 300 |
| 11 | **Conclusion et sources** | Résumé et corpus repris de la veille | 100 |
| | | **Total estimé** | **≈ 3 800** |

## Objectifs d'apprentissage

À la fin de ces notes, l'étudiant pourra :

- expliquer ce qui distingue un agent IA d'un simple appel à un LLM ;
- décrire la boucle de l'agent et le rôle de chaque étape ;
- créer un outil avec `@tool` et expliquer comment le modèle sait s'en servir ;
- expliquer le rôle de MCP et brancher un serveur MCP à un agent ;
- choisir un patron multi-agent selon un besoin ;
- nommer les principaux risques d'un agent et les moyens de les limiter.

## Sources

Voir le corpus de la [veille technologique](../veille_techno/).
