+++
title = "Notes de cours"
weight = 3
+++

## Les bases de données vectorielles

### Introduction aux bases de données vectorielles <sup>1</sup> <sup>2</sup> <sup>3</sup>

Les bases de données vectorielles prédatent l'éclosion en popularité de l'IA générative. Contrairement à ce que l'on pourrait penser, c'est une technologie qui n'est pas dépendante de l'IA. Cependant, l'IA rend cette technologie significativement plus efficace, ce qui explique son essor dans le domaine de la science des données depuis quelques années. Sans oublier son expansion commerciale (Pinecone, Weaviate, Qdrant, Milvus, ...).

L'on peut définir les bases de données vectorielles, en termes simplistes, comme étant un système de données qui stocke un ensemble de données en les représentant par des vecteurs multidimensionnels. Ces données ne sont pas obligées d'être du texte. Ces données peuvent aussi être des images, des vidéos, des audios, des documents et plus encore.

En représentant les données par des vecteurs, l'on facilite la recherche _par similarité_ dans la base de données. C'est-à-dire que l'on peut trouver des valeurs dans notre base de données qui _ressemblent_ à notre requête sans exactement y correspondre. Comment? Eh bien, il faut comprendre que la requête est aussi transformée en vecteur. Ainsi, par des calculs de mesure de distances sur les vecteurs, l'on peut trouver les vecteurs les plus proches du vecteur de notre requête. Par conséquent, l'on trouve les données dont la _signification_ est similaire à notre requête.

#### RAPPEL : Qu'est-ce qu'un vecteur ?

Pour pouvoir bien comprendre les bases de données vectorielles, il est impératif de bien saisir ce qu'est un vecteur.

> [!TIP] Un vecteur
> Grandeur orientée caractérisée par sa _**norme**_ (longueur), son _**orientation**_ (direction) ainsi que son _**sens**_ (où est la pointe de la flèche du vecteur).

| Vecteur 2D<sup>4</sup>                                | Vecteur 3D<sup>4</sup>                                                               |
| ----------------------------------------------------------------------- | ------------------------------------------------------------------------ |
| !["vecteur 2D"](visualiser-vecteur-2d.png "Vecteur de deux dimensions") | !["vecteur 3D"](visualiser-vecteur-3d.png "Vecteur de trois dimensions") |

Sachez bien ceci : un vecteur peut avoir **beaucoup plus** de 3 dimensions. Lorsque l'on code un vecteur, on peut le représenter par un tableau dont chaque case représente la valeur numérique de chacune des dimensions du vecteur. On appelle ces valeurs numériques les **composantes** du vecteur. C'est avec les composantes des vecteurs que nous représenterons les vecteurs dans le cadre de ces notes de cours.

```python
vecteurA = [2, 3] # [valeur axe X, valeur axe Y]
vecteurV = [2, 4, 3] # [valeur axe X, valeur axe Y, valeur axe Z]
```

#### Les définitions

| Terme               | Définition                                                                                                      |
| ------------------- | --------------------------------------------------------------------------------------------------------------- |
| Embedding           | Formatage de données compréhensibles à l'humain en données compréhensibles pour une machine.                    |
| Embedding vecteur   | Formatage de données compréhensibles à l'humain en vecteurs.                                                    |
| Base de données     | Ensemble de données regroupées de manière organisée. On y fait des requêtes afin d'interagir avec elle.         |
| RAG agentique       | _Retrieval augmented generation_ : Récupération des données pertinentes pour ajouter du contexte à un agent IA. |
| Mesures de distance | En calcul vectoriel, c'est un calcul qui permet de déterminer la distance qui sépare deux vecteurs.             |

### Les bases de données traditionnelles et les bases de données vectorielles

#### Quelle est la différence ?<sup>3</sup>

Vous êtes déjà familiers avec les bases de données et vous savez déjà comment y stocker des données ainsi que comment y faire des requêtes. Cependant, vous ne travaillez probablement pas avec des bases de données vectorielles dans le cadre de vos projets dans ce programme. Vous travaillez sur des bases de données traditionnelles, où les données sont typiquement stockées telles qu'elles ont été entrées (selon le type défini de chaque colonne), sauf dans certains cas comme les mots de passe ou les images, où l'on utilise respectivement le hachage ou des données binaires. Vos données sont alors stockées selon une structure bien précise avec des colonnes définies. Puis, lorsque vous faites des requêtes, vous entrez des critères spécifiques et, en retour, vous obtenez des données qui y correspondent strictement.

En revanche, une base de données vectorielles ne stocke typiquement pas des données structurées et ne se limite pas à stocker les données telles qu'elles ont été entrées seulement. Une base de données vectorielle va aussi stocker le embedding des données entrées. Ainsi, la base de données vectorielle stocke des vecteurs, et pas n'importe lesquels, mais plutôt ceux qui représentent les données qui ont été insérées dans la base de données. Mais pourquoi faire ? Pourquoi y stocker des vecteurs ? En fait, cela permet de faire des recherches par similarité, plutôt que par mot-clé.

!["Types de recherche"](https://weaviate.io/assets/images/Traditional_Search_X_Vector_Search-ec0fdcddf8c7b8d155fc28abd0399a72.jpg "Recherche sémantique vs recherche traditionnelle") 
<sup>3</sup>

Prenons un exemple afin que vous puissiez faire la distinction entre la recherche par similarité et la recherche par mot-clé. La recherche par similarité s'apparente aux recherches que vous faites sur _Google_. Si vous tapez « école francophone », vous n'obtiendrez pas uniquement des pages contenant exactement ces deux mots, mais aussi des résultats évoquant « lycée », « collège », « français », « établissement » ou « enseignement ». On cherche ici par sens, par similarité. Tandis qu'une recherche par mot-clé ressemble davantage à lorsque vous faites `ctrl+F` sur une page où vous tapez « école » : seuls les extraits contenant explicitement ce mot ressortiront.

Maintenant, comment savoir quand utiliser la base de données vectorielle plutôt que la traditionnelle ? C'est ce que nous verrons dans la prochaine section.

#### Lequel utiliser ?

Pour savoir quand utiliser une base de données vectorielle plutôt qu'une base de données traditionnelle, il faut tout simplement se demander ce que l'on veut faire avec les données qui y seront stockées.

Si vous avez besoin que votre base de données vous retourne des données spécifiques lorsque vous l'interrogez, comme nous l'avons vu précédemment, il n'est pas nécessaire d'envisager une base de données vectorielle. Par ailleurs, si vos données doivent être stockées selon une structure bien précise, il vaut mieux utiliser une base de données traditionnelle. Par contre, **si vous avez besoin que votre base de données vous retourne des données qui sont dans la même veine que votre requête, sans y correspondre exactement**, la base de données vectorielle peut être pertinente dans votre cas. _Surtout si vous voulez stocker un volume important de données_. C'en est par exemple souvent le cas dans les systèmes RAG.

Cependant, si vous choisissez d'utiliser une base de données vectorielle, assurez-vous que vous en avez absolument besoin, car, comme nous le verrons dans le chapitre suivant, c'est une base de données parfois plus complexe et qui demande _généralement_ plus de ressources qu'une base de données traditionnelle.

> [!IMPORTANT]
> Retenez bien ceci : l'un n'est pas meilleur que l'autre. _Tout dépend des besoins d'utilisation._

#### Combinaison des bases de données traditionnelles et des bases de données vectorielles

Parfois, les besoins d'utilisation demandent que l'on combine les caractéristiques des bases de données traditionnelles avec les bases de données vectorielles.

Illustrons.

Imaginons que vous voulez qu'une application de streaming de séries vous retourne des comédies, un peu _tranche de vie_. Vous tapez donc « drôle tranche de vie » dans la barre de recherche de cette application.
Par recherche sémantique, l'application vous retourne une panoplie de séries dans cette veine. Mais c'en est trop. Vous filtrez donc les résultats pour n'afficher que les séries originalement en français. L'application va donc chercher par mot-clé comme dans une base de données traditionnelle. Elle ne retournera que toutes les séries dont la valeur pour la colonne « langue d'origine » est « français ».
Si, pour votre filtre « français », on continuait d'utiliser la recherche sémantique, vous auriez probablement des résultats où les films sont dans d'autres langues, mais ont peut-être lieu en France ou ont rapport avec la langue française. Ce n'est pas ce que vous cherchez, ce qui peut vous frustrer.

```text
Get {
    Series (
    nearText: { concepts: ["drôle tranche de vie"] }
    )
}
```

```sql
SELECT question
FROM series
WHERE langue_origine = "francais"
```

Ainsi, lorsque l'on veut **filtrer des données selon des caractéristiques bien précises**, il est parfois nécessaire de combiner base de données traditionnelle et base de données vectorielles. Nous élaborerons davantage sur le filtrage dans quelques chapitres.

---

### Les processus impliqués dans les bases de données vectorielles

Nous verrons à présent quels sont les processus impliqués dans les bases de données vectorielles. Voici les étapes que nous verrons en détails :

> 1. La préparation des données
> 1. Le filtering
> 1. Le embedding
> 1. Le stockage dans la base de données
> 1. La recherche

À travers l'explication de toutes ces étapes, nous utiliserons un type de données pour illustrer le tout : _des couleurs_.

#### La préparation des données <sup>5</sup> <sup>6</sup>

Pour faire une base de données vectorielles, il nous faut, de toute évidence, des données. Cependant, ces données ne peuvent pas être entrées n'importe comment. Il faut les préparer. Voyons comment.

Nous devrons convertir nos documents de données en _chunk_.

> [!TIP] **_Chunk_**
> Petite unité de donnée à _embedder_. C'est un **morceau** de nos documents découpés.

À titre illustratif, notre document serait un simple nuancier de couleurs. Il contiendrait les couleurs suivantes (_liste de couleurs générée par l'IA_) :

`Rouge (#FF0000), Orange (#FFA500), Jaune (#FFFF00), Vert (#008000), Bleu (#0000FF), Turquoise (#40E0D0), Violet (#800080), Rose (#FFC0CB), Marron (#8B4513), Blanc (#FFFFFF), Gris (#808080), Noir (#000000), Beige (#F5F5DC), Bleu marine (#000080), Bordeaux (#800020), Doré (#FFD700)`

Si nous passons cette liste de couleurs telle quelle à notre embeddeur, nous n'aurons qu'un seul vecteur représentatif de toutes ces données. Ainsi, notre base de données n'aurait qu'un seul vecteur, soit un seul vecteur à comparer à notre vecteur de requête. Ceci rendrait notre base de données inutile. Il nous faut donc diviser notre nuancier en _chunks_.

Nous pouvons diviser notre nuancier selon leur température : soit chaud, froid et neutre. Ainsi trois chunks à embedder. On aurait alors 3 vecteurs.

| Couleurs chaudes                                                                                                                            | Couleurs neutres                                  | Couleurs froides                                                                               |
| ------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| `Rouge (#FF0000), Orange (#FFA500), Jaune (#FFFF00), Rose (#FFC0CB), Marron (#8B4513), Bordeaux (#800020), Doré (#FFD700), Beige (#F5F5DC)` | `Noir (#000000), Gris (#808080), Blanc (#FFFFFF)` | `Vert (#008000), Bleu (#0000FF), Turquoise (#40E0D0), Violet (#800080), Bleu marine (#000080)` |

Cela ne nous donnera pas de résultats très précis lorsque nous ferons des requêtes auprès de notre base de données. Si l'on décide de rechercher `magenta`, notre base de données ne pourra nous retourner rien de plus précis que la liste de couleurs dans les couleurs chaudes. Voilà pourquoi il est mieux de diviser les documents en les _chunks_ les plus petits possibles. Il faut se demander :

> Quelle est la plus petite fraction de mon document que je peux créer **sans perdre le sens de l’information** ?

Dans notre cas, chaque couleur de notre nuancier représenterait un _chunk._

Lorsqu'il s'agit de textes complets, tels que des textes de littérature, le découpage de document n'est pas toujours aussi évident. Toutefois, l'objectif reste le même : diviser le document en petites fractions individuellement compréhensibles. Pour y arriver, l'on peut définir un nombre de caractères de notre document par chunk. Cependant, avec cette approche, il faut spécifier le nombre de caractères qui devront se chevaucher entre _chunks_. Pourquoi? Pour éviter le plus possible des morceaux de documents qui sont coupés trop tôt, _qui n'ont plus de sens_.

> [!info]- Je n'ai pas compris le principe de chevauchement
> Illustration de découpage avec et sans chevauchement (_découpage effectué par une IA selon le nombre de caractères que j'ai défini_) :
> | Sans chevauchement (60 `char` par _chunk_) | Avec chevauchement (60 `char` par _chunk_, chevauchement de 10 `char`)  |
> | -------------------------- | -------------------------- |
> | **chunk1 :** `Les synthèses offertes par l'agent à chacun de mes prompts m` -- **chunk2 :** `'ont permis d'avoir rapidement une idée de base sur les conce` -- **chunk3 :** `pts derrière les bases de données vectorielles. Cela m'a per` -- **chunk4 :** `mis de ne pas perdre le fil de mes pensées par rapport aux q` -- **chunk5 :** `uestionnements supplémentaires que j'aurais pu avoir sur le ` -- **chunk6 :** `sujet.` | **chunk1 :** `Les synthèses offertes par l'agent à chacun de mes prompts m` -- **chunk2 :** ` prompts m'ont permis d'avoir rapidement une idée de base su` -- **chunk3 :** `de base sur les concepts derrière les bases de données vecto` -- **chunk4 :** `nées vectorielles. Cela m'a permis de ne pas perdre le fil d` -- **chunk5 :** `e le fil de mes pensées par rapport aux questionnements supp` -- **chunk6 :** `ments supplémentaires que j'aurais pu avoir sur le sujet.` |

Par ailleurs, en créant nos _chunks_, il faut prendre en considération la limite de tokens par _chunk_ que nous impose le modèle que nous utiliserons pour notre embedding.

Ainsi, la taille minimale de nos _chunks_ doit être telle qu'ils demeurent compréhensibles pris seuls. Et la taille maximale de nos _chunks_ ne doit pas dépasser la limite de tokens imposée par le modèle d'embedding choisi. On vise la taille minimale par _chunk_.

#### Le _filtering_ <sup>8</sup>

Nous avions précédemment vu le concept de filtrer des données de manière complémentaire à la recherche sémantique. Soit de prendre les données d'un ensemble qui ne correspondent qu'à des caractéristiques bien définies. Souvenez-vous de l'exemple où l'on filtrait une liste de séries pour que ne nous soient retournées que des séries dont la colonne « langue » est égale à français. Sachez que l'on considère chaque caractéristique de chaque donnée comme étant une métadonnée. Ainsi, lorsque l'on filtre un ensemble de données, on les filtre selon les métadonnées qui correspondent à nos données. Ainsi, nous pourrions dire que les caractéristiques de nos couleurs sont leur température, leur saturation, leur clarté et leur teinte. Chacune de nos couleurs (soit de nos _chunks_) contient des valeurs pour ces caractéristiques : ces valeurs sont leurs métadonnées.

_Valeurs dans le tableau générées par l'IA_

##### Partie 1/2 du tableau (Rouge à Rose)

| Attribut | Rouge (`#FF0000`) | Orange (`#FFA500`) | Jaune (`#FFFF00`) | Vert (`#008000`) | Bleu (`#0000FF`) | Turquoise (`#40E0D0`) | Violet (`#800080`) | Rose (`#FFC0CB`) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **Température** | Chaude | Chaude | Chaude | Froide | Froide | Froide | Froide | Chaude |
| **Saturation** | Élevée | Élevée | Élevée | Élevée | Élevée | Élevée | Élevée | Moyenne |
| **Clarté** | Moyenne | Moyenne | Élevée | Moyenne | Faible | Élevée | Faible | Élevée |
| **Teinte** | Rouge | Orange | Jaune | Vert | Bleu | Bleu-vert | Violet | Rose |

##### Partie 2/2 du tableau (Marron à Doré)

| Attribut | Marron (`#8B4513`) | Blanc (`#FFFFFF`) | Gris (`#808080`) | Noir (`#000000`) | Beige (`#F5F5DC`) | Bleu marine (`#000080`) | Bordeaux (`#800020`) | Doré (`#FFD700`) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| **Température** | Chaude | Neutre | Neutre | Neutre | Chaude | Froide | Chaude | Chaude |
| **Saturation** | Moyenne | Nulle | Nulle | Nulle | Faible | Élevée | Élevée | Élevée |
| **Clarté** | Faible | Élevée | Moyenne | Faible | Élevée | Faible | Faible | Élevée |
| **Teinte** | Brun-orangé | Aucune | Aucune | Aucune | Jaune-orangé | Bleu | Rouge-violacé | Jaune-orangé |

Ainsi, l'on comprend que les métadonnées sont structurées.

Toutefois, il faut savoir que le filtrage peut se faire avant ou après la recherche sémantique.

!["Filtrage avant ou après recherche"](pre-post-filtrage.webp "Filtrage avant ou après recherche")

Lorsque l'on parle de filtrage avant la recherche vectorielle, on parle de **pré-filtrage** ([visualiser le pré-filtrage](https://d33wubrfki0l68.cloudfront.net/02243b29f03d52bf16fbc8a8d9e1a6e6e659b0f4/d9b99/images/vector-search-filtering-4.mp4)). Ainsi, l'on filtre les données de notre base de données selon leurs **métadonnées**. Il n'est pas du tout encore question de vecteurs. Cela est pratique car, lors de la recherche sémantique, on n'analysera pas toutes les données de la BD, mais seulement celles qui ont passé le pré-filtrage. Par exemple, disons que notre condition de filtrage pour nos couleurs est `température = froide`. Si vous regardez le dernier tableau, les données correspondant à ce filtre sont : Bleu marine (#000080), Vert (#008000), Bleu (#0000FF), Turquoise (#40E0D0), Violet (#800080). Pour la recherche sémantique, on ne fait donc la recherche que sur ces couleurs. On garantit donc qu'aucune couleur chaude ne puisse possiblement être retournée. Cependant, cela nuit à l'efficacité ou au rappel de l'index ANN (recherche approximative des plus proches voisins).

> [!TIP] ANN (recherche approximative des plus proches voisins)
> Algorithme qui, dans un grand espace, trouve des raccourcis pour la comparaison avec le vecteur requête, afin qu'il ne soit pas nécessaire de comparer vecteur à vecteur.<sup>7</sup>

En effet, en préfiltrant, on casse des raccourcis de l'index ANN. C'est comme si le rouge était relié au violet par ANN et qu'en retirant le rouge avec notre filtre `température = froide`, on a cassé le raccourci vers violet ; ainsi le violet, bien qu'étant une couleur froide, ne sera pas considéré lors de la recherche sémantique (ou forcera la recherche vecteur à vecteur pour assurer la précision).

Faudrait-il donc filtrer après la recherche vectorielle?

Lorsque l'on parle de filtrage après la recherche vectorielle, on parle de (**post-filtrage** [visualiser le post-filtrage](https://d33wubrfki0l68.cloudfront.net/1099c77e842ba6c1740923fe896d8c17807f5573/fcba3/images/vector-search-filtering-6.mp4)). Ainsi, l'algorithme ANN ne peut être cassé.
Toutefois, il faut savoir qu'avant de faire une recherche vectorielle, l'on définit généralement le nombre de résultats que l'on souhaiterait qui nous soient retournés. On parle du `top-k`. Ainsi, si l'on définit notre nombre de résultats à disons 10, la recherche vectorielle nous retournera 10 résultats. Cependant, ces 10 résultats ne sont pas encore filtrés ! Ainsi, lorsque l'on filtre les métadonnées de nos résultats après la recherche, l'on obtient souvent moins de résultats que ce qui était attendu.

Par exemple, disons que nous voulions que notre recherche vectorielle nous retourne 3 couleurs (`k = 3`). Disons qu'elle nous retourne Jaune, Turquoise et Orange. Ce n'est pas le résultat final, car nous n'avons pas encore passé notre filtre `température = froide`. Une fois ce filtre appliqué, notre résultat final n'est qu'une seule couleur, le turquoise, alors que nous en voulions 3.

Il y a-t-il une autre solution?

Vous avez peut-être remarqué que les filtres jusqu'à présent ne touchaient qu'aux métadonnées. Ainsi, pour toucher aux métadonnées, il faut observer les données avant ou après la recherche vectorielle, qui agit sur la représentation vectorielle de ces données. Donc, il semblerait que le filtrage soit toujours une étape distincte. Cependant, il existe ce que l'on appelle le _Single-Stage Filtering_, développé par _Pinecone_, où l'on combine les index de métadonnées avec les index des vecteurs. Ainsi, l'on passe le filtre durant la recherche sémantique. Il n'est donc plus question d'étape distincte pour le filtrage. On ne casse plus l'algorithme ANN et on évite le retour de données inférieur au `k` défini.

#### Le _embedding_ <sup>9</sup>

Le _embedding_ est un processus impliqué dans la représentation de toutes les données de la base de données et dans la représentation des requêtes faites auprès des bases de données.

Nous savons que le _embedding_ vectoriel est le processus de transformer une donnée compréhensible à l'humain en un vecteur multidimensionnel compréhensible pour une machine. Généralement, la valeur de chaque dimension pour un vecteur est un nombre à virgule flottante (soit `float`) se trouvant entre `-1` et `1` ou `0` et `1`. Donc, après avoir séparé nos données en _chunks_, l'on passe chacun de nos _chunks_ dans notre embeddeur.
Mais pourquoi représenter chaque _chunk_ en _liste_ de `float` plutôt qu'en un seul `float` ? Car plus on a de dimensions, plus on peut précisément définir notre morceau de donnée auprès de la machine.

Illustrons.

Serait-il logique de seulement définir des couleurs que par leur température? Sur une échelle de chaud à froid, l'on placerait toutes les couleurs en rangée. Cependant, si l'on souhaite connaître quelles couleurs de notre nuancier sont les plus sombres à partir de cette échelle, on n'y arrivera pas. D'où la nécessité de donner plusieurs dimensions à nos vecteurs.

> [!IMPORTANT]
> À titre illustratif, nous représenterons les dimensions des vecteurs avec des caractéristiques compréhensibles à l'humain. Toutefois, sachez que les dimensions de nos vecteurs ne sont pas aussi explicites que « température », « clarté » ou « teinte », comme pour les métadonnées. **_Les dimensions des vecteurs ne sont compréhensibles qu'à la machine_**. Le seul rôle de la personne qui crée le embedding est de définir le nombre de dimensions (typiquement 256, 512 ou 1 024 dimensions) désiré dans l'espace d'embedding où se retrouveront chacun des vecteurs.

Ainsi, il serait mieux de représenter nos couleurs par plusieurs caractéristiques. Disons que nous avons un axe dans notre espace vectoriel pour la température, la clarté et la saturation. Donc, nous aurions un axe qui va de chaud à froid, un autre qui va de sombre à clair, puis un autre qui va de terne à vif. Le fait que nous avons plusieurs axes pour définir nos données fait qu'il y a plus d'éléments par lesquels distinguer les données entre elles. Donc, plus on a de dimensions dans notre espace vectoriel, plus l'on a une séparation fine entre les éléments. Et des éléments proches les uns des autres dans cet espace sont reconnus comme étant similaires.

<script src="https://cdn.plot.ly/plotly-2.35.2.min.js"></script>
<div id="color-space-3d" style="width: 100%; height: 520px;"></div>

<script>
  // Values derived from actual HSL coordinates mapped to [-1, 1]
  // Saturation: 0% -> -1.0 (Terne/Neutre), 50% -> 0.0, 100% -> 1.0 (Vif)
  // Clarté:     0% -> -1.0 (Sombre), 50% -> 0.0, 100% -> 1.0 (Clair)
  // Température: -1.0 (Froid) -> 0.0 (Neutre) -> 1.0 (Chaud)
  const colors = [
    // Couleurs chaudes (temp > 0)
    { name: "Rouge",       hex: "#FF0000", sat:  1.0, temp:  1.0, clarity:  0.0 },
    { name: "Orange",      hex: "#FFA500", sat:  1.0, temp:  0.8, clarity:  0.0 },
    { name: "Jaune",       hex: "#FFFF00", sat:  1.0, temp:  0.6, clarity:  0.0 },
    { name: "Doré",        hex: "#FFD700", sat:  1.0, temp:  0.6, clarity:  0.0 },
    { name: "Bordeaux",    hex: "#800020", sat:  1.0, temp:  0.5, clarity: -0.5 },
    { name: "Marron",      hex: "#8B4513", sat:  0.5, temp:  0.5, clarity: -0.4 },
    { name: "Rose",        hex: "#FFC0CB", sat:  1.0, temp:  0.4, clarity:  0.8 },
    { name: "Beige",       hex: "#e4e4c3", sat: -0.1, temp:  0.2, clarity:  0.8 },

    // Couleurs neutres (temp = 0, exactement entre chaud et froid)
    { name: "Blanc",       hex: "#FFFFFF", sat: -1.0, temp:  0.0, clarity:  1.0 },
    { name: "Gris",        hex: "#808080", sat: -1.0, temp:  0.0, clarity:  0.0 },
    { name: "Noir",        hex: "#000000", sat: -1.0, temp:  0.0, clarity: -1.0 },

    // Couleurs froides (temp < 0)
    { name: "Violet",      hex: "#800080", sat:  1.0, temp: -0.3, clarity: -0.5 },
    { name: "Vert",        hex: "#008000", sat:  1.0, temp: -0.5, clarity: -0.5 },
    { name: "Turquoise",   hex: "#40E0D0", sat:  0.4, temp: -0.7, clarity:  0.1 },
    { name: "Bleu",        hex: "#0000FF", sat:  1.0, temp: -0.9, clarity:  0.0 },
    { name: "Bleu marine", hex: "#000080", sat:  1.0, temp: -0.9, clarity: -0.5 }
  ];

  const trace = {
    x: colors.map(c => c.sat),
    y: colors.map(c => c.temp),
    z: colors.map(c => c.clarity),
    customdata: colors.map(c => [c.name, c.hex]),
    mode: "markers+text",
    type: "scatter3d",
    text: colors.map(c => c.name),
    textposition: "top center",
    textfont: { size: 10, color: "#333" },
    marker: {
      size: 9,
      color: colors.map(c => c.hex),
      line: { color: "#222", width: 1 }
    },
    hovertemplate:
      "<b>%{customdata[0]}</b> (%{customdata[1]})<br>" +
      "Saturation: %{x} | Température: %{y} | Clarté: %{z}<extra></extra>"
  };

  // Visual guide line connecting Noir -> Gris -> Blanc at Température = 0
  const neutralAxis = {
    x: [-1.0, -1.0, -1.0],
    y: [0.0, 0.0, 0.0],
    z: [-1.0, 0.0, 1.0],
    mode: "lines",
    type: "scatter3d",
    line: { color: "#888", width: 3, dash: "dash" },
    hoverinfo: "skip",
    showlegend: false
  };

  const layout = {
    margin: { l: 0, r: 0, b: 0, t: 20 },
    showlegend: false,
    scene: {
      xaxis: {
        title: "Saturation",
        range: [-1.15, 1.15],
        tickvals: [-1, 0, 1],
        ticktext: ["-1 Neutre/Terne", "0", "1 Vif"]
      },
      yaxis: {
        title: "Température",
        range: [-1.15, 1.15],
        tickvals: [-1, 0, 1],
        ticktext: ["-1 Froid", "0 Neutre", "1 Chaud"]
      },
      zaxis: {
        title: "Clarté",
        range: [-1.15, 1.15],
        tickvals: [-1, 0, 1],
        ticktext: ["-1 Sombre", "0", "1 Clair"]
      },
      camera: {
        eye: { x: 1.5, y: 1.5, z: 1.1 }
      }
    }
  };

  Plotly.newPlot("color-space-3d", [neutralAxis, trace], layout, {
    responsive: true,
    displayModeBar: false
  });
</script>

_Script généré par l'IA_

En effet, regardez le graphique ci-dessus : le jaune et le doré sont près l'un de l'autre et l'on peut effectivement dire que ces couleurs sont similaires. Toutefois, le jaune et le bleu marine sont à deux coins opposés, car ils ne se ressemblent sur aucun point.

Sachez que les modèles d'embedding ne traduisent pas de la même façon les mêmes données en vecteurs. Dans un contexte où l'embedding classifie les couleurs selon leur présence dans la nature, le vert et le brun seraient proches dans leur espace vectoriel. Cependant, dans un contexte où l'on les classifie plutôt selon leur température, le vert et le brun seraient assez distants. Ainsi, le modèle d'embedding prend en compte le contexte pour définir les axes (avec des définitions qui nous sont abstraites) de l'espace vectoriel où il traduira les _chunks_ en vecteurs.

Sachez aussi que les modèles d'embedding, pour les mêmes données dans un même contexte, ne transforment pas les données en vecteurs de la même façon. Les définitions d'axes peuvent être assez différentes. C'est comme si nous avions un espace vectoriel où les axes sont clarté, température et saturation, puis un autre espace vectoriel où les axes sont teinte, « primarité » (proximité aux couleurs primaires) et réflectivité. Ainsi, deux vecteurs, dans deux espaces vectoriels différents, représentant la même donnée, ne seraient pas [équipollents](https://dictionnaire.lerobert.com/definition/equipollent), alors que la donnée qu'ils représentent est identique. D'où l'importance d'**utiliser le même modèle d'embedding pour les _chunks_ et la requête**. En effet, la requête doit aussi être « _embeddée_ » afin qu'elle puisse être un vecteur avec lequel comparer les données de la BD transformées en vecteurs. Disons que notre requête est « couleur de la chair d'un saumon » : la requête doit être placée dans notre espace vectoriel (transformée en vecteur) afin que l'on puisse voir quels autres vecteurs sont proches d'elle. Le modèle d'embedding, par les connaissances avec lesquelles il a été entraîné, sait que la couleur de la chair du saumon est assez terne, plutôt chaude et assez claire. Le vecteur de la requête serait donc `[-0.3, 0.6, 0.4]`. Il ne resterait plus qu'à chercher quels vecteurs sont les plus près de celui-ci.

#### Le stockage dans la base de données <sup>10</sup>

Nous avons parlé d'ensemble de données, de _chunks_, de métadonnées, de dimensions et vecteurs et de données. Mais, où ses données sont-elles stockées ? La base de données _vectorielle_ ne contient-elle pas que des _vecteurs_ ?

En fait, la base de données vectorielles stocke aussi les _chunks_ ainsi que les métadonnées, pas que les vecteurs. Mais toutes ces informations ne sont pas pêles-mêles dans la base de données. Elles sont organisées grâce à des indexes. Plusieurs algorithmes d'indexes existent pour les vecteurs comme le IVF (_Inverted File_) et le HNSW (_Hierarchical Navigable Small World_). Le IVF est le plus communément utilisé dans le ANN. Il consiste à créer des _clusters_ parmi les chunks qui se retrouvent dans la base de donnée. Cet algorithme commence par choisir au au hasard des vecteurs selon un nombre déterminé de clusters. Par exemple, disons que nous voulons 4 clusters, l'algorithme choisira au hasard quatre vecteurs de couleurs :

- Rose `[1, 0.4, 0.8]`
- Noir `[-1, 0, -1]`
- Turquoise `[0.4, -0.7, 0.1]`
- Doré `[1, 0.6, 0]`

Ces vecteurs, pour l'instant, représentent les centroides de nos clusters.

Ensuite, l'algorithme prend chaque vecteur et calcule sa distance par rapport aux vecteurs centroides. Le vecteur appartiendra alors au cluster dont le centroide lui est le plus proche. Nos clusters seraient donc populés ainsi (_calculs des clusters de ce chapitre effectués par une IA_) :

- **Cluster de _Rose `[1, 0.4, 0.8]`_** :
  - **(Centroide)** Rose `[1, 0.4, 0.8]`
  - Beige `[-0.1, 0.2, 0.8]`
- **Cluster de _Noir `[-1, 0, -1]`_** :
  - **(Centroide)** Gris `[-1, 0, 0]`
  - Noir `[-1, 0, -1]`
- **Cluster de _Turquoise `[0.4, -0.7, 0.1]`_** :
  - Blanc `[-1, 0, 1]`
  - Violet `[1, -0.3, -0.5]`
  - Vert `[1, -0.5, -0.5]`
  - **(Centroide)** Turquoise `[0.4, -0.7, 0.1]`
  - Bleu `[1, -0.9, 0]`
  - Bleu marine `[1, -0.9, -0.5]`
- **Cluster de _Doré `[1, 0.6, 0]`_** :
  - Rouge `[1, 1, 0]`
  - Orange `[1, 0.8, 0]`
  - Jaune `[1, 0.6, 0]`
  - **(Centroide)** Doré `[1, 0.6, 0]`
  - Bordeaux `[1, 0.5, -0.5]`
  - Marron `[0.5, 0.5, -0.4]`

Par la suite, l'algorithme fait la moyenne des vecteurs par cluster. Cette moyenne représente les nouveaux vecteurs centroides.

- `[0.45, 0.3, 0.8]` (obtenu du cluster de Rose)
- `[-1, 0, -0.5]` (obtenu du cluster de Noir)
- `[0.57, -0.55, -0.07]` (obtenu du cluster de Turquoise)
- `[0.92, 0.67, -0.15]` (obtenu du cluster de Doré)

Et ensuite, l'on répète le calcul de distance de chaque vecteur de couleurs par rapport aux centroides, l'on crée les clusters à partir de ces résultats encore une fois, puis on fait une moyenne de chaque clusters. Ces étapes sont répétées jusqu'à qu'il n'y ai plus trop de différence entre les centroides trouvés. C'est la convergence. Nos vecteurs couleurs atteindent la convergence à la 4e itération :

- **Cluster du centroïde final : `[-0.55, 0.1, 0.9]`** :
  - Beige `[-0.1, 0.2, 0.8]`
  - Blanc `[-1, 0, 1]`
- **Cluster du centroïde final : `[-1, 0, -0.5]`** :
  - Gris `[-1, 0, 0]`
  - Noir `[-1, 0, -1]`
- **Cluster du centroïde final : `[0.88, -0.66, -0.28]`** :
  - Violet `[1, -0.3, -0.5]`
  - Vert `[1, -0.5, -0.5]`
  - Turquoise `[0.4, -0.7, 0.1]`
  - Bleu `[1, -0.9, 0]`
  - Bleu marine `[1, -0.9, -0.5]`
- **Cluster du centroïde final : `[0.93, 0.63, -0.01]`** :
  - Rouge `[1, 1, 0]`
  - Orange `[1, 0.8, 0]`
  - Jaune `[1, 0.6, 0]`
  - Doré `[1, 0.6, 0]`
  - Bordeaux `[1, 0.5, -0.5]`
  - Marron `[0.5, 0.5, -0.4]`
  - Rose `[1, 0.4, 0.8]`

On observe que les clusters n'ont pas finis avec un nombre environ égal de données. En fait, ce n'est pas le but de l'algorithme IVF. Son but est de regrouper les vecteurs les plus proches ensemble. Tout simplement. Et en observant les données, le résultat est effectivement cela, les couleurs qui se ressemblent le plus entre elles, sont regroupées ensemble, avec le nombre de cluster défini précédemment, soit de `4`.

Qu'en est-il des _chunks_ et métadonnées dont nous avions parlées plus haut? Eh bien, chaque cluster comprendra l'identifiant de chacun de ses vecteurs ainsi que le chunk qui leur est associé et les métadonnées associées aux chunks. Ceci permettra de toujours savoir à quel chunk appartient nos vecteurs, et de filtrer les données selon les métadonnées. Ainsi le cluster du centroïde final : `[-0.55, 0.1, 0.9]` serait stocké avec les informations suivantes :

- id : `07` | Vecteur : `[-0.1, 0.2, 0.8]` | Chunk : `"Beige (#F5F5DC)"` | Métadonnée : `température=chaude`, `saturation=faible`, `clarté=élevée`, `teinte=jaune-orangée`
- id : `02` | Vecteur : `[-1, 0, 1]` | Chunk : `"Blanc (#FFFFFF)"` | Métadonnée : `température=neutre`, `saturation=nulle`, `clarté=élevée`, `teinte=aucune`

Pourquoi indexer les vecteurs ainsi? Car cela évite de comparer chaque vecteur à notre vecteur de requête lors de la recherche. Cela devient rapidement très long si notre BD vectorielle contient des millions de vecteurs. En créant des clusters, l'on peut plutôt comparer notre requête à chacun des _centroides_ de notre requête, choisir un nombre `x` des centroides les plus proches, et ensuite faire la comparaison de la requête avec chacun des vecteurs du top `x` de clusters dont le centroide est le plus proche de la requête.
Par exemple, on peut choisir de chercher un seul centroide le plus proche de notre requête « couleur de la chair d'un saumon » `[-0.3, 0.6, 0.4]`. C'est le centroide [-0.55, 0.1, 0.9]. Nous comparons donc notre requête avec tous les vecteurs appartenant au cluster de ce centroide soit :

- Beige `[-0.1, 0.2, 0.8]`
- Blanc `[-1, 0, 1]`

On obtient alors que le vecteur le plus proche dans le cluster du centroide le plus proche de la requête est : Beige `[-0.1, 0.2, 0.8]`.

Comment obtient-on ces résultats, comment calcule-t-on les distances entre vecteur pour faire la recherche sémantique? C'est ce que nous verrons dans la prochaine section.

#### Les recherches dans la base de données <sup>15</sup> <sup>3</sup>

Vous avez peut-être remarqué que dans le contexte de ces notes de cours, les expressions recherche sémantique et recherche vectorielle ont été utilisées, semble-t-il, de manière interchangeable. Cependant, est-ce qu'elles veulent dire la même chose ?

En réalité, **non**.

La **recherche _sémantique_** fait référence à la recherche par _sens_ tel que nous l'avions vu plus haut. C'est une description d'expérience utilisateur où un utilisateur cherche des informations qui entourent un terme plutôt que le terme lui-même.

Alors que la **recherche _vectorielle_** fait référence au classement de vecteurs par ordre de proximité à un vecteur défini selon un calcul de distance entre vecteurs.

Pourquoi donc utiliser ces expressions de manière interchangeable ? Car dans une base de données vectorielle, la recherche sémantique implique la recherche vectorielle. Autrement dit, la recherche sémantique se fait _grâce à_ la recherche vectorielle.

Cependant, il peut être utile de combiner la recherche sémantique avec la recherche par mots-clés. À ne pas confondre avec la recherche par filtres. En effet, typiquement, avec la recherche par filtre, les filtres sont explicitement définis du côté utilisateur. Par exemple, si nous reprenons notre exemple de plateforme de streaming de séries, nous avions filtré par langue d'origine française grâce à un menu déroulant, ou bien peut-être en cochant une case nommée « Français ». C'est à l'étape de filtrage que l'on s'occupe de ces filtres.

| !["Filtre, barre de recherche"](filtre-searchbar.png "Filtre vs barre de recherche") | 
| ------------------------------------------------------------------- | 
| _<sup>11</sup> La requête représente ce qui se trouverait dans la barre de recherches, et les filtres, les cases à cocher._ |

Toutefois, lorsque l'on parle de la combinaison de la recherche sémantique avec la recherche par mots-clés, on parle de recherche hybride, où l'on prend des mots-clés de la requête et l'on cherche leur correspondance dans les _chunks_ non-embeddés tout en appliquant la recherche vectorielle avec notre vecteur requête. Ce n'est pas nécessairement 50 % de la recherche par mots-clés et 50 % de la recherche sémantique dans la recherche hybride. On peut jouer avec les paramètres pour donner plus de poids à l'un des types de recherche. Par exemple, avec le _Weaviate Hybrid Search_, le paramètre de balance dans la recherche hybride est le `alpha`, où `alpha=0` signifie une recherche par mots-clés exclusive et où `alpha=1` signifie une recherche sémantique exclusive. La valeur d'alpha peut donc être n'importe quel `float` se trouvant entre `0` et `1` pour faire la balance.

À travers les différentes sections de ce chapitre, vous avez compris que les _chunks_ **et** la requête sont embeddés en vecteurs. Donc, à la recherche vectorielle, le calcul de distance se fait entre les vecteurs des _chunks_ et le vecteur de la requête. Nous avons vu dans la section précédente que cela ne se fait pas nécessairement avec chacun des vecteurs dans la base de données, mais comment le calcul de distance se fait-il ? Eh bien sachez qu'il existe des opérations mathématiques pour calculer la distance entre deux vecteurs. Nous en analyserons trois.

##### Calculs - Produit scalaire (_Dot product_) <sup>13</sup>

> [!TIP] Formules
> <span><b>a</b> &sdot; <b>b</b> = a<sub>1</sub>b<sub>1</sub> + a<sub>2</sub>b<sub>2</sub> + &hellip; + a<sub>n</sub>b<sub>n</sub></span>
>
> ou
>
> <math display="inline">
>   <mi mathvariant="bold">a</mi>
>   <mo>&sdot;</mo>
>   <mi mathvariant="bold">b</mi>
>   <mo>=</mo>
>   <mo>&parallel;</mo>
>   <mi mathvariant="bold">a</mi>
>   <mo>&parallel;</mo>
>   <mo>&parallel;</mo>
>   <mi mathvariant="bold">b</mi>
>   <mo>&parallel;</mo>
>   <mi>cos</mi>
>   <mo>(</mo>
>   <mi>&theta;</mi>
>   <mo>)</mo>
> </math>

(_Mise en forme de formules par une IA_)

Sachant que l'on compare 2 vecteurs, nous avons `vecteurA` et `vecteurB`, tous deux des vecteurs de _n_ dimensions, où :

- `vecteurA` = <span><i>a&#8407;</i> = (<i>a</i><sub>1</sub>, <i>a</i><sub>2</sub>, .... <i>a</i><sub>3</sub>)

- `vecteurB` = <i>b&#8407;</i> = (<i>b</i><sub>1</sub>, <i>b</i><sub>2</sub>, .... <i>b</i><sub>3</sub>)

- &theta; = angle entre `vecteurA` et `vecteurB`

- &parallel;<b>A&parallel; </b> = Norme (longueur) du `vecteurA`

- &parallel;<b>B&parallel; </b> = Norme (longueur) du `vecteurB`

La première formule décrit la somme des produits des composantes correspondantes du `vecteurA` et de `vecteurB`.

La deuxième formule décrit le produit de la norme de chacun des vecteurs avec la valeur cosinale de l'angle qui les sépare.

Avec l'opération de produit scalaire, on peut avoir des résultats positifs ou négatifs. Le **résultat** prend en compte la longueur des vecteurs **et** l'angle qui les sépare pour retourner une valeur qui représente leur alignement. Plus le résultat est large (positivement ou négativement), plus les vecteurs sont dits alignés. Cependant, plus le résultat est négatif, plus l'on peut dire que les vecteurs sont de sens opposés.

Puisque le résultat de cette opération prend en compte la longueur du vecteur, elle se révèle inutile si les vecteurs ont été normalisés. On ne considère donc le produit scalaire que lorsque l'on veut prendre en considération la longueur des vecteurs.

> [!info]- Ça veut dire quoi _normalisé_ ?
> Un vecteur normalisé est simplement un vecteur dont la longueur est ajustée à une longueur définie comme standard. Typiquement, cette longueur standard est de `1` unité. Le vecteur préserve tout de même son orientation et son sens. <sup>12</sup>

##### Calculs - Similarité cosinus <sup>14</sup>

> [!TIP] Formule
><math display="inline">
>  <mi>cos</mi>
>  <mo>(</mo>
>  <mi>&theta;</mi>
>  <mo>)</mo>
>  <mo>=</mo>
>  <mfrac>
>    <mrow>
>      <mi mathvariant="bold">A</mi>
>      <mo>&middot;</mo>
>      <mi mathvariant="bold">B</mi>
>    </mrow>
>    <mrow>
>      <mo>&Vert;</mo>
>     <mi mathvariant="bold">A</mi>
>      <mo>&Vert;</mo>
>      <mo>&Vert;</mo>
>      <mi mathvariant="bold">B</mi>
>      <mo>&Vert;</mo>
>    </mrow>
>  </mfrac>
></math>

- <b>A</b> &middot; <b>B</b> = produit scalaire entre les `vecteurA` et `vecteurB`
- cos(&theta;) = valeur cosinale de l'angle entre les vecteurs

Le résultat de l'opération représente la valeur cosinale de l'angle qui sépare les deux vecteurs. Le résultat de cette opération peut se trouver entre 0 et 2. Plus notre résultat s'approche de 0, plus l'on peut dire que les vecteurs sont proches. Le résultat de cette opération ne prend en compte que l'angle qui sépare les deux vecteurs.

Puisque le résultat ne prend en compte que l'angle qui sépare les deux vecteurs, la longueur des vecteurs n'a pas d'importance. La longueur d'un vecteur représente le nombre de fois qu'un même vecteur se retrouve dans un espace vectoriel, soit le nombre de fois qu'un _chunk_ se répète dans nos données.

##### Calculs - Distance euclidienne<sup>15</sup>

> [!TIP] Formule
> <math display="inline">
>   <mi>d</mi><mo>(</mo><mi>a</mi><mo>,</mo><mi>b</mi><mo>)</mo>
>   <mo>=</mo>
>   <msqrt>
>     <munderover>
>       <mo>&sum;</mo>
>       <mrow><mi>i</mi><mo>=</mo><mn>1</mn></mrow>
>       <mi>n</mi>
>     </munderover>
>     <msup>
>       <mrow><mo>(</mo><msub><mi>b</mi><mi>i</mi></msub><mo>&minus;</mo><msub><mi>a</mi><mi>i</mi></msub><mo>)</mo></mrow>
>       <mn>2</mn>
>     </msup>
>   </msqrt>
> </math>

- <mi>d</mi><mo>(</mo><mi>a</mi><mo>,</mo><mi>b</mi><mo>)</mo> = distance en ligne droite entre les `vecteurA` et `vecteurB`
- n = le nombre de dimension des vecteurs
- <span>&sum;<sub><i>i</i> = 1</sub><sup><i>n</i></sup> (<i>b</i><sub><i>i</i></sub> &minus; <i>a</i><sub><i>i</i></sub>)<sup>2</sup></span> =
la somme de toutes les différences au carré des composantes qui se correspondent.

Le résultat de l'opération représente la distance en ligne droite qui sépare les deux vecteurs. Plus le résultat est petit, plus on peut dire que les vecteurs sont proches. Le résultat prend en compte l'angle qui sépare les vecteurs et la longueur de chacun des vecteurs. Ainsi, le résultat peut varier entre des vecteurs normalisés et non-normalisés.

Vous avez maintenant compris les différents calculs qui peuvent être utilisés pour calculer la distance entre le vecteur requête et les vecteurs représentant les chunks. Cependant, sachez qu'il n'y a pas un calcul meilleur que l'autre, ou qui offre un résultat plus « juste » que l'autre. L'on conseille généralement d'utiliser le calcul de distance qui correspond au modèle d'embedding utilisé. 

!["Produit scalaire, similarité cosinus, distance euclidienne"](https://media.licdn.com/dms/image/v2/D4E22AQENy-yxNdoUUg/feedshare-shrink_800/B4EZtKgxVwIMAk-/0/1766481664650?e=2147483647&v=beta&t=f5HPdBAbdpog52105M-IZMw8e33TtXLNujWkrkDilVA "Produit scalaire, similarité cosinus, distance euclidienne")
<sup>16</sup> 

### Conclusion

Les bases de données vectorielles contiennent des données, les vecteurs qui représentent ces données ainsi que les métadonnées des données. On ajoute une représentation vectorielle des données afin que la machine puisse comprendre et différencier les données qui lui sont affectées. C'est par l'embedding qu'on arrive à « traduire » ces données en vecteurs. Ce qui permet d'effectuer une recherche sémantique sur notre base de données grâce à la recherche vectorielle qui calcule la distance de notre requête avec les vecteurs de la base de données pour nous indiquer quels vecteurs sont les plus proches de notre vecteur requête.

---

### Bibliographie

1. Bridgwater, Adrian. « The Rise of Vector Databases. » _Forbes_, 19 mai 2023, https://www.forbes.com/sites/adrianbridgwater/2023/05/19/the-rise-of-vector-databases/.
2. « Vector Databases Explained: History, Internals, and Why Agentic AI. » _67AI Lab_, 5 mai 2026, https://67ailab.com/posts/vector-databases-explained-history-implementation-agentic-ai/.
3. Hasan, Zain & Monigatti, Leoni. « What Is a Vector Database? Similarity Search & Semantic Search for AI. » _Weaviate_, 1er août 2023, https://weaviate.io/blog/what-is-a-vector-database.
4. Lemay, Jean-Michel. « Chapitre 1 - Vecteurs. » _ÉTS Montréal_, https://ena.etsmtl.ca/pluginfile.php/2003890/mod_resource/content/0/Chapitre%201%20-%20Vecteurs.pdf.
5. « Vector Embeddings: The Key to Better Search Relevance. » _Unstructured_, 5 mars 2026, https://unstructured.io/insights/vector-embeddings-the-key-to-better-search-relevance.
6.  Khalusova, Maria. « Chunking Strategies for RAG: Best Practices and Key Methods. » _Unstructured_, 16 juill. 2024, https://unstructured.io/blog/chunking-for-rag-best-practices.
7. « Qu'est-ce que l'ANN en IA financière. » _Finatune_, https://www.finatune.com/fr/glossary/fintech/approximate-nearest-neighbor. 
8. Briggs, James. « The Missing WHERE Clause in Vector Search. » _Pinecone_, 30 juin 2023, https://www.pinecone.io/learn/vector-search-filtering/.
9. « Embedding Space and Static Embeddings. » _Google for Developers (Machine Learning Crash Course)_, 25 août 2025, https://developers.google.com/machine-learning/crash-course/embeddings/embedding-space?hl=fr.
10. Li, Jack. « Understanding IVF Vector Index: How It Works and When to Choose It Over HNSW. » _Milvus_, https://milvus.io/fr/blog/understanding-ivf-vector-index-how-It-works-and-when-to-choose-it-over-hnsw.md.
11. « UI de recherche : design des boîtes de recherche, des filtres et des pages de résultats. » [image] _Justinmind_, 4 févr. 2025, https://www.justinmind.com/fr/ui-design/filtres-recherche-page-resultats.
12. « Vector Magnitude & Normalization. » _Khan Academy_, https://www.khanacademy.org/computing/computer-programming/programming-natural-simulations/programming-vectors/a/vector-magnitude-normalization. 
13. « Dot Products. » _Khan Academy_, https://www.khanacademy.org/math/multivariable-calculus/thinking-about-multivariable-function/x786f2022:vectors-and-matrices/a/dot-products-mvc. 
14. « Cosine Similarity. » _GeeksforGeeks_, mis à jour le 5 nov. 2026, https://www.geeksforgeeks.org/dbms/cosine-similarity/.
15. Shorten, Erika. « Distance Metrics in Vector Search. » *Weaviate*, 15 août 2023, https://weaviate.io/blog/distance-metrics-in-vector-search.
16. Andres, David. *Produit scalaire, similarité cosinus, distance euclidienne* [image]. *LinkedIn*, janv. 2026, https://media.licdn.com/dms/image/v2/D4E22AQENy-yxNdoUUg/feedshare-shrink_800/B4EZtKgxVwIMAk-/0/1766481664650?e=2147483647&v=beta&t=f5HPdBAbdpog52105M-IZMw8e33TtXLNujWkrkDilVA. 
