+++
title = "Notes de cours - Tokenisation"
weight = 2
+++

## Introduction - De la compréhension humaine à celle de la machine

Comment un modèle de langage peut-il comprendre une requête et générer une réponse ? À savoir qu'un réseau de neurones ne manipule que des nombres et des opérations matricielles, la machine ne peut donc pas comprendre quel type d'ingrédients vous avez dans votre frigidaire afin de faire à manger. Du moins, pas directement. En effet, grâce au traitement automatique des langues (TAL) ou plus connu sous le nom de *Natural Language Processing* (NLP), nos machines peuvent nous comprendre et formuler des réponses permettant ainsi une discussion artificielle.

Le traitement automatique des langues est un domaine de l'informatique qui permet aux machines d'analyser, de comprendre et de générer un langage humain afin qu'elles puissent communiquer avec nous. Le domaine du TAL est très grand ; dans ce chapitre, on va donc se concentrer sur le processus de la tokenisation. La tokenisation est un processus important pour l'intelligence artificielle afin de pouvoir traduire les phrases humaines en chiffres qu'elle pourra comprendre et traiter.

Le processus de la tokenisation est le suivant :

1. **Le texte brut.** Le texte brut représente la requête effectuée par l'utilisateur ; le texte est donc en langage humain.
2. **La tokenisation.** Ici, le texte brut est traité en *tokens* par des processus que nous verrons plus bas.
3. **L'espace vectoriel.**
4. **Le traitement contextuel et la génération d'une réponse.** Ici, le texte est traité, une réponse est formulée et est envoyée.

## Fondements de la tokenisation des requêtes

Comme vu dans l'introduction, la tokenisation des requêtes est le processus de traduction de la requête de l'utilisateur afin que la machine puisse comprendre, et vice-versa. La tokenisation découpe la phrase de la requête et la rassemble dans un espace vectoriel afin de garder un contexte. Plus précisément, la tokenisation découpe la requête selon une méthode et donne un identifiant à chaque découpage afin de pouvoir se repérer. Le sujet de l'espace vectoriel est expliqué plus bas.

La tokenisation offre plusieurs types de découpage :

* **La tokenisation des mots.** Cette technique consiste à découper la phrase en mots (ex. : « Bonjour comment vas la vie » devient `['Bonjour', 'comment', 'vas', 'la', 'vie']`). Cette technique est la plus courante pour les langues dont les frontières entre les mots sont bien définies, comme l'anglais.
* **La tokenisation des caractères.** Cette technique consiste à diviser la phrase en caractères plutôt qu'en mots (ex. : « Bonjour » devient `['B', 'o', 'n', 'j', 'o', 'u', 'r']`). Cette technique est utilisée par l'intelligence artificielle souvent pour faire des corrections au niveau de la langue, par exemple pour vérifier l'orthographe.
* **La tokenisation par sous-mots (*Subword Tokenisation*).** C'est la technique qui sera vue en détail plus bas. La tokenisation par sous-mots est un point commun entre la tokenisation par mots et celle par caractères. En effet, elle consiste à découper les mots rares en groupes de caractères tout en gardant les mots fréquemment utilisés intacts (ex. : « informatique » devient `["inform", "atique"]` ou encore « réutiliser » devient `["ré", "utilis", "er"]`).
* **La tokenisation des phrases.** Cette technique sert à découper des paragraphes en phrases. Elle sert à segmenter un texte long en unités de sens, afin de pouvoir résumer ce texte, le traduire ou encore indexer un document.
* **La tokenisation N-gram.** Enfin, cette technique divise les mots en morceaux de données de taille N.

## Subword Tokenisation

La tokenisation de sous-mots, mieux connue sous le nom de *Subword Tokenisation*, sert de pont entre la tokenisation par mot et la tokenisation par caractère. En effet, cette technique garde les mots fréquents en un seul bloc et découpe les mots rares, les mots nouveaux (ceux que la machine ne connaît pas) ainsi que les mots contenant beaucoup de morceaux réutilisables. Un exemple du dernier groupe de mots est « chanterons » qui contient « chant ». Donc, la *Subword Tokenisation* est la solution quand un vocabulaire est trop riche et que la tokenisation par mots produirait beaucoup plus de jetons différents possibles pour une même requête, en plus de pouvoir mieux tenir le sens et la structure de la requête comparé à la tokenisation par caractère.

Si on regarde la tokenisation par mots, la technique de tokenisation aura un *token* pour chaque forme différente d'un mot. Un exemple serait les mots comme « run », « running », « ran » et « runner ». Ces mots occupent un emplacement malgré leur relation sémantique. À ce problème s'ajoute un autre problème très fréquent pour la grande majorité des utilisateurs : la faute de frappe. En effet, la tokenisation par mots prend le mot tel qu'il est, donc chaque erreur de frappe fait en sorte que la machine attribue un jeton inconnu à ces mots. Le jeton inconnu, aussi connu comme `<UNK>` (pour *unknown* en anglais), est un jeton que la machine attribue aux mots non connus, ce qui cause des pertes de contexte. Donc, la technique de division par mot peut facilement atteindre les millions de jetons rapidement. Cela engendre trois problèmes majeurs :

* **Surcharge de mémoire.** En effet, comme les *tokens* sont des données, ils doivent être stockés, donc chaque erreur de frappe représente des espaces ressources inutilement consommés.
* **Mots hors vocabulaire (OOV).** En effet, les mots qui sont rares ou inconnus de la machine deviennent mal représentés ou sont remplacés par un jeton inconnu.
* **Généralisation insuffisante.** En effet, une seule faute de frappe fait en sorte que le mot est traité de façon complètement différente.

La tokenisation par sous-mot est donc la solution pour ces problèmes grâce à la décomposition des mots en sous-unités significatives.

### Byte pair encoding

L'encodage par paires d'octets (BPE) ou *Byte Pair Encoding* (BPE) est un algorithme de découpage qui permet de découper des mots en sous-mots (*subwords*). Cet algorithme a été originellement conçu pour compresser les données, mais il est maintenant utilisé pour aider à la *Subword Tokenisation*. Au lieu de créer un jeton pour chaque mot entier ou de garder seulement des caractères individuels, l'algorithme regroupe peu à peu les paires de symboles qui reviennent le plus souvent côte à côte dans le texte d'entraînement.

Cet algorithme présente 4 étapes :

1. **Initialiser le vocabulaire.** Chaque mot est découpé en unités de base ; les unités sont souvent des caractères ou des octets. De plus, un marqueur de fin de mot est présent afin de garder l'information des mots.
2. **Compter les paires adjacentes.** Il s'agit de compter combien de fois chaque paire de symboles côte à côte apparaît dans l'ensemble du corpus. Le corpus est l'ensemble des textes d'apprentissage (les données sur lesquelles l'algorithme apprend ses règles de fusion).
3. **Fusionner la paire la plus fréquente.** Une fois le compte fait, la paire qui revient le plus est mise ensemble et forme un nouveau *token*. Et ensuite, on met à jour le corpus pour ajouter cette modification.
4. **Répéter l'opération.** Enfin, la dernière étape est de répéter les étapes 2 et 3 jusqu'à atteindre la taille de vocabulaire souhaitée.

Voici une démonstration :

{{< bpe_demo >}}

## Espace vectoriel

L'espace vectoriel est l'étape qui suit la tokenisation. Une fois que la requête ou le texte a été découpé en jetons puis converti en identifiants numériques (des ID), la machine associe à chaque jeton un vecteur de nombres dans un espace à plusieurs dimensions afin de donner à chaque jeton un contexte d'usage. Cet espace, expliqué plus facilement, représente une liste ordonnée de nombres où chaque nombre représente une position sur un axe différent. Un exemple serait un vecteur à 3 dimensions `(2, 5, 7)` ; cette liste présente une position qui est, à partir du centre, 2 positions plus loin sur la première dimension (x), 5 positions plus loin sur la deuxième dimension (y), et 7 positions sur la troisième dimension (z). Or, pour les intelligences artificielles, il est souvent besoin de beaucoup plus, allant dans les 500, voire 1000 dimensions et plus. Il est besoin d'autant de dimensions puisqu'il permet aux machines de pouvoir comprendre les plusieurs dimensions d'usage des mêmes mots.

Chaque mot ou jeton ne représente pas juste une idée. En effet, chaque mot a des usages grammaticaux différents selon le contexte de la phrase. De plus, le sens du mot peut changer selon son lien avec les autres mots et d'autres cas possibles peuvent influencer le sens d'un même mot. Avoir autant de dimensions permet donc de ne pas essayer d'écraser toutes ces informations sur les mots dans peu de dimensions.

Heureusement, les identifiants des jetons et leurs dimensions énormes ne sont pas faits à la main. En effet, la machine apprend ces coordonnées par elle-même lors de la phase d'apprentissage.

## Défis de la tokenisation

Comme toutes les langues présentent des défis lors des traductions afin de garder le sens de la phrase, la tokenisation présente elle aussi des défis de traduction de l'humain à la machine et inversement, de la machine à l'humain. Voici les principaux défis :

* **Ambiguïté des frontières et cas limites.** Plusieurs langues possèdent des ponctuations, des apostrophes, des abréviations et/ou des URL dont le découpage est difficile à effectuer ; il faut donc tenir compte de ce que représentent ces ponctuations ou abréviations afin de traduire le plus précisément possible.
* **Déséquilibre entre les langues.** Les algorithmes de sous-mots, comme le *Byte-Pair Encoding*, apprennent leurs fusions à partir d'un corpus d'entraînement. Donc, si une langue est moins représentée dans le corpus ou si cette langue contient plusieurs différences au niveau de l'écriture ou de la morphologie (structure, forme), cette langue est découpée en plus petites parties, ce qui augmente l'utilisation des jetons et est plus cher à traiter.
* **Sensibilité à la casse, aux espaces et aux fautes.** La tokenisation est sensible à la casse, donc une espace ou une majuscule peut modifier les jetons produits et peut aussi modifier la façon dont la machine traite la requête. Les fautes de frappe ou les fautes d'orthographe ainsi que les accents contribuent aussi à influencer les jetons produits ainsi que le traitement de la requête.
* **Problèmes sur les chiffres, le code et les chaînes précises.** À force de découper de façon fréquente, la machine peut effectuer des coupes de façon irrégulière (ex. : `1234` devient `12+34` ou `1+234` au lieu de `1+2+3+4`). Cela complique les manipulations exactes comme les calculs mathématiques ou certains formats structurés.
* **Contrainte de contexte et coût.** Chaque jeton occupe une place et comme mentionné avant, chaque jeton est une donnée qui utilise une ressource. Dans un exemple de LLM, chaque requête dans une même fenêtre représente un ajout au coût du contexte. Souvent, le coût des contextes augmente de façon quadratique à chaque requête. Ces jetons représentent donc un coût, que ce soit sous forme de ressources ou d'argent : il faut payer.

## Conclusion

Finalement, la tokenisation peut être vue comme un *Google Translate* pour les machines. La tokenisation en sous-mots permet un découpage plus efficace des mots afin d'obtenir une meilleure gestion des *tokens*. L'algorithme de *Byte-Pair Encoding* permet le découpage de ces mots. Or, afin de pouvoir obtenir un contexte en raison des différentes langues et sens des mots, un espace vectoriel à plusieurs dimensions est nécessaire afin de pouvoir classer tous les jetons. Malheureusement, comme toutes les autres traductions, la tokenisation présente aussi des obstacles à contourner afin de pouvoir lier l'utilisateur à la machine.

La tokenisation est une étape majeure et centrale au traitement automatique des langues ; il est donc important de la connaître afin de bien pouvoir comprendre le domaine vaste et complexe essayant de répondre à la question : Comment un modèle de langage peut-il comprendre une requête et générer une réponse ?

## Références

Ressource de référence :

| Référence | |
| :--- | :--- |
| Titre | Neural Machine Translation of Rare Words with Subword Units |
| Auteurs | Rico Sennrich, Barry Haddow et Alexandra Birch |
| Provenance | *School of Informatics, University of Edinburgh* (Berlin, Allemagne) |
| Date de publication | août 2016 |
| Publicateur | *Association for Computational Linguistics* |
| URL | https://aclanthology.org/P16-1162/ |

### Autres sources intéressantes

1. https://www.youtube.com/watch?v=nKSk_TiR8YA&t=325s
2. Chaîne YouTube : Matt Pocock (https://www.youtube.com/@mattpocockuk)