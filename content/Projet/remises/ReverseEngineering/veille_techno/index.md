+++
title = "Veille technologique"
weight = 1
+++

## Le Reverse Engineering (expliqué par une IA)

Qu'est-ce que c'est le "Reverse Engineering"? C'est la question la plus importante de cet exposé. En me basant sur mes connaissances, j'ai demandé à Claude (Opus 5.5) de répondre à quelques-unes de mes questions sur le Reverse Engineering.

> Je vais te demander des questions sur le reverse engineering. Pour chacune de tes réponses, j'aimerais que tu **cites tes sources.** Il est primordial que ton information soit factuelle alors assure toi d'utiliser les resources disponibles sur internet pour appuyer ta réponse.

### La question : "Qu'est-ce que c'est le "Reverse Engineering" en logiciel?"

Voici la réponse de **Claude**:

> **Définition.** Le reverse engineering en logiciel consiste à analyser un programme qui existe déjà pour comprendre comment il a été construit et comment il fonctionne. En français, les termes « rétro-ingénierie » et « ingénierie inverse » ont été recommandés officiellement par la Commission d'enrichissement de la langue française (France). Leur définition officielle couvre l'ensemble des opérations d'analyse d'un logiciel ou d'un matériel destinées à retrouver le processus de sa conception et de sa fabrication, ainsi que les modalités de son fonctionnement.
>
> **Définition de référence en génie logiciel.** La définition académique classique vient de la taxonomie de Chikofsky et Cross, publiée dans IEEE Software. Elle présente la rétro-ingénierie comme le fait d'identifier les composants d'un logiciel et leurs relations, puis de les représenter à un niveau d'abstraction plus élevé. Selon cette taxonomie, la démarche relève uniquement de l'analyse et n'apporte aucune modification.
>
> **Techniques et outils.** L'analyse se fait souvent sans le code source d'origine. On utilise surtout le désassemblage, la décompilation et le débogage. Le terme désassemblage désigne habituellement le passage du langage machine au langage d'assemblage, alors que la décompilation produit un langage de plus haut niveau. Les outils de référence sont Ghidra, IDA Pro et Binary Ninja pour le désassemblage et la décompilation statique, ainsi que des débogueurs comme x64dbg ou GDB pour l'analyse dynamique.
>
> **Usages principaux.**
> - *Maintenance :* la discipline est née de la maintenance logicielle.
> - *Interopérabilité :* les développeurs s'en servent pour comprendre des formats de fichiers, des protocoles ou des API propriétaires afin de créer des logiciels compatibles.
> - *Sécurité :* les chercheurs analysent des logiciels malveillants pour déterminer ce qu'ils font, leurs failles et les contre-mesures possibles.

## Audit des citations

Claude a cité 8 sources. Vérifions son travail:

| Source                                                                                                            | Verdict                          | Détail                                                                                                                                                                                                                                         |
| ----------------------------------------------------------------------------------------------------------------- | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| [OQLF, _rétro-ingénierie_](https://vitrinelinguistique.oqlf.gouv.qc.ca/fiche-gdt/fiche/26539952/retro-ingenierie) | Fidèle                           | La définition est reprise presque mot pour mot. La page liste bien les deux termes, « rétro-ingénierie » et « ingénierie inverse ». Cette source est recommandée par la Commission d'enrichissement de la langue française (France).           |
| [OQLF, _décompilation_](https://vitrinelinguistique.oqlf.gouv.qc.ca/fiche-gdt/fiche/8384098/decompilation)        | Fidèle                           | La fiche définit le passage du langage machine (ou assembleur) à un langage évolué. Cependant, la page n'a pas été mise à jour depuis 1999.                                                                                                    |
| [Ayi NEDJIMI Consultants](https://ayinedjimi-consultants.fr/glossaire/reverse-engineering)                        | Fiable pour les outils seulement | C'est la seule source qui nomme adéquatement Ghidra, IDA Pro, Binary Ninja, x64dbg et GDB.                                                                                                                                                     |
| [IEEE TechNav](https://technav.ieee.org/topic/reverse-engineering/)                                               | Partielle                        | Vulgarise énormément le sujet sans jamais s'attarder aux outils et méthodes.                                                                                                                                                                   |
| [CACM](https://cacm.acm.org/?p=35832)                                                                             | Partielle                        | Même souci que la source précédente.                                                                                                                                                                                                          |
| [arXiv cs/0503068](https://arxiv.org/pdf/cs/0503068)                                                              | Mal attribuée                    | L'article est mal attribué. Il s'agit d'un travail de cours de Michael L. Nelson _(1996, ODU CS 551)_. Ajoute l'idée que la rétro-ingénierie « n'implique que de l'analyse, pas de changement », et le lien avec la maintenance. Date de 1996. |

### Ce qu'il faut retenir de l'audit

- **Les définitions sont fiables.** Elles reposent sur l'OQLF et sur le travail de Nelson, qui reprend Chikofsky et Cross.
- **Les outils** (Ghidra, IDA Pro, Binary Ninja, etc.) ne sont appuyés que par une source commerciale. Pour une affirmation aussi simple, il vaudrait mieux citer la documentation officielle de chaque outil.
- **Claude n'associe pas ses affirmations à des sources concrètes :** Bien qu'une liste de sources soit présente, il ne lie jamais ses propos avec la source directement.

### Comparaison méthodologique

La recherche en utilisant un LLM est bien différente de la méthode traditionnelle (manuelle directe). À vrai dire, Claude, dans notre cas, élimine le besoin de chercher - il présente des informations en abondance et cite même la source. Il condense alors toutes les informations disponibles dans un format pratique pour l'humain.

Cependant, c'est une méthode avec laquelle il faut rester conservateur. Les LLMs (comme les humains d'ailleurs) sont enclins à l'erreur. Même en le portant à citer ses sources, il est nécessaire de garder un contrôle ferme sur la factualité de l'information qu'il présente.

Une façon plus proactive d'utiliser un LLM pour ses recherches pourrait être de lui demander de sélectionner des sources intéressantes et d'ensuite en faire la lecture par soi-même.

## Source pivot

La ressource de référence qui reprend en détail la synthèse de Claude est l'article de Canfora, Di Penta et Cerulo, [_Achievements and Challenges in Software Reverse Engineering_](https://cacm.acm.org/research/achievements-and-challenges-in-software-reverse-engineering/) (Communications of the ACM, 2011). C'est un article révisé par des pairs, publié dans une revue reconnue. Il contient des informations importantes sur :

- Le concept : "Analyser un système pour identifier ses composants et leurs relations, puis les représenter à un niveau d'abstraction plus élevé."
- Pourquoi la discipline existe : la maintenance et la compréhension d'un système.

Cependant, cette source présente tout d'abord la théorie du Reverse Engineering. Par brièveté, elle ne contient pas toutes les méthodes et pratiques. Il faut alors se tourner vers d'autres articles.

## Ressources supplémentaires

- **YouTube:** Low Level Learning [everything is open source if you know reverse engineering](https://www.youtube.com/watch?v=m0XAPRAOJ8A)
- **Logiciel:** Ghidra [Github](https://github.com/NationalSecurityAgency/ghidra)
- **Guide AWS:** [Lien](https://builder.aws.com/content/3Ksb6VyeK0u3Ossa1CTd8vwvnTH/reverse-engineering-for-developers-understand-how-software-works-from-the-inside-out)
