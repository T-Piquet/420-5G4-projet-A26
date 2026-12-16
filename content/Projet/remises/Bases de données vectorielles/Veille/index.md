+++
title = "Veille technologique"
weight = 1
+++

<script src="https://polyfill.io/v3/polyfill.min.js?features=es6"></script>
<script id="MathJax-script" async src="https://cdn.jsdelivr.net/npm/mathjax@3/es5/tex-mml-chtml.js"></script>

{{/* source : https://stackoverflow.com/a/68506928 */}}

## Recherche avec le LLM doté d’un accès web

- **Outil utilisé :** `duck.ai`
- **Modèle principal et version :** GPT-6 Luna
- **Mode actif** : Chat > Recherche sur le web

### Prompt #1 : _Qu'est-ce que les bases de données vectorielles en général ?_

{{% expand title="**Réponse de `duck.ai`**" %}}

Une **base de données vectorielle** stocke des représentations numériques — des _vecteurs_ — associées à des contenus comme des textes, des images ou des sons. Ces vecteurs, appelés **embeddings**, sont produits par un modèle d’IA et encodent certaines caractéristiques ou relations de sens du contenu.

Quand on lance une recherche, le système transforme la requête en vecteur, puis retrouve les vecteurs les plus proches selon une mesure de similarité. Cela permet, par exemple, de trouver des documents qui parlent d’un sujet même s’ils n’emploient pas les mêmes mots que la question.

En pratique, une base vectorielle peut aussi conserver des références au contenu original et des métadonnées — comme la date ou la catégorie — pour filtrer les résultats. On l’utilise notamment pour la recherche sémantique, les recommandations et la récupération de documents qui fournissent du contexte à un assistant IA (RAG).

En bref : une base classique retrouve souvent des correspondances exactes ou structurées; une base vectorielle aide à retrouver des éléments **proches par leur représentation**, souvent par leur sens. Les deux approches peuvent être combinées.

- Source # 1 : <https://weaviate.io/blog/what-is-a-vector-database>

- Source # 2 : <https://www.oracle.com/database/vector-search/>

- Source # 3 : <https://labelbox.com/blog/how-vector-similarity-search-works/>

> [!NOTE]
>
> #### Audit des citations (Prompt #1)
>
> L'IA résume bien les points qui concernent le prompt dans l'article de la [source #1](https://weaviate.io/blog/what-is-a-vector-database). Elle mentionne bien que la base de données vectorielles indexe et stocke _également_ les données structurées et les données non structurées. La base de données vectorielle ne stocke donc pas que les représentations vectorielles des données, mais elle stocke les données telles qu'entrées aussi selon la source #1.
>
> En ce qui concerne la [source #2](https://www.oracle.com/database/vector-search/), l'IA n'en diverge pas nécessairement, mais ne mentionne pas le fait que les données sont représentées par des vecteurs _dont chaque caractéristique est représentée par une valeur numérique_. On pourrait donc dire que chaque dimension du vecteur représente une caractéristique de la donnée.
>
> Puis, l'agent résume bien aussi la [source #3](https://labelbox.com/blog/how-vector-similarity-search-works/), cependant il ne mentionne pas le fait que l'indexation se produit après la transformation des données en vecteur. C'est-à-dire que ce sont les vecteurs qui sont indexés.

{{% /expand %}}

### Prompt #2 : _En quoi les bases de données vectorielles diffèrent des bases de données relationnelles/traditionnelles en général ?_

{{% expand title="**Réponse de `duck.ai`**" %}}

La différence principale tient à **la façon dont on retrouve les données**.

| Aspect                   | Base relationnelle (ex. SQL)                                            | Base vectorielle                                                                 |
| ------------------------ | ----------------------------------------------------------------------- | -------------------------------------------------------------------------------- |
| **Données privilégiées** | Lignes et colonnes structurées : clients, commandes, dates, montants    | Vecteurs numériques représentant du texte, des images ou d’autres contenus       |
| **Recherche**            | Conditions précises : égalité, intervalle, filtres, jointures           | Similarité : éléments dont les vecteurs sont les plus proches d’une requête      |
| **Résultats**            | Enregistrements qui satisfont exactement les critères                   | Résultats classés par proximité, parfois trouvés par une recherche approximative |
| **Usages typiques**      | Transactions, inventaires, comptes, rapports et relations entre entités | Recherche sémantique, recommandations et récupération de contexte pour l’IA      |

Par exemple, une base relationnelle répond bien à **« commandes passées par ce client en octobre »**. Une base vectorielle aide plutôt à répondre à **« quels documents parlent de modifier un mot de passe ? »**, même si ces documents emploient d’autres termes.

**Elles ne se remplacent donc pas nécessairement** : une base relationnelle est souvent le bon choix pour les données opérationnelles et les requêtes exactes; une base vectorielle sert quand la recherche par similarité est importante. Un même système peut utiliser les deux, ou une base relationnelle dotée d’une extension de recherche vectorielle.

- Source # 1 : <https://www.ibm.com/think/topics/rag-vector-database>

- Source # 2 : <https://redis.io/blog/vector-database-use-cases/>

- Source # 3 : <https://www.couchbase.com/blog/vector-database-use-cases-2/>

> [!NOTE]
>
> #### Audit des citations (Prompt #2)
>
> L'IA résume bien les points qui concernent le prompt dans l'article de la [source #1](https://www.ibm.com/think/topics/rag-vector-database). Surtout en mentionnant le fait que la BD vectorielle est plus avantageuse dans un contexte où l'information est vaste et dynamique, comme en recherche.
>
> En ce qui concerne la [source #2](https://redis.io/blog/vector-database-use-cases/), l'IA n'a pas négligé de mentionner qu'effectivement, les bases de données traditionnelles sont plus utiles pour les cas où l'on recherche des valeurs exactes, mais elles deviennent moins pratiques lorsque l'on veut chercher par le sens de la donnée.
>
> Puis, l'agent résume bien aussi la [source #3](https://www.couchbase.com/blog/vector-database-use-cases-2/). Cette source mentionne un bel exemple qui n'a pas été relevé par l'IA : avec une base de données traditionnelle, une requête pour chercher « voiture » ne retournera que des données concernant des voitures, mais pas des automobiles. Avec une base de données vectorielles, on trouvera les données, car le _sens_ de « voiture » et « automobile » est extrêmement similaire.

{{% /expand %}}

### Prompt #3 : Pourquoi utiliser une base de données vectorielles ? Dans quels contextes ?

{{% expand title="**Réponse de `duck.ai`**" %}}

On utilise une base vectorielle quand on veut retrouver des éléments **par ressemblance de sens ou de contenu**, plutôt que par correspondance exacte. Elle est particulièrement utile si les gens formulent leurs recherches de façons différentes ou si les données sont difficiles à organiser en catégories fixes.

Quelques contextes courants :

- **Recherche sémantique** : retrouver des documents pertinents même s’ils n’emploient pas les mêmes mots que la requête.
- **Assistants IA avec RAG** : chercher dans des documents internes ou spécialisés, puis fournir ces passages à un modèle pour qu’il réponde en s’appuyant dessus. Une base vectorielle peut aider, mais le RAG peut aussi combiner recherche par mots-clés et autres méthodes.
- **Recommandations** : proposer des articles, produits ou contenus proches d’un élément consulté ou des préférences d’un utilisateur.
- **Recherche multimodale** : retrouver des images, sons ou textes similaires à un exemple fourni.
- **Détection de ressemblances** : repérer des doublons ou des éléments inhabituels par rapport à un ensemble de références.

Ce n’est pas automatiquement le meilleur choix. Pour des requêtes exactes — retrouver une commande par son numéro, calculer un solde, gérer des transactions — une base relationnelle est généralement plus adaptée. Pour beaucoup d’applications, les deux se complètent : la base relationnelle conserve les données de référence, tandis que la recherche vectorielle sert à trouver des contenus pertinents.

En pratique, envisagez une base vectorielle si la recherche par sens apporte un bénéfice mesurable et si votre système existant ne répond pas déjà assez bien au besoin. Le modèle qui crée les vecteurs et la qualité de l’indexation influencent beaucoup la pertinence des résultats.

- Source # 1 : <https://unstructured.io/insights/vector-embeddings-the-key-to-better-search-relevance>

- Source # 2 : <https://www.pinecone.io/learn/vector-search-filtering/>

- Source # 3 : <https://www.elastic.co/search-labs/blog/vector-search-filtering>

> [!NOTE]
>
> #### Audit des citations (Prompt #3)
>
> L'IA mentionne bien les points pertinents qui concernent le prompt dans l'article de la [source #1](https://unstructured.io/insights/vector-embeddings-the-key-to-better-search-relevance). Surtout en mentionnant que les BD vectorielles ne sont pas nécessairement appropriées pour des recherches par mots-clés exacts. C'est-à-dire qu'elles ont leurs manquements dans cet aspect de recherche par exactitude, plutôt que par similitude.
>
> En ce qui concerne la [source #2](https://www.pinecone.io/learn/vector-search-filtering), l'agent a bien relevé de cet article que les BD vectorielles sont utiles pour les recommandations entre autres.
>
> Puis, la [source #3](https://www.elastic.co/search-labs/blog/vector-search-filtering) parle en détail de comment les données peuvent être filtrées dans un contexte de BD vectorielle (tout comme dans la source #2 d'ailleurs). Ce n'est pas abordé dans la réponse, mais par le fait que c'est un processus parfois complexe, cela peut expliquer la recommandation de l'IA de n'envisager une base vectorielle que si la recherche par sens apporte un bénéfice mesurable.

{{% /expand %}}

### Prompt #4 : Comment insere-t-on des données dans une base de données vectorielles ?

{{% expand title="**Réponse de `duck.ai`**" %}}

Le plus souvent, on n’insère pas seulement le texte brut : on le transforme d’abord en **vecteur (embedding)**, puis on enregistre ce vecteur avec un identifiant et, éventuellement, le texte ou des métadonnées associées.

Le processus typique est le suivant :

1. **Préparer les données** : nettoyer les documents et, s’ils sont longs, les découper en passages cohérents.
2. **Créer les embeddings** : envoyer chaque passage à un modèle d’embeddings, qui renvoie une liste de nombres. Le même modèle doit ensuite servir à vectoriser les requêtes de recherche.
3. **Enregistrer les enregistrements** : transmettre à la base un identifiant stable, le vecteur et les métadonnées utiles — par exemple le titre, la source, la date ou les droits d’accès. Le texte peut être conservé dans les métadonnées ou dans une autre base, liée par l’identifiant.
4. **Insérer ou mettre à jour** : beaucoup de systèmes proposent une opération appelée _upsert_; elle ajoute un enregistrement ou met à jour celui qui porte déjà le même identifiant.

Pour un document découpé en passages, chaque passage reçoit généralement son propre identifiant et son propre vecteur. Il faut aussi prévoir comment supprimer ou actualiser les anciens passages lorsque le document source change.

Schématiquement :

```text
document → passages → embeddings → {identifiant, vecteur, métadonnées} → base vectorielle
```

Les appels précis dépendent de la base et de la bibliothèque choisies. Si vous me dites laquelle vous utilisez — par exemple PostgreSQL avec une extension vectorielle ou un service spécialisé — je peux montrer la forme d’insertion adaptée.

- Source # 1 : <https://docs.oracle.com/en/cloud/paas/autonomous-vector-database/vecdb/upsert-records.html>

> [!NOTE]
>
> #### Audit des citations (Prompt #4)
>
> L'IA parle bien de l'opération `upsert` qu'aborde la [source #1](https://docs.oracle.com/en/cloud/paas/autonomous-vector-database/vecdb/upsert-records.html). Cependant, l'agent ne mentionne pas que cette opération peut prendre des vecteurs _et_ du texte comme paramètres.

{{% /expand %}}

### Prompt #5 : Comment fait-on des requêtes auprès de base de données vectorielles ?

{{% expand title="**Réponse de `duck.ai`**" %}}

Une requête vectorielle suit généralement ces étapes :

1. **Transformer la question en vecteur** avec le même modèle d’embeddings que celui utilisé pour indexer les données.
2. **Chercher les vecteurs les plus proches** dans la base, selon une mesure comme la similarité cosinus ou la distance euclidienne.
3. **Limiter et filtrer les résultats** : par exemple, demander les 5 passages les plus pertinents (`top_k = 5`) dans une catégorie ou une période donnée.
4. **Récupérer les contenus associés** — texte, identifiant et métadonnées — puis, si nécessaire, les transmettre à une autre étape, comme un modèle génératif.

Schématiquement :

```text
question → embedding de la question → recherche des voisins proches
         → top-k résultats + filtres → contenus correspondants
```

La requête peut donc associer **similarité vectorielle** et **filtres classiques** : « trouve les passages proches de cette question, mais seulement dans les documents publiés cette année ». Les filtres peuvent être appliqués avant ou pendant la recherche, selon la base; leur prise en charge et leur effet sur le nombre de résultats varient.

À noter : une recherche vectorielle renvoie des éléments **proches selon le modèle**, pas nécessairement la réponse exacte. Pour une recherche plus précise, on peut combiner vecteurs et mots-clés, puis éventuellement reclasser les résultats.

- Source # 1 : <https://unstructured.io/insights/vector-embeddings-the-key-to-better-search-relevance>

- Source # 2 : <https://www.pinecone.io/learn/vector-search-filtering/>

- Source # 3 : <https://www.elastic.co/search-labs/blog/vector-search-filtering>

> [!NOTE]
>
> #### Audit des citations (Prompt #5)
>
> L'agent résume bien les étapes détaillées dans la [source #1](https://unstructured.io/insights/vector-embeddings-the-key-to-better-search-relevance) en ce qui concerne la recherche dans une base de données vectorielles. Le découpage des données n'est pas mentionné, car cela concerne la préparation des données pour l'insertion et non les requêtes auprès de la BD.
>
> Par ailleurs, l'agent résume bien l'essence de la [source #2](https://www.pinecone.io/learn/vector-search-filtering/) en ce qui concerne les filtres : ils peuvent effectivement être appliqués avant ou pendant la recherche.
>
> Cependant, l'agent n'est pas nécessairement précis sur la raison d'utiliser des filtres en BD vectorielles, raison qui est détaillée dans la [source #3](https://www.elastic.co/search-labs/blog/vector-search-filtering). En fait, les filtres sont nécessaires pour que le retour d'une requête faite auprès d'une base de données vectorielles ne soit pas juste toutes sortes de contenus en rapport avec la requête, mais plutôt du contenu correspondant aux critères pertinents de la requête. Un exemple de filtre de boutique en ligne me vient à l'esprit. Si cet exemple se révèle pertinent en ce qui concerne les filtres, je le mentionnerai dans les notes de cours afin de vulgariser ce concept.

{{% /expand %}}

### Prompt #6 : Quand l'IA intervient-il dans cette technologie ?

{{% expand title="**Réponse de `duck.ai`**" %}}

L’IA intervient surtout **avant et autour de la base**, pas forcément dans la base elle-même :

1. **À l’indexation**, un modèle d’IA transforme chaque texte, image ou autre contenu en vecteur (_embedding_).
2. **À la recherche**, le même type de modèle transforme la question de l’utilisateur en vecteur. La base compare alors ce vecteur à ceux qu’elle stocke — cette comparaison de proximité est généralement un calcul mathématique, pas une réponse générée par l’IA.
3. **Facultativement**, un autre modèle peut réordonner les résultats pour mieux faire ressortir les passages pertinents.
4. **Dans un système RAG**, un modèle génératif peut ensuite lire les passages retrouvés et rédiger une réponse à partir de ceux-ci.

Donc, la base vectorielle sert principalement à **stocker et retrouver** les vecteurs; les modèles d’IA les créent et peuvent exploiter les résultats. Une recherche vectorielle peut aussi être utilisée sans modèle génératif, par exemple pour trouver des documents similaires.

- Source # 1 : <https://www.ibm.com/think/topics/rag-vector-database>

- Source # 2 : <https://ubuntu.com/blog/hybrid-search-and-reranking-a-deeper-look-at-rag>

> [!NOTE]
>
> #### Audit des citations (Prompt #6)
>
> L'agent a bien raison d'affirmer que dans un système RAG, l'IA intervient _après_ le retour de réponse à la requête faite auprès de la BD selon la [source #1](https://www.ibm.com/think/topics/rag-vector-database) et il a bien raison de dire que c'est une intervention propre au RAG, car ce ne sont pas toutes les bases de données vectorielles qui font partie d'un système RAG qui bonifie effectivement un modèle d'IA génératif selon la source #1.
>
> L'agent a également raison d'expliquer que l'IA intervient à l'étape de l'embedding, cependant il groupe l'embedding et l'indexation ensemble. Ce n'est pas nécessairement faux, mais selon la [source #2](https://ubuntu.com/blog/hybrid-search-and-reranking-a-deeper-look-at-rag), l'indexation se fait sur les vecteurs, et donc après la transformation des données en vecteurs. L'agent ne néglige pas de mentionner que l'IA intervient aussi pour transformer également la question de l’utilisateur en vecteur. C'est très important selon la source #2. Cependant, l'agent ne mentionne pas que le modèle d'embedding qui a été utilisé pour créer les vecteurs dans la BD doit être le même utilisé pour retourner les données en réponse à la question de l'utilisateur, car chaque modèle a sa propre façon d'associer des nombres au sens des données.

{{% /expand %}}

### Prompt #7 : Quel est le mécanisme derrière le _embedding_ ?

{{% expand title="**Réponse de `duck.ai`**" %}}

Pour du texte, un modèle d’embedding transforme une phrase en une liste de nombres qui sert de **représentation compacte** de son contenu. Le mécanisme, en simplifié :

1. **Découpage en tokens** : le texte est séparé en mots ou fragments de mots.
2. **Calcul par le modèle** : un réseau neuronal traite ces tokens et leur contexte, puis combine les informations apprises pendant son entraînement.
3. **Production du vecteur** : le modèle renvoie une suite de nombres, par exemple `[0,12, -0,34, 0,56, …]`.
4. **Comparaison** : on mesure la proximité entre vecteurs. Des textes qui se ressemblent selon ce que le modèle a appris tendent à être proches dans cet espace numérique.

Pendant l’entraînement, le modèle apprend à représenter les éléments utiles à sa tâche. Par exemple, des méthodes d’apprentissage rapprochent des éléments jugés similaires et éloignent ceux jugés différents. Les coordonnées du vecteur ne correspondent généralement pas à des étiquettes simples comme « sujet » ou « ton » : le sens est réparti dans l’ensemble du vecteur.

Une nuance importante : l’embedding ne constitue pas une compréhension humaine du texte. C’est une représentation numérique apprise; sa qualité dépend du modèle, de ses données d’entraînement et de la tâche visée. **Le même texte peut aussi produire des vecteurs différents selon le modèle utilisé.**

- Source # 1 : <https://developers.google.com/machine-learning/crash-course/embeddings>

- Source # 2 : <https://stackoverflow.blog/2023/11/09/an-intuitive-introduction-to-text-embeddings/>

> [!NOTE]
>
> #### Audit des citations (Prompt #7)
>
> L'agent a beaucoup résumé les parties pertinentes du prompt de la [source #1](https://developers.google.com/machine-learning/crash-course/embeddings), mais le résumé n'est pas erroné selon la source. Les dimensions des vecteurs ne sont effectivement pas toujours aussi claires que des caractéristiques que l'humain aurait choisies lui-même. En fait, généralement, le professionnel qui entraîne une machine ne choisirait que le nombre de dimensions. Habituellement, pour l'embedding, la définition des dimensions appartient à la machine, selon les données qui sont entrées. La source #1 est excellente et de grande valeur pédagogique.
>
> L'agent a également beaucoup résumé la [source #2](https://stackoverflow.blog/2023/11/09/an-intuitive-introduction-to-text-embeddings/), source qui reprend bien l'idée énoncée dans sa réponse. Effectivement, lorsque l'on veut faire de l'embedding sur un texte, il y a bien le découpage, le calcul par réseau neuronal, la transformation en vecteur et la mesure de la proximité entre les vecteurs. Cette source est aussi une excellente vulgarisation de l'embedding et prend l'exemple suivant pour illustrer les calculs arithmétiques sur les vecteurs : `roi - homme + femme ≈ reine`.

{{% /expand %}}

### Prompt #8 : Quel est le mécanisme derrière les recherches effectuées dans la base de données ?

{{% expand title="**Réponse de `duck.ai`**" %}}

Quand une recherche est lancée, la base compare le **vecteur de la requête** aux vecteurs enregistrés et renvoie les plus proches selon une mesure choisie, par exemple la distance cosinus ou euclidienne. Elle associe ensuite ces vecteurs aux contenus correspondants (documents, images, métadonnées).

Avec peu de données, elle peut comparer la requête à **tous** les vecteurs. À grande échelle, elle utilise souvent un index de recherche approximative pour examiner rapidement un sous-ensemble de candidats. Par exemple, HNSW navigue dans un graphe de vecteurs voisins; IVF répartit les vecteurs en groupes et cherche d’abord dans les groupes les plus prometteurs. Ces méthodes accélèrent la recherche, au prix possible de manquer certains voisins très proches.

Enfin, la base peut appliquer des filtres — comme une catégorie, une date ou un accès autorisé — puis classer les candidats et retourner les _k_ meilleurs résultats. En résumé : **représenter la requête en vecteur → repérer des candidats proches → filtrer et classer → renvoyer les contenus associés**.

- Source # 1 : <https://fit.neu.edu.vn/en/post/hnsw-approximate-nearest-neighbor-search-for-vector-databases>

- Source # 2 : <https://milvus.io/blog/understanding-ivf-vector-index-how-It-works-and-when-to-choose-it-over-hnsw.md>

> [!NOTE]
>
> #### Audit des citations (Prompt #8)
>
> L'agent a beaucoup résumé le concept de HNSW (Hierarchical Navigable Small World) de la [source #1](https://fit.neu.edu.vn/en/post/hnsw-approximate-nearest-neighbor-search-for-vector-databases), mais l'idée reste cohérente avec la source qui entre beaucoup plus en détail dans le concept.
>
> L'agent a également beaucoup résumé le concept d'IVF (Inverted File) de la [source #2](https://milvus.io/blog/understanding-ivf-vector-index-how-It-works-and-when-to-choose-it-over-hnsw.md), mais l'idée reste cohérente avec la source qui entre beaucoup plus en détail dans le concept.
>
> L'IVF et le HNSW sont effectivement tous deux des index de recherche approximative qui sont utiles quand la comparaison vecteur par vecteur se révèle inefficace, selon les sources #1 et #2. La source #1 élabore quelque peu sur son efficacité.

{{% /expand %}}

### Prompt #9 : Quels sont les mathématiques derrière cette technologie ?

{{% expand title="**Réponse de `duck.ai`**" %}}

Les mathématiques reposent surtout sur **la géométrie des vecteurs**, puis sur des méthodes pour chercher efficacement parmi beaucoup de vecteurs.

1. **Représenter un élément par un point**  
   Un embedding est un vecteur de \(d\) nombres, par exemple \(\mathbf{x}=(x_1,\ldots,x_d)\). On peut le voir comme un point dans un espace à \(d\) dimensions. Les dimensions n’ont généralement pas d’interprétation humaine simple.

2. **Mesurer la proximité entre deux vecteurs**  
   La base compare le vecteur de la question \(\mathbf{q}\) à ceux des documents. Les mesures courantes sont :
   - **Distance euclidienne** : \(\|\mathbf{q}-\mathbf{x}\|\_2\), la distance en ligne droite entre deux points.
   - **Similarité cosinus** : \(\frac{\mathbf{q}\cdot\mathbf{x}}{\|\mathbf{q}\|\,\|\mathbf{x}\|}\), qui compare surtout leur direction.
   - **Produit scalaire** : \(\mathbf{q}\cdot\mathbf{x}=\sum_i q_i x_i\), qui tient compte de l’alignement et de la longueur des vecteurs.

   La base classe les résultats selon la mesure choisie. Pour une distance, les valeurs les plus petites sont généralement préférées; pour une similarité, ce sont les plus grandes.

3. **Trouver les meilleurs résultats**  
   Le principe consiste à chercher les \(k\) vecteurs les plus proches — les _k plus proches voisins_. On peut comparer la requête à tous les vecteurs, ou utiliser un index approximatif qui explore moins de candidats pour accélérer la recherche, avec un compromis possible sur la précision.

La qualité du résultat dépend donc de deux choses : **la qualité des embeddings**, qui place les contenus dans cet espace, et **la mesure/index de recherche**, qui détermine quels voisins sont retournés. La proximité mathématique indique une ressemblance selon le modèle; elle ne garantit pas à elle seule que le résultat soit vrai ou pertinent.

- Source # 1 : <https://docs.cloud.google.com/spanner/docs/find-k-nearest-neighbors>

- Source # 2 : <https://www.pinecone.io/learn/vector-similarity/>

- Source # 3 : <https://weaviate.io/blog/distance-metrics-in-vector-search>

> [!NOTE]
>
> #### Audit des citations (Prompt #9)
>
> L'agent a mentionné toutes les mesures courantes de distance entre vecteurs mentionnées dans la [source #1](https://docs.cloud.google.com/spanner/docs/find-k-nearest-neighbors) mais ne mentionne pas _K plus proches voisins (KNN)_. Peut-être parce que ce n'est pas un calcul mathématique direct sur les vecteurs, c'est un algorithme.
>
> La [source #2](https://www.pinecone.io/learn/vector-similarity/) corrobore les mesures courantes de distance entre vecteurs mentionnées dans la source #1 et confirme les formules que l'agent associe à chacune d'elles.
>
> La [source #3](https://weaviate.io/blog/distance-metrics-in-vector-search) présente aussi les mêmes mesures courantes de distance entre vecteurs mentionnées dans les sources #1 et #2. Elle mentionne aussi une autre mesure : la distance de Manhattan qui est la somme des différences entre chaque dimension d'un vecteur.

{{% /expand %}}

## Comparaison méthodologique

Les synthèses offertes par l'agent à chacun de mes prompts m'ont permis d'avoir rapidement une idée de base sur les concepts derrière les bases de données vectorielles. Cela m'a permis de ne pas perdre le fil de mes pensées par rapport aux questionnements supplémentaires que j'aurais pu avoir sur le sujet. Ainsi, cette forme de recherche est excellente pour obtenir une idée globale d'un concept.

Une recherche manuelle directe peut prendre plus de temps, car il y a plus d'étapes entre la question et la réponse. Avec une recherche manuelle, il faut d'abord trier une liste de sources, déterminer laquelle semble la plus pertinente, puis parcourir la source en quête de la réponse à sa question. Cela n'est pas mauvais, le seul côté négatif à cela est le temps significativement plus important pour faire la recherche. Cependant, en parcourant document après document avec une recherche manuelle, l'on trouve parfois des informations qui ne répondent pas nécessairement à notre question, mais qui sont tout de même très pertinentes, ce qui enrichit davantage notre connaissance du sujet. Alors qu'avec la recherche par requête auprès d'un agent, on obtient directement la réponse à sa question. Ainsi, rares sont les fois où l'on découvre des informations extérieures à nos questions qui peuvent pourtant être bien enrichissantes.

En faisant l'audit des sources, l'on remarque aussi que l'agent simplifie et résume beaucoup les informations qu'il trouve sur Internet. Cela peut être pratique lorsqu'on ne veut que rapidement une réponse sur un concept, pour taire sa curiosité ou bien avoir une idée globale, cependant cela ne suffit pas pour _maîtriser_ un sujet. En effet, c'est l'agent qui décide de ce qu'il ne mentionnera pas dans sa synthèse. C'est vrai que cela permet d'obtenir une synthèse très facile à comprendre, cependant l'agent néglige souvent de mentionner des détails qui sont pertinents à notre recherche, comme j'ai pu l'observer lors de l'audit des sources. Certaines illustrations, certains exemples et certains concepts peuvent être sautés, sans que nous ayons le choix de décider s'ils nous sont pertinents. Alors que lorsque l'on parcourt une source pour chercher une réponse à notre question, nous avons le contrôle sur ce dont nous tiendrons compte ou pas, ce qui permet d'éviter de négliger des idées qui étaient peut-être clés à notre recherche sur le sujet.

En somme, la recherche par requête n'est pas du tout mauvaise, et se révèle extrêmement efficace. Toutefois, il est impératif de faire un travail approfondi pour valider les sources auxquelles les réponses de l'agent nous réfèrent. C'est ainsi que l'on profitera _également_ des bienfaits de la recherche manuelle, ces bienfaits étant, entre autres, d'obtenir une compréhension plus vaste du sujet que l'on étudie ainsi qu'un maîtrise plus ferme. En fait, l'IA est un excellent outil pour démarrer la recherche, mais elle ne peut pas remplacer la réflexion dont nous avons besoin pour comprendre, d'où l'importance de combiner la recherche manuelle avec la recherche par requête auprès d'un agent IA.

## Source pivot

Il y a un site qui a été repris plus de fois que les autres dans les réponses de l'agent IA : c'est [pinecone.io](https://www.pinecone.io/learn/), qui a été cité pour les questions en rapport avec le filtrage et la similarité entre vecteurs. Cependant, l'agent a utilisé plusieurs sources pour former l'ensemble de ses requêtes.

Par contre, l'IA a dû reprendre assez souvent le concept général des bases de données vectorielles en répondant à mes questions. La source qui correspond le mieux à toutes ces synthèses est l'article de fond de [Weaviate](https://weaviate.io/blog/what-is-a-vector-database). C'est un document de référence très complet, car il couvre en détail la majorité des principes abordés dans tous mes prompts, c'est-à-dire l'embedding, la recherche sémantique, la mesure de distance entre vecteurs, le RAG, l'indexation, les cas d'utilisation, etc.

## Corpus des notes de cours

- [**Google for Developers | Machine Learning Crash Course**](https://developers.google.com/machine-learning/crash-course/embeddings/embedding-space?hl=fr) : Bonne vulgarisation de l'embedding, tout en restant bien détaillée. Ce cours utilise des exemples qu'il serait pertinent de reprendre dans les notes à titre d'illustrations.
- [**Stack Overflow Blog — An intuitive introduction to text embeddings**](https://stackoverflow.blog/2023/11/09/an-intuitive-introduction-to-text-embeddings/) : Bonne vulgarisation de l'embedding également, qui complète bien le cours précédent en termes de variété d'illustrations pour expliquer le concept d'embedding.
- [**Pinecone — The Missing WHERE Clause in Vector Search**](https://www.pinecone.io/learn/vector-search-filtering/) : Article très complet, avec des illustrations et des schémas parlants. Il sera la source principale pour le concept de filtrage.
- [**Unstructured | Vector Embeddings: The Key to Better Search Relevance**](https://unstructured.io/insights/vector-embeddings-the-key-to-better-search-relevance) : Article très explicite sur la suite des étapes d'une recherche en base de données vectorielles. Il sera utile pour clarifier l'ordre exact des processus effectués dans une base de données vectorielle.
- [**Milvus — Understanding IVF Vector Index: How It Works and When to Choose It Over HNSW**](https://milvus.io/blog/understanding-ivf-vector-index-how-It-works-and-when-to-choose-it-over-hnsw.md) : Explications concrètes et illustrées de l'indexation ainsi qu'une comparaison intéressante entre HNSW et IVF qui sera à aborder dans les notes de cours. Cet article sera la source principale pour l'indexation.
- [**Weaviate — What Is a Vector Database? Similarity Search & Semantic Search for AI**](https://weaviate.io/blog/what-is-a-vector-database) : Retenue comme guide (source pivot) pour structurer l'ensemble du cours et pour introduire le sujet, puisqu'elle aborde l'ensemble des notions qui seront détaillées dans les notes en rapport avec les BD vectorielles.

## Sources des communautés BD vectorielles

- [**Reddit : r/vectordatabase**](https://www.reddit.com/r/vectordatabase/) : Toutes discussions en lien avec les bases de données vectorielles.
- [**pinecone.io : Forums**](https://community.pinecone.io/) : Surtout utilisé pour discuter de problèmes techniques en BD vectorielles (en migration vers Discord).
- [**YouTube | Data Science Dojo : Liste de lecture**](https://www.youtube.com/playlist?list=PL8eNk_zTBST-V2MnYQED-Jd93ZPCb0Wrl) : Série de vidéos pédagogiques sur le sujet des BD vectorielles.
- [**YouTube | Weaviate : Chaîne**](https://www.youtube.com/@Weaviate) : Podcasts et capsules vidéos. Concerne les actualités comme des explications de concepts.
