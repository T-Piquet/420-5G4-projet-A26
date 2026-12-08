+++
title = "Veille technologique"
weight = 1
+++

## Premiers prompts

J'ai interrogé deux LLM avec accès web le 29 novembre 2026, avec le même prompt :

- **ChatGPT**, modèle **GPT-6.2**, mode **Medium**, recherche web activée automatiquement (la réponse contient des sources).
- **Claude** (claude.ai), modèle **Opus 5.5**, effort **moyen**, recherche web.

Mon prompt :

> c'est quoi n8n et à quoi ça sert pour automatiser avec un LLM, ses forces et ses limites, les alternatives, et les sources. je veux aussi dans quel secteur il est le plus utilisé. Par exemple, je veux que tu me montres dans les entreprises est-ce que le fait d'automatiser une tâche pour un montant X, etc. par un développeur, etc., est-ce que cette nouvelle technologie a permis à des entreprises d'éliminer certains postes pour automatiser des tâches récurrentes et devenir plus performantes, plus productives et aussi tout en réduisant leurs coûts des postes, etc. Tu vois ce que je veux dire ou pas ? Je veux aussi c'est quel avantage que ça a donné à nous, aux développeurs et au secteur du travail en général. Il faut aussi montrer comment ça a fait son essor, comment ça a été développé, comment ils sont venus avec cette technologie, etc. Et aussi c'est quoi les bienfaits de l'utiliser ? Et est-ce qu'il y a certains cas d'utilisation qui sont des failles en utilisant n8n ?

**Réponse de GPT-6.2 :** très longue et très visuelle. Elle couvre la définition et le fonctionnement (workflows, nœuds, rôle du LLM), l'histoire et le financement (2019, Jan Oberhauser, SAP en 2026), les secteurs (données TrustRadius), quatre études de cas (Koralplay, Huel, Delivery Hero, TUP), l'emploi (Klarna, une étude scientifique, l'OIT, METR), un calculateur de rentabilité, les forces, les failles de sécurité (CVE), les prix, les alternatives et une bibliographie.

**Réponse de Claude :** beaucoup plus courte. Elle avertit dès le début que les chiffres viennent surtout de n8n lui-même ou de ses concurrents. Elle touche aux mêmes grands thèmes (définition, origine, forces, limites, failles, alternatives, emploi), mais sans aller en profondeur.

## Discussion

**Quelle réponse je préfère ?** GPT. Il est plus complet, il donne plus de détails, il explique mieux et il a vraiment fait une cartographie de n8n. Claude est beaucoup plus direct, mais il ne rentre pas dans les détails.

**Est-ce que c'est complet ?** Non, même pour GPT. Il n'y a aucune donnée indépendante sur les emplois supprimés ou sur les coûts liés à n8n (GPT le dit lui-même). Presque toutes les études de cas sont publiées par n8n. Certains chiffres sont périmés, et quelques sources citées étaient difficiles à retrouver.

**LLM ou moteur de recherche ?** Je préfère le LLM. Google me redonne toujours des liens, et c'est à moi d'aller tout trouver seul. Avec un bon prompt, un LLM me donne un portrait complet beaucoup plus vite. D'ailleurs, Google lui-même affiche maintenant sa propre réponse IA en haut des résultats. Mais l'audit montre qu'il faut quand même vérifier ce que le LLM dit.

## Audit des citations

**Méthode :** j'ai vérifié une quarantaine d'affirmations des deux réponses. Pour chacune, on va sur la source (site officiel, article, base de données NIST) et on cherche l'information avec Ctrl+F. Pour aller plus vite, je me suis fait aider par un assistant IA pour ouvrir les pages et comparer, puis j'ai validé les résultats.

Les exemples les plus importants :

| Affirmation | Modèle | Ce que dit la source | Verdict |
|---|---|---|---|
| L'Associated Press rapporte que Klarna avait encore besoin d'humains pour les cas de vol d'identité | GPT | Pas dans la dépêche Reuters, mais bien dans un [article de l'AP du 7 sept. 2025](https://apnews.com/article/artificial-intelligence-chatbot-customer-service-call-center-ca87ae77d7c6797ebb2628bd1b532929) : « complicated issues related to identity theft » | Vrai |
| La licence permet de créer des nœuds pour n8n | GPT | La [FAQ actuelle](https://docs.n8n.io/n8n-community-license/community-license/license-faq.md) n'en parle plus, mais l'[ancienne page de licence](http://web.archive.org/web/20250517220724/https://docs.n8n.io/sustainable-use-license/) disait : « Creating an n8n node for your product » | Vrai (page modifiée depuis) |
| Le dépôt GitHub a été créé le 23 juin 2019 | GPT | L'[API GitHub](https://api.github.com/repos/n8n-io/n8n) dit que le dépôt a été créé le 22 juin, mais le premier commit date du 23 juin 2019 | Nuancé |
| Plus de 75 % des workflows utilisent un LLM (GPT) / 75 % des clients utilisent l'IA (Claude) | les deux | Deux statistiques différentes, toutes les deux vraies : [Highland Europe](https://www.highlandeurope.com/n8n-raises-e55-million-from-highland-europe-to-transform-workflow) (workflows) et [TechCrunch](https://techcrunch.com/2025/03/24/fair-code-pioneer-n8n-raises-60m-for-ai-powered-workflow-automation) (clients) | Vrai pour les deux |
| Aucune statistique fiable par secteur, plus de la moitié des utilisateurs aux États-Unis | Claude | [TrustRadius](https://www.trustradius.com/products/n8n) donne des stats par secteur ; les États-Unis = 38,5 % des installations, et le plus haut chiffre trouvé ailleurs est 47,4 % ([6sense](https://6sense.com/tech/workflow-automation/n8n-market-share)) | Faux |
| 12 412 installations, 21,4 % en services professionnels | GPT | [TrustRadius](https://www.trustradius.com/products/n8n) affiche aujourd'hui 13 807 installations et 20,7 % ; les chiffres de GPT viennent sûrement d'une ancienne version de la page | Périmé |
| Environ 1 500 intégrations contre 9 000 chez Zapier | Claude | C'est bien ce que dit une [page de Zapier du 2 mars 2026](https://zapier.com/blog/n8n-integrations/) ; une autre page de Zapier dit maintenant ~2 000, et n8n annonce [2 000+ intégrations](https://n8n.io/integrations/) | Vrai selon Zapier (source concurrente) |
| JavaScript et Python « pleinement » pris en charge | Claude | La [doc du nœud Code](https://docs.n8n.io/build/code-in-n8n/using-the-code-node.md) : en auto-hébergement, Python peut importer des bibliothèques, mais il n'a pas accès à toutes les fonctions de n8n | Nuancé |

**Conclusion de l'audit :** la majorité des affirmations est vraie, mais les deux modèles enlèvent souvent les nuances. Claude a affirmé des choses fausses sur les utilisateurs par pays. Les deux donnent des chiffres datés sans le dire, et beaucoup de chiffres viennent du site de n8n lui-même (des études de cas commerciales que personne n'a vérifiées). J'ai aussi appris que la vérification elle-même peut se tromper : au premier essai, j'ai cru que trois affirmations étaient fausses, mais en cherchant plus loin (une autre agence de presse, une ancienne version de la page de licence, une autre page de Zapier), les IA avaient raison.

## Comparaison méthodologique

J'ai fait la même recherche sur Google :

- Les premiers résultats sont deux annonces payées par n8n.
- Google affiche son propre aperçu généré par l'IA, qui cite Reddit, Wikipédia et Docker Hub, des sources moins fiables que la documentation.
- On trouve aussi du contenu commercial, comme N8N Central, qui vend des automatisations.
- Le nombre d'intégrations change selon la source : « 400+ » (GitHub), « 400–500+ » (aperçu IA de Google), « 500+ » (accueil de n8n), « ~1 500 » (Claude), « 2 000+ » (page des intégrations). Chacun compte différemment.
- La page de connexion de n8n Cloud dit « Free and open », alors que la documentation dit « fair-code » et que la licence limite la revente. Le marketing simplifie.

Google ne fait pas de synthèse et ne donne aucun chiffre sur l'emploi, mais il mène plus vite aux sources primaires. Le LLM fait la synthèse, mais il faut la vérifier.

## Source pivot

La source pivot est la [documentation officielle de n8n](https://docs.n8n.io/), avec la [FAQ de la licence](https://docs.n8n.io/n8n-community-license/community-license/license-faq.md). C'est elle qui a tranché presque tous les désaccords entre GPT et Claude : ce que la licence permet, les limites de Python, l'approbation humaine avant qu'un agent utilise un outil et le mode file d'attente pour la mise à l'échelle.

## Corpus pour les notes de cours

- [Documentation officielle de n8n](https://docs.n8n.io/) : les nœuds, le nœud AI Agent, l'installation avec Docker.
- [Dépôt GitHub de n8n](https://github.com/n8n-io/n8n) : le code, le README et la licence.
- [FAQ de la licence n8n](https://docs.n8n.io/n8n-community-license/community-license/license-faq.md) : ce qui est permis ou interdit.
- [Self-hosted AI Starter Kit](https://github.com/n8n-io/self-hosted-ai-starter-kit) : n8n, Ollama, Qdrant et PostgreSQL avec Docker, une bonne base pour l'atelier.
- [Documentation d'Ollama](https://docs.ollama.com/) : pour faire rouler un LLM en local.
- [OWASP Top 10 pour les LLM](https://genai.owasp.org/llm-top-10/) : les risques de prompt injection (LLM01) et d'excessive agency (LLM06).
- [Alerte AL26-001 du Centre canadien pour la cybersécurité](https://www.cyber.gc.ca/fr/alertes-avis/al26-001-vulnerabilites-touchant-n8n-cve-2026-21858-cve-2026-21877-cve-2025-68613) : une source gouvernementale sur les failles de n8n.

## Sources pour suivre l'actualité

- [Forum de la communauté n8n](https://community.n8n.io/) : de vrais utilisateurs avec leurs problèmes et leurs solutions. Fiable pour les cas concrets.
- [Releases de n8n sur GitHub](https://github.com/n8n-io/n8n/releases) : les nouveautés et les correctifs de sécurité, version par version. Très fiable.
- Cours de freeCodeCamp sur YouTube : organisme éducatif indépendant, plus neutre.
- [Chaîne YouTube de n8n](https://www.youtube.com/@n8n-io) et [blogue de n8n](https://blog.n8n.io/) : utiles pour les annonces, mais officiels, donc promotionnels.
- [n8n vs X](https://n8n.io/vs/) : n8n se compare lui-même à 29 concurrents, donc à prendre avec prudence.
- [r/n8n sur Reddit](https://www.reddit.com/r/n8n/) : contenu non modéré, à vérifier.
