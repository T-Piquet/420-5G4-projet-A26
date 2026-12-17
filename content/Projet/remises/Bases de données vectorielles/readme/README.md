# Idée générale du laboratoire

Avec Jupiter Notebook (au autre, à déterminer plus tard), faire une petite base de données vectorielles, et créer une liste de données (images, sons, phrases), convertir les données en vecteurs, visualiser les vecteurs (observer les dimensions, et les voirs dans un graphique), et insérer les vecteurs dans la base de données, puis faire une recherche dans la liste de données par mots clés et ensuite faire une recherche dans la base de données vectorielles par recherche vectorielle.
Utiliser l'[article de Vivek Alhat sur dev.to](https://dev.to/vivekalhat/building-a-tiny-vector-store-from-scratch-59ep) comme guide. Sera labo de type _retaper le code_.
**Avec Jupiter Notebook (fichier de base fourni, texte déjà dans le fichier)**

- Créer notre classe Pixie qui sera le vector store de nos données. Il comprendra le store pour stocker nos données qui ont été transformées par embedding, ainsi que le modèle d'embedding utilisé (c'est très important de la stocker! (écrire pourquoi dans l'éconcé du lab))
- Créer la méthode d'ingestion-à-embedding de nos données dans la classe Pixie
- Créer la méthode de similarité cosinus de nos données dans la classe Pixie
- Créer la méthode de recherche dans la classe Pixie
- Utiliser la classe créée pour faire des requêtes auprès de notre liste de documents (qui seront fournis)
  > Si cela ne suffit pas \*OU SINON UTILISER CECI POUR LA VISUALISATION**:
  > Avant de faire la base de données vectorielles, simuler ~avec des maths simples~ la logique avec python ce que l'IA fait avec la liste de données. Sera labo de type *créer son propre code (en partie)* :
  > **Avec Jupyter Notebook (fichier créé par l'élève)\*\*
  >
  > - `TEXT` : préparer une liste de mots de thèmes commun (ex: rouge, vert, magenta, turquoise, maron, pourpre, mauve, etc.)
  > - `TEXT` : définir au moins 3 axes/échelles pour ces mots (ex: « rougicité », « jaunicité », « bleuicité »)
  > - `TEXT` : Pour chaque mot de la liste, donner un chiffre représentatif pour chacun des axes (ex : ROUGE : rougicité-10, jaunicité-0, bleuicité-0).
  > - `PYTHON` : définir chacun de ces mots par un tableau (`rouge = [10, 0, 0]`)
  > - `TEXT` : Comme requête, choisir un mot qui ne fait pas parti de la liste, mais qui est synonyme ou proche du mot (ex: orange)
  > - `TEXT` : donner un chiffre représentatif pour chacun des axes (ex : ROUGE : rougicité-8, jaunicité-8, bleuicité-0).
  > - `PYTHON` : placer en ordre ces chiffres dans un tableau (`orange = [8, 8, 0]`)
  > - `PYTHON` : représenter toutes ces listes de chiffres dans un diagramme avec trois axes ([matplotlib](https://www.sfu.ca/~jtmulhol/py4math/linalg/np-plot-vec/), [mplot3d](https://jakevdp.github.io/PythonDataScienceHandbook/04.12-three-dimensional-plotting.html))
  > - `TEXT` : En observant le graphique, éstimez quels seront les 3 vecteurs les plus proches de la requête.
  > - `PYTHON` : Calculer la distance euclidienne entre chacun des vecteurs et le vecteur requête et les classer (fournir le code pour la fonction de calcul de distance euclidienne ?)
  > - `PYTHON` : Calculer la similarité cosinus entre chacun des vecteurs et le vecteur requête et les classer (fournir le code pour la fonction de calcul de similarité cosinus ?)
  > - `PYTHON` : Calculer le produit scalaire entre chacun des vecteurs et le vecteur requête et les classer (fournir le code pour la fonction de calcul de produit scalaire ?)
  > - `TEXT` : Déterminer quelle mesure à pu donner les résultats les plus représentatifs de la réalité et justifier (quelle mesure à retourner le mot véritablement le plus proche de la requête)
  >   _possiblement fournir une liste de mot ainsi que la liste de vecteurs associés si trop long_

> Et si cela ne suffit pas :
> Faire un exercice de préparation de données avant insertion dans la BD.

# Idées de sujet à explorer dans les notes de cours

- Insertion de biais dans le embedding ?
- Comparaison des BD traditionnelles vs BD vectorielles (**_problèmes_** résolus : Quand faut-il utiliser les bases de données vectorielles (quand est-ce nécessaire et quand est-ce superflus) ?).
- Depuis quand existe les bases de données vectorielles ?
- Explication des calculs sur les vecteurs effectués lors de la recherche.
- Explication du processus :
  - Insertion des données dans la BD
  - filtering
  - indexation
  - Embedding
  - Recherche
  - Retour des données

## Chapitres des notes de cours

- Chapitre 1 : Introduction sommaire des bases de données vectorielles (Ne pas rentrer dans les détails dans ce chapitre)
  - Chapitre 1.1 : Rappeler brièvement ce qu'est un vecteur
  - Chapitre 1.2 : Liste de définitions _**sans rentrer dans les détails**_ des mots qui seront souvent utilisés (embedding, base de données, RAG)
- Chapitre 2 : Bases de données traditionnelles vs bases de données vectorielles
  - Chapitre 2.1 : Quand utiliser les bases de données vectorielles vs les bases de données traditionnelles (**cas pertinents**, pourquoi utiliser l'un plutôt que l'autre, quand est-ce de l'_overkill_)
  - Chapitre 2.2 : Combinaison des 2 types de bases de données (dans quels contextes)
- Chapitre 3 : Les étapes dans une base de données vectorielles (C'est ici qu'on rentre dans les détails)
  - Chapitre 3.1 : Présentation sommaire de étapes
  - Chapitre 3.2 : Préparation des données
  - Chapitre 3.3 : Filtering
  - Chapitre 3.4 : Embedding
  - Chapitre 3.5 : Stockage dans la base de données
  - Chapitre 3.5 : Recherche (+ calculs et embedding)
    - Chapitre 3.5.1 : Calculs - Produit scalaire
    - Chapitre 3.5.2 : Calculs - Similarité cosinus
    - Chapitre 3.5.3 : Calculs - Distance euclidienne
  - Chapitre 4 : Est-il possible d'introduire des biais lors du embedding ?
- Sources/Bibliographie

https://hugoblox.com/docs/guide/writing/text-formatting
