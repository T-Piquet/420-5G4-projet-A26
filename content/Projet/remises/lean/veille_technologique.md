+++
title = "Veille technologique"
weight = 1
+++

## Conversations avec l'IA

Les prompts utilisés avec les LLMs sont en anglais. J'ai écrits des traduction en dessous. J'ai aussi traduit les réponses. J'ai fait ma recherche sur Lean 4 et ses propriétés.

Dans cette section, j'ai eu une conversation avec Gemini et Claude. Si c'est trop long, passez directement à la section [Audit des citations](#audit-des-citations).

### Conversation A : Gemini

- Outil : Gemini en mode auto.
- Date : vendredi 27 novembre 2026.
- Recherche web : Activé.

#### Prompt A1

```text
I'm learning Lean 4.

Answer each one of these questions about Lean 4:
1. What it is and who maintains it.
2. How code is compiled and executed.
3. What has actually been built or proven with it. Cite a source for each claim and say when you are unsure.
```

*Traduction : J'apprends Lean 4. Repond a chacun de ces questions sur Lean 4 : 1. Ce que c'est et qui le maintient 2. Comment le code est compilé et exécuté 3. Ce qui a été construit ou prouvé avec. Cite une source pour chaque affirmation et dis quand tu n'es pas certain.*

{{% expand title="**Réponse de Gemini (traduite)**" %}}

**Lean 4**

*1. Ce que c'est et qui le maintient*

- Ce que c'est : Lean 4 est un langage de programmation fonctionnel et un assistant de preuve interactif, à code source ouvert, construit sur la théorie des types dépendants. Il permet d'écrire des programmes exécutables et des preuves mathématiques dans le même langage, et vérifie la sûreté des indices, la terminaison et les obligations de preuve avec un petit noyau de confiance. ([Lean4](lean-lang.org))
- Qui le maintient : la Lean Focused Research Organization (Lean FRO) et la communauté Lean, avec Leonardo de Moura comme architecte en chef et cofondateur de la Lean FRO. (Je ne suis pas certain de tous les mainteneurs de chaque sous-paquet dans le cycle de version actuel, au-delà de la Lean FRO et des mainteneurs de la communauté, comme ceux listés pour Mathlib et CSLib.) ([CSLib](https://www.cslib.io))

*2. Comment le code est compilé et exécuté*

Les programmes Lean 4 vérifient les types et les preuves de façon interactive (y compris par l'automatisation des tactiques et le noyau de Lean) et peuvent être compilés en exécutables natifs. La chaîne de compilation émet du code C (compilé avec un compilateur C comme Clang/LLVM) et s'appuie sur l'environnement d'exécution de Lean. (Certains projets tiers et travaux de recherche visent ou explorent aussi directement LLVM; je ne suis pas certain qu'un dorsal LLVM direct fasse partie de Lean 4 lui-même plutôt que de projets externes.) ([Lean4](lean-lang.org))

*3. Ce qui a réellement été construit ou prouvé avec*

- Mathlib : une grande bibliothèque de mathématiques formelles maintenue par la communauté, qui couvre l'algèbre, l'analyse, la topologie, les probabilités et l'informatique (plus d'un million de lignes de mathématiques formalisées). ([Lean4](lean-lang.org))
- Projets de mathématiques formalisées : des formalisations communautaires autour du dernier théorème de Fermat, de l'empilement de sphères en dimension 8 (le résultat de Maryna Viazovska), du théorème de Carleson et de l'*Analysis I* de Tao. (Je ne suis pas certain de l'état d'avancement exact de chaque dépôt en ce moment.) ((Lean community)[https://github.com/leanprover-community])
- Logiciels et systèmes de vérification : Cedar (le langage de politiques d'autorisation d'AWS, qui utilise des modèles exécutables en Lean, des preuves et des tests différentiels) et Aeneas (un outil qui traduit des programmes Rust pour permettre leur vérification sans raisonner directement sur la mémoire brute), ainsi que des prototypes de recherche comme KLean (extensions de noyau de système d'exploitation) et Kops (preuves de sûreté de compilation eBPF). ([Lean4](lean-lang.org))

{{% /expand %}}

#### Prompt A2

```text
Proof checked languages let you trust AI generated code without reading every line because the checker rejects wrong proofs. Am I correct? Is that accurate? Is Lean 4 used this way and which other languages or tools belong in this category? Give sources.
```

*Traduction : Les langages à preuves vérifiées permettent de faire confiance au code généré par IA sans lire chaque ligne, parce que le vérificateur rejette les preuves fausses. Ai-je raison ? Est-ce exact ? Lean 4 est-il utilisé de cette façon et quels autres langages ou outils entrent dans cette catégorie ? Donne des sources.*

{{% expand title="**Réponse de Gemini (traduite)**" %}}

- Ce que le vérificateur garantit réellement : un vérificateur de preuves (ou de types dépendants) vérifie qu'un programme ou un terme de preuve obéit aux règles formelles de sa logique et satisfait exactement l'énoncé mathématique (la spécification) écrit. Une IA ne peut pas faire passer une fausse étape de preuve « hallucinée » à travers un noyau cohérent. (source affichée : arXiv)
- Où « ne pas lire chaque ligne » tient : on n'a pas besoin d'auditer chaque ligne de la preuve ou de l'implémentation pour savoir que l'implémentation satisfait la spécification écrite.
- Où cela casse (la spécification et la frontière de confiance) :
  - L'écart de spécification : le vérificateur prouve seulement que le code correspond à la spécification écrite, pas à l'intention humaine non exprimée. Si l'IA écrit à la fois la spécification et le code, ou si un humain écrit une spécification faible, vide ou boguée (par exemple `ensures true`, ou une règle de jeu avec une faille), le vérificateur laissera passer du code inutile ou malveillant. Il faut encore lire les spécifications et les lois, et leur faire confiance. (source affichée : arXiv, +2)
  - Échappatoires et frontières d'entrée-sortie : la plupart des langages orientés preuve ont des hypothèses de confiance explicites (`sorry` et `axiom` en Lean, appels FFI ou C non vérifiés, écarts de sémantique à l'exécution ou à la compilation; le README de Bend 2 note par exemple que les lois sont prouvées par rapport à la sémantique de Bend, alors que les dorsaux GPU et C peuvent différer sur des cas limites comme les NaN en F32). Il faut inspecter ces échappatoires. (source affichée : GitHub)
  - Base de confiance : on dépend encore de la cohérence du noyau, du compilateur et de l'environnement d'exécution. (source affichée : GitHub)

**Comment Lean 4 est utilisé pour le code généré par IA**

- Très utilisé en formalisation assistée par IA et en *vericoding* (synthèse de code vérifié), où un LLM génère du code et des tactiques de preuve, et où le noyau de Lean sert de vérificateur automatique dans une boucle de rétroaction. (source affichée : OpenReview)
- Exemples : des cadres de recherche comme VeriTile (des agents qui prouvent dans Lean que des noyaux GPU de style Triton respectent leurs spécifications), Lean4Agent (modélisation et vérification de flux de travail d'agents IA) et des bancs d'essai qui comparent Lean 4 à Dafny et à Verus. (source affichée : OpenReview)
- Le créateur de Lean, Leonardo de Moura, a soutenu explicitement que l'IA rend la vérification formelle praticable, parce que le goulot est passé de la génération du code à la confiance qu'on lui accorde. (source affichée : imasters.com)

**Autres langages et outils de cette catégorie**

Les outils qui vérifient mécaniquement du code généré par IA (ou écrit par des humains) se rangent en gros dans quatre groupes.

- Assistants de preuve et langages à types dépendants (Curry-Howard : les preuves sont des programmes)
  - Outils : Rocq (anciennement Coq), Agda, Idris 2.
  - Fonctionnement : un noyau de types et de preuves vérifie des preuves constructives. Rocq a un outillage IA actif (CoqPilot, rocq-mcp) pour la complétion de preuves par LLM.
- Langages orientés preuve et contrats (vérification déductive assistée par SMT)
  - Outils : Dafny, F\*, Why3, Ada/SPARK.
  - Fonctionnement : les développeurs ou les LLM écrivent des contrats `requires` et `ensures`, et des solveurs SMT automatiques (comme Z3) déchargent les preuves. Dafny est l'une des cibles les plus étudiées pour le *vericoding* par LLM et les boucles de code autoréparateur; F\* a un outillage officiel pour agents (MCP).
- Vérificateurs pour langages système (vérifier directement Rust, C ou Go)
  - Outils : Verus, Aeneas, Creusot, Kani (Rust); Frama-C, CBMC (C).
  - Fonctionnement : ils attachent des spécifications formelles ou de la vérification de modèles directement à des langages système courants. Verus figure à côté de Lean 4 et de Dafny dans les bancs d'essai de *vericoding*; Aeneas traduit Rust vers Lean 4, Rocq ou F\*.
- Spécification et vérification de modèles (niveau protocole ou machine à états)
  - Outils : TLA+, Quint, Isabelle/HOL.
  - Fonctionnement : ils vérifient des protocoles concurrents ou distribués et des invariants d'états avant ou pendant la génération du code (intégrations IA et MCP officielles pour TLA+ et Quint; Isabelle utilisé dans des chaînes de programmation guidées par les méthodes formelles).

**Sources**

Lean 4 et vérification par IA :

- Kaiyu Yang, « What Happens When Formalization Becomes Cheap? » (septembre 2026) : l'IA qui écrit des programmes et des noyaux, et Lean qui vérifie les preuves par rapport aux spécifications, dont VeriTile.
- iMasters, « Lean creator says AI made formal verification viable for everyday dev work » (novembre 2026) : Leonardo de Moura sur le passage de la génération de code à la confiance.
- Lean4Agent ([arXiv:2606.06523](https://arxiv.org/abs/2606.06523), juin 2026) et Lean Atlas ([arXiv:2604.16347](https://arxiv.org/abs/2604.16347), mars 2026) : la vérification en Lean 4 et l'écart sémantique entre la vérification de preuve et l'intention humaine.

Écosystème de vérification et *vericoding* :

- Quint, « A Reference of Formal Verification Tools » (septembre 2026) : taxonomie des assistants de preuve, des langages conçus pour la vérification et de l'outillage IA et MCP. (source affichée : Quint)
- *A Benchmark for Vericoding: Formally Verified Program Synthesis* (OpenReview, 2026) : évalue des LLM sur Dafny, Lean et Verus.
- *Formal-Method-Guided Vibe Coding: Closing the Verification Loop* ([arXiv:2606.22413](https://arxiv.org/abs/2606.22413), juin 2026) et *Toward AI Assisted Problem-to-Code Generation with Dafny* ([arXiv:2604.22601](https://arxiv.org/abs/2604.22601), avril 2026) : boucles de vérification autoréparatrices et audits de spécifications vides.

{{% /expand %}}

#### Prompt A3

```text
What is such topic called? Give me search terms so that I can make research on the topic online with queries I can run.

Also link where I can follow development and updates of Lean4.
```

*Traduction : Comment s'appelle ce sujet ? Donne-moi des termes de recherche pour que je puisse me documenter en ligne, avec des requêtes que je peux lancer. Donne aussi des liens pour suivre le développement et des nouvelles sur Lean4.*

{{% expand title="**Réponse de Gemini (traduite)**" %}}

**Comment s'appelle ce sujet**

Dans le milieu universitaire et dans l'industrie, il n'y a pas encore de nom unique. Le domaine se range sous quelques termes qui se recoupent, selon l'angle.

- *Vericoding* (abréviation de *verified program synthesis* ou *verified vibe coding*) : le terme le plus récent, pour des LLM qui génèrent à la fois du code et des preuves vérifiées par machine, dans une boucle serrée de rétroaction avec le compilateur.
- *Neuro-symbolic software engineering* ou *neuro-symbolic program synthesis* (génie logiciel ou synthèse de programmes neurosymbolique) : associer des modèles neuronaux (LLM) à des vérificateurs symboliques (assistants de preuve, solveurs SMT, vérificateurs de modèles).
- *Proof-Driven Development* (PDD) ou *Specification-Driven Development* (développement piloté par les preuves ou par les spécifications) : des flux de travail où les humains écrivent ou auditent des spécifications formelles (lois, contrats `requires` et `ensures`) et où des agents synthétisent l'implémentation et la preuve.
- *AI-assisted formal verification* ou *autoformalization* (vérification formelle assistée par IA, autoformalisation) : utiliser l'IA pour traduire du code ou des mathématiques informels en spécifications et en preuves formelles.
- *Automated reasoning for generative AI* (raisonnement automatisé pour l'IA générative) : le terme parapluie du côté des entreprises et de l'infonuagique (popularisé par AWS) pour l'usage de solveurs déterministes et de démonstrateurs de théorèmes comme garde-fous ou oracles pour les sorties des LLM. (source affichée : DEV Community)

**Termes de recherche et requêtes à lancer**

*1. Requêtes universitaires et bancs d'essai (arXiv, Google Scholar, Semantic Scholar)*

- `"vericoding" OR "verified program synthesis" LLM`
- `"autoformalization" AND ("Lean 4" OR "Dafny" OR "Verus" OR "Rocq")`
- `"neuro-symbolic" "program synthesis" "formal verification" LLM`
- `"proof-driven development" OR "specification-driven" AI coding agents`
- `site:arxiv.org "formal verification" "coding agents" 2025..2026`

*2. Requêtes d'industrie et d'ingénierie (web, GitHub, Hacker News)*

- `"automated reasoning" "generative AI" formal methods code`
- `"vericoding" benchmark Dafny Lean Verus`
- `"formal methods" "AI agents" verification oracle`
- `site:news.ycombinator.com ("vericoding" OR "formal verification" "AI code")`
- `site:github.com ("DafnyBench" OR "Verina" OR "VerifiedCogen" OR "PDD Kit")`

**Où suivre le développement et les nouvelles**

Laboratoires de recherche et blogues d'ingénierie officiels :

- Recherche en vérification formelle d'Anthropic : des comptes rendus techniques sur l'utilisation de LLM avec Rocq et Lean pour vérifier des bibliothèques C réelles (OSS-Fuzz) et des composants système. <https://www.anthropic.com/research/formal-verification>
- Google DeepMind (AlphaProof, AlphaProof Code) : la preuve de théorèmes par IA et la vérification formelle de protocoles de production (comme Signal) en Lean. <https://deepmind.google/blog/introducing-alphaproof-code/>
- Microsoft Research (RiSE, PDD Kit) : Verus, Dafny, F\* et le développement piloté par les preuves pour les agents de programmation. <https://www.microsoft.com/en-us/research/group/research-in-software-engineering-rise/>
- Amazon Science (Automated Reasoning) : Cedar (Lean 4), Kani (Rust), Dafny et les articles de vérification neurosymbolique. <https://www.amazon.science/tag/formal-verification> (source affichée : DEV Community)
- NVIDIA OpenShell Research : les méthodes formelles appliquées aux bacs à sable d'agents IA et à la vérification de politiques. <https://nvidia.github.io/OpenShell-Research/>

Écosystèmes de langages et d'outils :

- Zulip de Lean : le point de rencontre en temps réel où la Lean FRO, les contributeurs de Mathlib et les chercheurs en IA pour Lean publient chaque jour. <https://leanprover.zulipchat.com/>
- *[Entrée sur Bend 2 omise.]*
- Verus (vérification de Rust) : développement actif de Rust vérifié, très utilisé dans les bancs d'essai de *vericoding*. <https://github.com/verus-lang/verus>
- Quint et Informal Systems : des outils de vérification de modèles et de spécification formelle, avec des intégrations IA et MCP actives. <https://github.com/informalsystems/quint>

Conférences et suivis :

- Conférences à surveiller : CAV (Computer Aided Verification), POPL, PLDI, OOPSLA, FMCAD (Formal Methods in Computer-Aided Design) et les ateliers MATH-AI de NeurIPS et d'ICLR.
- Flux arXiv : s'abonner aux alertes quotidiennes (RSS ou courriel) de cs.LO (logique en informatique), cs.PL (langages de programmation) et cs.SE (génie logiciel), filtrées sur Lean, Dafny, Verus ou *vericoding*.

{{% /expand %}}

### Conversation B : Claude Opus 5.5

- Outil : Claude Opus 5.5
- Date : vendredi 27 novembre 2026.
- Recherche web : Activé

#### Prompt B1

```text
In Lean 4, what are the distinct ways of using the language? For each, show a short code example and say who uses it in practice. From what I see, there's functional programming and proof based programming. Name the sources you would check to verify each point.
```

*Traduction : En Lean 4, quelles sont les différentes façons d'utiliser le langage ? Pour chacune, montre un court exemple de code et dis qui l'utilise en pratique. De ce que je vois, il y a la programmation fonctionnelle et la programmation basée sur la preuve. Nomme les sources que tu consulterais pour vérifier chaque point.*

{{% expand title="**Réponse de Claude (traduite)**" %}}

Vous avez repéré les deux principales, mais en pratique on utilise Lean 4 de cinq façons distinctes. Elles partagent toutes un seul langage, parce qu'en Lean les programmes et les preuves sont le même genre d'objet.

**1. Programmation fonctionnelle généraliste**

On écrit des programmes ordinaires qui sont compilés en code natif en passant par C.

```lean
def wordCount (s : String) : Nat :=
  (s.splitOn " ").filter (· ≠ "") |>.length

def main : IO Unit :=
  IO.println s!"{wordCount "hello lean world"}"
```

Qui l'utilise : les développeurs de Lean, surtout. Lean 4 est une réimplémentation de l'assistant de preuve Lean en Lean. Son outil de compilation, Lake, est aussi écrit en Lean. En dehors de l'équipe principale, cela reste un langage généraliste de niche. ([github](https://leanprover-community.github.io/lean4-metaprogramming-book/main/02_overview.html))

Sources à consulter : *Functional Programming in Lean* (David Thrane Christiansen), le dépôt GitHub lean4 et Reservoir (l'index de paquets de lean-lang.org) pour voir quels paquets non mathématiques existent.

**2. Formalisation des mathématiques (preuve interactive de théorèmes)**

On énonce des théorèmes et on les prouve avec des tactiques, et le noyau vérifie chaque preuve.

```lean
import Mathlib

example (a b : ℝ) : (a + b)^2 = a^2 + 2*a*b + b^2 := by
  ring
```

Qui l'utilise : c'est la plus grande base d'utilisateurs de Lean. La communauté Mathlib, le projet du dernier théorème de Fermat de Kevin Buzzard et les projets de formalisation de Terence Tao (PFR, théories équationnelles).

Sources à consulter : le dépôt Mathlib et sa page de statistiques, *Mathematics in Lean*, *Theorem Proving in Lean 4*, le blogue de Tao et le plan (*blueprint*) du projet FLT.

**3. Vérification de logiciels**

On écrit un programme, puis on prouve des propriétés sur ce même code.

```lean
def rev : List α → List α
  | []      => []
  | x :: xs => rev xs ++ [x]

theorem rev_length (l : List α) : (rev l).length = l.length := by
  induction l with
  | nil => rfl
  | cons x xs ih => simp [rev, ih]
```

Qui l'utilise : AWS est le principal exemple en industrie. Pour Cedar, son langage de politiques d'autorisation, l'équipe a construit un modèle formel de Cedar en Lean et a prouvé que les composants de Cedar satisfont des propriétés clés de sûreté et de sécurité. Le code de production est en Rust, et il est testé par rapport aux modèles Lean. En menant les preuves, l'équipe a trouvé et corrigé 4 bogues dans le validateur de politiques de Cedar. Ce mode couvre aussi les façons 1 et 2 à la fois, parce que les modèles sont du code exécutable dont on prouve aussi la correction. ([amazon](https://aws.amazon.com/ko/blogs/opensource/lean-into-verified-software-development/), [arxiv](https://arxiv.org/html/2407.01688v1))

Sources à consulter : le billet du AWS Open Source Blog « Lean Into Verified Software Development », l'article « How We Built Cedar: A Verification-Guided Approach » ([arXiv 2407.01688](https://arxiv.org/abs/2407.01688)) et les pages de cas d'utilisation de lean-lang.org.

**4. Métaprogrammation (DSL, syntaxe personnalisée, tactiques)**

On étend Lean lui-même avec une nouvelle notation, de nouvelles commandes ou de nouvelles tactiques de preuve.

```lean
macro "my_trivial" : tactic =>
  `(tactic| first | rfl | assumption | omega)

example (n : Nat) (h : n > 3) : n > 2 := by my_trivial
```

Qui l'utilise : les auteurs de tactiques de Mathlib (des tactiques comme `ring`, `linarith` et `positivity` sont des métaprogrammes), et les gens qui construisent des DSL embarqués. Lean est inhabituel sur ce point, parce que les utilisateurs peuvent accéder à toutes les structures de données internes qui servent à implémenter Lean en important simplement le paquet. ([springer](https://link.springer.com/chapter/10.1007/978-3-030-79876-5_37))

Sources à consulter : *Metaprogramming in Lean 4* (leanprover-community), le *Lean 4 (Meta)programming Cookbook* et l'article de Sebastian Ullrich sur les macros de Lean 4.

**5. Cible et vérificateur pour les démonstrateurs de théorèmes par IA**

Un modèle écrit la preuve, et Lean décide si elle est valide.

```lean
theorem solve_eq (x : ℝ) (h : 2 * x + 3 = 7) : x = 2 := by
  sorry  -- the model replaces this with a proof the kernel accepts
```

Qui l'utilise : les laboratoires d'IA, parce qu'exiger d'un modèle qu'il vérifie son raisonnement en Lean 4 fournit un signal de récompense fiable et rapide dans de nombreux domaines des mathématiques. Aristotle, de Harmonic, a atteint un niveau équivalent à une médaille d'or à l'OIM 2025 en produisant des solutions formellement vérifiées en Lean 4 pour cinq problèmes sur six. Google DeepMind (AlphaProof) et DeepSeek (DeepSeek-Prover) travaillent aussi dans ce domaine. ([arxiv](https://arxiv.org/html/2510.01346v1), [alphaxiv](https://alphaxiv.org/abs/2510.01346v1))

Sources à consulter : l'article sur Aristotle ([arXiv 2510.01346](https://arxiv.org/abs/2510.01346)), la publication de DeepMind sur AlphaProof, les articles sur DeepSeek-Prover ([arXiv 2405.14333](https://arxiv.org/abs/2405.14333)), LeanDojo et le banc d'essai miniF2F.

Les détails sur AlphaProof et DeepSeek-Prover, ainsi que les exemples de Mathlib, de Buzzard et de Tao, viennent de connaissances générales et non des pages que j'ai cherchées; vérifiez-les donc dans les sources listées avant de les citer.

Sources primaires pour les cinq :

- lean-lang.org (documentation et cas d'utilisation)
- Leonardo de Moura et Sebastian Ullrich, « The Lean 4 Theorem Prover and Programming Language » (CADE 2021)
- Le Zulip de Lean, le meilleur endroit pour confirmer qui utilise Lean pour quoi en ce moment

{{% /expand %}}


---

## Audit des citations

J'ai ouvert les liens cités dans les réponses des LLMs. Plusieurs me redirigeaient vers un site qui n'existe plus ou une page de connexion. Quelques pages n'étaient pas en lien avec ce qui avait été décrit. À part de cela, les sources provenaient majoritairement de lean-lang.org, mais elles étaient quand même pertinentes et avaient l'air de sources officielles.

Je garde donc les reponses que je juge les mieux. Alors, je vais citer les sources primaires directement dans le reste de la veille.

## Comparaison Méthodologique

J'ai refait une partie de la recherche à la main sans LLM.

Dans la documentation officielle, le [manuel de référence lean](https://lean-lang.org/doc/reference/latest/Elaboration-and-Compilation/) explique que le compilateur produit un fichier C par module, puis le compile avec un compilateur C fourni avec Lean (`leanc`). Gemini disait la même chose, mais sa source n'en parlait pas.

Sur GitHub, le dépôt `lean4` contient le dossier [`src/lake`](https://github.com/leanprover/lean4/tree/master/src/lake), avec `Lake.lean` et `LakeMain.lean`. Lake est écrit en Lean comme Claude le disait. La [page des versions](https://github.com/leanprover/lean4/releases) montre 4.36.0 comme version courante. Les LLM ne donnent pas un numéro de version.

Le moteur de recherche a été le moins utile. Sur Bing, la requête « what is lean 4 who maintains it how is it compiled » retourne surtout le *lean manufacturing* et même une boisson. Seul lean-lang.org est pertinent.

Je trouve que l'organization officiel sur github de lean donne le plus de documentation et des informations et des exemples pertinents.

Pour le second modèle, Gemini et Claude s'entendent que c'est un langage qui est aussi un assistant de preuve. Ils s'entendent que la compilation passe par C et l'usage de ce langage se fait majoritairement par des laboratoires d'IA. Gemini nomme beaucoup plus de projets et d'outils. Claude en nomme moins, mais il dit ce qui vient de ses connaissances générales. Mes prompts n'étaient pas les mêmes pour les deux donc cette comparaison reste limitée.

Les LLM m'ont donné le vocabulaire et des pistes que le moteur de recherche n'a pas trouvées. Pour les faits précis comme la compilation ou la version je me fie à la documentation.

## Source pivot

Je n'ai pas trouvé une seule page qui reprend toute la synthèse des LLM. Deux ressources que j'ai trouvées moi-même et que j'ai appréciées couvrent la partie programmation.

La première est un [exemple HelloWorld](https://github.com/leanprover-community/lean4-samples/blob/main/HelloWorld/README.md) du dépôt `lean4-samples`. Il part de `def main : IO Unit`, le compile avec `lake build`, puis explique le type `IO`, la classe `ToString` et les lambdas. C'est un bon début et une bonne expliquation pour l'onboarding du langage. Le dépôt est archivé depuis le 19 octobre 2023 et il dit de se référer au manuel officiel de Lean. Mais ce manuel est majoritairement juste du bla bla, tandis que c'est plus facile de repérer les informations dans de dépôt.

La deuxième est la vidéo [I tried Lean and instantly got PhD in Math](https://www.youtube.com/watch?v=l9hUGoN6BLM) de Tsoding Daily que j'ai regardé au complet. Il installe Lean, écrit un Hello World, puis montre la [compilation vers du code machine](https://www.youtube.com/watch?v=l9hUGoN6BLM&t=3964s) et les lakefiles. Ensuite, il appele son bibliothèque C Raylib depuis Lean. Cette partie montre la correspondance avec le C dont Gemini parle dans sa réponse au prompt A2. La preuve de théorèmes arrive vers la fin de la video.

## Corpus pour les notes de cours

- [Manuel de référenceLean](https://lean-lang.org/doc/reference/latest/) officiel
- [Dépôt `lean4`](https://github.com/leanprover/lean4)
- [Exemple HelloWorld de `lean4-samples`](https://github.com/leanprover-community/lean4-samples/blob/main/HelloWorld/README.md) officiel
- [YT video Lean de Tsoding Daily](https://www.youtube.com/watch?v=l9hUGoN6BLM)


## Sources pour suivre la technologie

> [!warning] Brouillon de travail
> Liste de contrôle de ce que la veille **pourrait** contenir. Les sections 1 à 6 sont les éléments minimaux exigés par l'énoncé; la section 7 est optionnelle. À retirer avant la remise.

## 1. Premiers prompts et réponses d'un LLM

- [x] L'outil utilisé : nom du produit, modèle, version exacte, mode actif (recherche web, Deep Research, raisonnement étendu).
- [x] La date de la requête (les réponses changent dans le temps).
- [x] Le prompt initial, copié mot pour mot dans un bloc de code.
- [ ] La justification du prompt : pourquoi cette formulation, et en quoi elle évite le « fais-moi un cours sur… ».
- [x] La réponse générée, complète ou repliée dans un bloc `expand`, avec un lien de partage de la conversation si l'outil le permet.
- [ ] La liste des sources citées par le LLM, telle quelle.
- [x] Les prompts de relance (précisions, demandes de sources, contre-questions) et leurs réponses.
- [ ] Discussion : la réponse semble-t-elle complète ? Quels thèmes manquent ?
- [ ] Discussion : comparaison avec ce que je savais déjà du sujet.
- [ ] Discussion : erreurs, contenu périmé (syntaxe Lean 3 au lieu de Lean 4, anciens noms de bibliothèques) ou affirmations vagues.
- [ ] Le plan de recherche retenu à la suite de cette réponse : étendue et profondeur du sujet.

## 2. Audit des citations

- [ ] Une liste : affirmation du LLM, source citée, lien, verdict (fidèle, extrapolé, faux, introuvable).
- [ ] Le nombre de sources ouvertes sur le nombre total de sources citées.
- [ ] Les liens morts ou inventés.
- [ ] Les sources qui existent mais ne disent pas ce que le LLM leur fait dire.
- [ ] Les affirmations sans aucune source.
- [ ] La qualité de chaque source : officielle, académique, billet de blogue, forum, contenu commercial.
- [ ] L'âge de chaque source, et si elle porte sur Lean 3 ou Lean 4.
- [ ] Un ou deux exemples détaillés : la citation du LLM placée à côté du passage original.
- [ ] Un verdict global : peut-on se fier à cette synthèse ?

## 3. Comparaison méthodologique

- [ ] La même question posée à un moteur de recherche classique : requêtes utilisées et premiers résultats.
- [ ] La même question posée à un second LLM (modèle et version précisés) : points d'accord et de désaccord.
- [ ] Une recherche manuelle directe dans la documentation officielle (https://lean-lang.org/learn/).
- [ ] Une recherche manuelle dans les dépôts GitHub : [lean4](https://github.com/leanprover/lean4) et [mathlib4](https://github.com/leanprover-community/mathlib4).
- [ ] Une comparaison des méthodes : temps investi, couverture, fraîcheur, fiabilité, effort de vérification.
- [ ] Ce que le LLM a trouvé et que la recherche manuelle n'a pas trouvé, et l'inverse.
- [ ] Les biais observés : sources surtout anglophones, surreprésentation des annonces liées à l'IA, sources commerciales.
- [ ] Une conclusion : pour quelle étape de la veille chaque méthode est la plus utile.

## 4. Source pivot

- [ ] La ressource de référence retenue : titre, auteur, lien, date de dernière mise à jour.
- [ ] Sa provenance : trouvée par le LLM, par un moteur de recherche ou manuellement.
- [ ] Ce qu'elle couvre par rapport à la synthèse du LLM (recoupement point par point).
- [ ] Ce qu'elle ne couvre pas.
- [ ] La raison pour laquelle elle fait autorité.
- [ ] Les candidates évaluées et écartées, avec la raison. Pistes à examiner :
  - [ ] *Theorem Proving in Lean 4*
  - [ ] *Functional Programming in Lean*
  - [ ] *Mathematics in Lean*
  - [ ] [The Lean Language Reference](https://lean-lang.org/doc/reference/latest/)
  - [ ] Le site de la communauté (https://leanprover-community.github.io)
- [ ] La réponse à la question de l'énoncé : existe-t-il une page web qui contient déjà toute l'information, ou presque ?

## 5. Corpus pour les notes de cours

- [ ] La liste des sources primaires retenues, chacune avec son lien, son type et la raison du choix. Pistes à examiner :
  - [ ] La documentation et les livres officiels (https://lean-lang.org/learn/).
  - [ ] La référence du langage.
  - [ ] Les notes de version (https://github.com/leanprover/lean4/releases).
  - [ ] Les articles scientifiques sur Lean 4 et sur Mathlib (liste : https://leanprover-community.github.io/papers.html).
  - [ ] Les billets d'ingénierie : [blogue Lean](https://lean-lang.org/blog/) et [blogue de la communauté](https://leanprover-community.github.io/blog/).
- [ ] Les sources écartées et pourquoi (périmées, Lean 3, secondaires, promotionnelles).

## 6. Suivre la technologie : communauté et réseaux sociaux

- [ ] Le Zulip *Lean* (https://leanprover.zulipchat.com) : canaux utiles et niveau d'activité observé.
- [ ] Une ou deux chaînes YouTube : chaîne de la communauté Lean, enregistrements de la conférence *Lean Together*.
- [ ] Des blogues de personnes, pas de produits : [Xena Project](https://xenaproject.wordpress.com) (Kevin Buzzard), [blogue de Terence Tao](https://terrytao.wordpress.com).
- [ ] Les comptes officiels sur les réseaux sociaux (Mastodon, X, Bluesky), liens à vérifier.
- [ ] Les communautés Reddit et les forums liés à Lean, liens à vérifier.
- [ ] Les événements : conférences, ateliers, écoles d'été (https://leanprover-community.github.io/events.html).
- [ ] Pour chaque source : pourquoi la suivre, sa fréquence de publication, et si elle est indépendante ou commerciale.

### État de la communauté

- [ ] Des chiffres datés : étoiles, contributeurs et fréquence des commits de `lean4` et `mathlib4`.
- [ ] La cadence des versions de Lean et la date de la dernière.
- [ ] Le nombre de paquets dans le registre [Reservoir](https://reservoir.lean-lang.org).
- [ ] Qui finance et gouverne le projet ([Lean FRO](https://lean-lang.org/fro/), partenaires, universités).
- [ ] Ce que ces indices disent de la santé de la technologie.

## 7. Mécanisme de veille en continu

- [ ] Les flux RSS/Atom suivis, par exemple https://github.com/leanprover/lean4/releases.atom et ceux des blogues.
- [ ] L'abonnement aux versions sur GitHub (*Watch → Releases*) pour `lean4` et `mathlib4`.
- [ ] Des alertes par mots-clés (moteur de recherche, arXiv) sur « Lean 4 », « Mathlib », « theorem proving ».
- [ ] L'outil d'agrégation utilisé (lecteur RSS, liste de favoris) et la fréquence de consultation prévue.
- [ ] Un journal de veille : date, nouveauté repérée, source.

1. First LLM prompts and answers, with model, version, active mode, plus discussion.
2. Citation audit: open the LLM's sources, check faithful vs extrapolated.
3. Method comparison: LLM vs manual search (official docs, GitHub, search engine) vs a second LLM.
4. Pivot source: one reference that covers the LLM's synthesis in detail.
5. Corpus for the notes de cours: primary sources kept and why.
6. Social media / YouTube sources to follow the tech, not only commercial relays; state of the community.
