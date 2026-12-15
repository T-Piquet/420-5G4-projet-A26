+++
title = "Veille technologique"
weight = 1
+++

## Le Reverse Engineering (expliqué par un IA)
Qu'est-ce que c'est le "Reverse Engineering"? C'est la question la plus importante de cet exposé. En me basant sur mes connaissances, j'ai demandé à Claude (Opus 5.5) de répondre à quelques unes de mes questions sur le Reverse Engineerining.

> Je vais te demander des questions sur le reverse engineering. Pour chacune de tes réponses, j'aimerais que tu **cites tes sources.** Il est primordial que ton information soit factuelle alors assure toi d'utiliser les resources disponibles sur internet pour appuyer ta réponse.

### La question : "Qu'est-ce que c'est le "Reverse Engineering" en logiciel?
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
>
> **Sources :**
> 1. Office québécois de la langue française, *rétro-ingénierie*, Vitrine linguistique : https://vitrinelinguistique.oqlf.gouv.qc.ca/fiche-gdt/fiche/26539952/retro-ingenierie
> 2. OQLF, *décompilation* : https://vitrinelinguistique.oqlf.gouv.qc.ca/fiche-gdt/fiche/8384098/decompilation
> 3. Canfora et al., *A Survey of Reverse Engineering and Program Comprehension*, arXiv : https://arxiv.org/pdf/cs/0503068
> 4. IEEE TechNav, *Reverse engineering* : https://technav.ieee.org/topic/reverse-engineering/
> 5. Communications of the ACM : https://cacm.acm.org/?p=35832
> 6. Lenovo, *Qu'est-ce que l'ingénierie inverse?* : https://www.lenovo.com/ca/fr/glossary/reverse-engineering/
> 7. Ayi NEDJIMI Consultants, glossaire *Reverse Engineering* : https://ayinedjimi-consultants.fr/glossaire/reverse-engineering
> 8. NordVPN, glossaire *Reverse engineering* : https://nordvpn.com/cybersecurity/glossary/reverse-engineering/

## Comparaison méthodologique
La recherche en utilisant un LLM est bien différente à la méthode traditionelle (manuelle directe). À vrai dire, Claude, dans notre cas, élimine le besoin de chercher - il présente des informations en abondance et cite même la source. Il condense alors toutes les informations disponibles dans un format pratique pour l'humain.

Cependant, c'est une méthode avec laquelle il faut rester conservateur. Les LLMs (comme les humains d'ailleurs) sont prônes à l'erreur. Même en le portant à citer ses sources, il est nécessaire de garder un contrôle ferme sur la factualité de l'information qu'il présente.

Une façon plus proactive d'utiliser un LLM pour ses recherches pourrait de lui demander de selectionner des sources intéressantes et d'ensuite en faire la lecture par soi-même.

## Resources supplémentaires
- **YouTube:** Low Level Learning [everything is open source if you know reverse engineering](https://www.youtube.com/watch?v=m0XAPRAOJ8A)
- **Logiciel:** Ghidra [Github](https://github.com/NationalSecurityAgency/ghidra)
- **Guide AWS:** [Lien](https://builder.aws.com/content/3Ksb6VyeK0u3Ossa1CTd8vwvnTH/reverse-engineering-for-developers-understand-how-software-works-from-the-inside-out)
