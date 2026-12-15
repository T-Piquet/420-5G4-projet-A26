+++
title = "Veille technologique"
weight = 1
+++

# Information sur l'outil utilisé

|Infos ||
|---|---|
|**Fournisseur**         | Google |
|**Famille de modèle**   | Gemini (interface web) |
|**Version**             | Non communiquée / routage automatique |
|**Mode actif**          | Mode Auto(version gratuite) |

# Requête initiale

Cartographie moi ce sujet: Comment les llm nous comprennent avec l'usage des tokens? Je voudrai une réponse que tu prend à partir d'une recherche web et donne moi les sources.

# Résultat généré

## Cartographie : Comment les LLM comprennent le texte grâce aux tokens

### 1. La Tokenisation : Découper le texte en sous-mots

Plutôt que de traiter chaque mot comme une unité indivisible (ce qui échoue sur les mots rares ou inconnus), les modèles de langage segmentent le texte en **sous-mots** (*subword units*) grâce à des algorithmes comme le **Byte-Pair Encoding (BPE)** *(Sennrich et al., 2015)*.

* **Principe :** L'algorithme part des caractères individuels et fusionne de manière itérative les paires de symboles les plus fréquentes dans le corpus d'entraînement *(Sennrich et al., 2015)*.
* **Avantage :** Les mots courants restent entiers, tandis que les mots rares ou composés sont décomposés en racines et affixes connus, permettant un vocabulaire de taille fixe sans mots « hors-vocabulaire » *(Sennrich et al., 2015)*.
* **Conversion :** Chaque segment est remplacé par son identifiant numérique entier dans le dictionnaire du modèle.

### 2. L'Embedding : Projeter les tokens dans un espace sémantique

Un identifiant numérique brut n'indique aucune ressemblance entre deux mots. Pour représenter le sens, chaque token est converti en un **vecteur continu** (une liste de nombres décimaux) dans un espace mathématique à plusieurs dimensions *(Mikolov et al., 2013)*.

* **Proximité et analogies :** Les représentations vectorielles apprises sur de grands corpus capturent des similarités syntaxiques et sémantiques mesurables par la distance entre vecteurs (par exemple des relations entre genres, pluriels ou concepts proches) *(Mikolov et al., 2013)*.

### 3. L'Encodage Positionnel : Préserver l'ordre de la séquence

L'architecture **Transformer**, utilisée par les LLM modernes, abandonne le traitement séquentiel (mot par mot) des anciens réseaux récurrents (RNN) pour traiter tous les tokens en parallèle *(Vaswani et al., 2017)*.

* **Repérage spatial :** Comme le traitement parallèle ne connaît pas naturellement l'ordre des tokens, le modèle injecte un **encodage positionnel** (*positional encoding*) aux vecteurs d'entrée afin d'indiquer la position relative ou absolue de chaque token dans la phrase *(Vaswani et al., 2017)*.

### 4. Le Mécanisme d'Attention (*Self-Attention*) : Saisir le contexte

Pour lever les ambiguïtés et relier les mots entre eux quelle que soit leur distance, le Transformer utilise l'attention par produit scalaire mis à l'échelle (*Scaled Dot-Product Attention*) et l'attention multi-têtes (*Multi-Head Attention*) *(Vaswani et al., 2017)*.

* **Requêtes, Clés et Valeurs ($Q, K, V$) :** Chaque vecteur de token est projeté en trois vecteurs : une *Query* (ce qu'il cherche), une *Key* (ce qu'il contient) et une *Value* (l'information qu'il transmet) *(Vaswani et al., 2017)*.
* **Pondération dynamique :** Le modèle calcule le produit scalaire entre la *Query* d'un token et les *Keys* des autres tokens (divisé par $\sqrt{d_k}$), puis applique une fonction *softmax* pour obtenir des poids d'attention. La sortie est une somme pondérée des *Values*, mettant à jour le sens du token selon son contexte exact *(Vaswani et al., 2017)*.
* **Multi-têtes (*Multi-Head*) :** Plusieurs têtes d'attention opèrent en parallèle sur différents sous-espaces de représentation pour capter simultanément des relations grammaticales et sémantiques variées *(Vaswani et al., 2017)*.

### 5. L'Empilement de Couches et la Prédiction

Les sous-couches d'attention sont suivies de réseaux de neurones entièrement connectés (*Feed-Forward Networks*) appliqués à chaque position, le tout empilé sur plusieurs couches successives *(Vaswani et al., 2017)*. À l'issue de la dernière couche, le vecteur final est projeté sur l'ensemble du vocabulaire pour calculer la distribution de probabilité du prochain token.

### Sources scientifiques utilisées

1. **Tokenisation (BPE) :** Sennrich, R., Haddow, B., & Birch, A. (2015 / ACL 2016). *Neural Machine Translation of Rare Words with Subword Units*. arXiv:1508.07909.
2. **Embeddings vectoriels :** Mikolov, T., Chen, K., Corrado, G., & Dean, J. (2013). *Efficient Estimation of Word Representations in Vector Space*. arXiv:1301.3781.
3. **Architecture Transformer, Encodage Positionnel et Self-Attention :** Vaswani, A., Shazeer, N., Parmar, N., Uszkoreit, J., Jones, L., Gomez, A. N., Kaiser, Ł., & Polosukhin, I. (2017). *Attention Is All You Need*. arXiv:1706.03762 (NeurIPS 2017).


# Audit des citations

1. https://aclanthology.org/P16-1162/#:~:text=Its%20influence%20has%20far%20exceeded%20its%20original,Translation%20of%20Rare%20Words%20with%20Subword%20Units.

2. https://arxiv.org/pdf/1301.3781#:~:text=The%20quality%20of%20these%20representations%20is%20measured,from%20a%201.6%20billion%20words%20data%20set.

3. https://arxiv.org/pdf/1706.03762#:~:text=This%20allows%20every%20position%20in%20the%20decoder,the%20previous%20layer%20of%20the%20encoder.%20%E2%80%A2

> dans les 3 citations, le modèle semble se fier aux faits des articles et n'extrapole pas des faits.

# Comparaison méthodologique

Cette synthèse est différente d'une recherche manuelle ainsi qu'une réponse donné par un autre modèle puisque cette outil à utiliser ces documents lors de son apprentissage. Donc l'outil possédait ces infos qui on été revue par ceux qui s'occupe de ce modèle. En d'autres mots, cet outil à déjà possédé ces infos qui ont été vérifier plutôt qu'un module ne possédent pas ces documents qui ferais de la recherche "manuelle" et qui risquerait d'extrapoller des faits pour plaire à son utilisateur.

« j'ai généré cette synthèse directement à partir des connaissances acquises lors de mon entraînement. »

# Source pivot

## Ressource de référence:

|Référence||
|---|---|
|Titre              | Neural Machine Translation of Rare Words with Subword Units |
|Auteurs            | Rico Sennrich and Barry Haddow and Alexandra Birch |
|Provenance         | School of Informatics, University of Edinburgh (Berlin, Allemagne)|
|Date de publication| août 2016 |
|Publicateur        | Association for Computational Linguistics |
|URL                | https://aclanthology.org/P16-1162/ |


# Autres sources intéressante

1. https://www.youtube.com/watch?v=nKSk_TiR8YA&t=325s 
2. Chaîne youtube: Matt Pocock ( https://www.youtube.com/@mattpocockuk )
