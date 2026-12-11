+++
title = "Atelier Game of Life"
weight = 3
+++

Maintenant que nous connaissons le concept de l'émergence et comment il se produit dans les logiciels. Il sera question dans ce laboratoire de la programmation du jeu **Game of Life** vu dans les notes de cours. Cet atelier va simuler un environnement de cellules vivantes qui interagissent les unes avec les autres, de plus nous pourrons examiner les différentes structures qui émergent de ces interactions.

![Résultat laboratoire Game of Life](game_of_life.png)

## Préparation environnement virtuel

La première étape de chaque projet est la configuration de l'environnement de travail virtuel. Pour ce projet nous allons programmer en **Python**, en utilisant les librairies _pygame_ et _numpy_.

| Librairies | Explication                                                                          |
| ---------- | ------------------------------------------------------------------------------------ |
| Numpy      | Permet la manipulation de tableaux afin d'optimiser les milliers de cellules futures |
| Pygame     | Rend la création d'interfaces simple et rapide                                       |

### Docker file

Nous allons utiliser un devcontainer dans VS Code, voici la configuration dans le dossier **.devcontainer/devcontainer.json** :

```
{
	"image": "mcr.microsoft.com/devcontainers/python:3.13",
	"containerEnv": { "DISPLAY": ":0" },
	"mounts": ["source=/tmp/.X11-unix,target=/tmp/.X11-unix,type=bind"],
	"postCreateCommand": "pip install --user -r requirements.txt"
}
```

Ensuite, dans la racine du projet, crée un fichier **requirements.txt** qui contiendra :

```
pygame==2.6.1
numpy==2.3.3
```

![Structure de l'environnement de travail](structure_environnement.png)

## Création `main.py`

Dans la racine du projet, crée un fichier nommé main.py. Celui-ci sera le fichier principal du projet.

Nous allons tout d'abord commencer par importer les librairies nécessaires pour ce laboratoire. Donc **pygame** et **numpy** devront être importées tout en haut de ce fichier :

```python
import pygame
import numpy as np
```

## Affichage en grille 2D

Pour simuler Game of Life, il est important d'afficher les cellules sur une grille 2D. Elle sera composée d'un tableau à deux dimensions en utilisant `numpy`. Cette librairie sera très utile pour manipuler plusieurs cellules en même temps et pour que la simulation reste fluide.

Pour commencer, il est important de créer nos **constantes** pour notre grille :

```python
# Grandeur et largeur écran
GRANDEUR, HAUTEUR = 1280, 720
# Grandeur tuile
GRANDEUR_TUILE = 6
# Grandeur et largeur cellule
GRANDEUR_GRILLE = GRANDEUR // GRANDEUR_TUILE
HAUTEUR_GRILLE = HAUTEUR // GRANDEUR_TUILE
```

Ces constantes définissent la largeur et la hauteur de l'écran ainsi qu'elle est divisée en **tuiles** pour mieux manipuler la grille de jeu.

> [!INFO]
> Pour trouver le nombre de cellules dans la grandeur et la hauteur de l'écran il suffit de diviser les pixels par la grandeur d'une tuile.

Ensuite, ajoutons d'autres constantes qui serviront pour gérer les différentes couleurs de notre interface :

```python
# Arrière plan noir
COULEUR_ARRIERE_PLAN = (0, 0, 0)
# Grille légèrement plus pâle
COULEUR_GRILLE = (30, 30, 30)
# Couleur cellule vivante ou morte (noire ou blanche)
COULEUR_CELLULE_MORTE = (0, 0, 0)
COULEUR_CELLULE_VIVANTE = (255, 255, 255)
```

`COULEUR_CELLULE_MORTE` et `COULEUR_CELLULE_VIVANTE` gèrent la vie d'une cellule, si nous devons l'afficher ou non.

### Initialisation écran pygame

Maintenant, affichons une fenêtre de base avec notre grandeur et notre hauteur :

```python
# Initialisation de l'écran
screen = pygame.display.set_mode((GRANDEUR, HAUTEUR))
pygame.display.set_caption("Game of Life")
# Ajout d'une horloge pour les interactions
clock = pygame.time.Clock()
```

Par la suite testons si la fenêtre apparaît, pour cela il faut créer la méthode `main` du projet. Celle-ci possède une boucle infinie pour garder le contexte de la fenêtre, de plus avec `pygame` nous devons manuellement gérer l'action de la **fermeture de l'application** :

```python
def main():
	# Boucle infinie
	while True:
		# Gestion de la fermeture
		for event in pygame.event.get():
            # Fermeture du logiciel
            if event.type == pygame.QUIT:
                pygame.quit()
                return

		# Ajout couleur arrière plan
		screen.fill(COULEUR_ARRIERE_PLAN)
		pygame.display.flip()
		# Initialisation de l'horloge
		clock.tick(20)

if __name__ == "__main__":
    main()
```

Donc, voici la fenêtre qui devrait apparaître à l'exécution du programme :

![Premier affichage de la fenêtre](premier_execution.png)

### Affichage d'une grille

Maintenant que nous avons une belle exécution de notre fenêtre, il manque une grille à l'intérieur. Alors pour faire cela, il suffit de traverser chaque rangée et colonne de notre écran, et avec la fonction `pygame.draw.line()` nous pouvons afficher une ligne fine.

```python
def Afficher_grille():
	# Parcours de chaque cellule par rangée
    for rangee in range(HAUTEUR_GRILLE + 1):
		# Écriture d'une ligne
        pygame.draw.line(screen, COULEUR_GRILLE,
                         (0, rangee * GRANDEUR_TUILE), (GRANDEUR, rangee * GRANDEUR_TUILE))
	# Parcours de chaque cellule par colonne
    for colonne in range(GRANDEUR_GRILLE + 1):
		# Écriture d'une ligne
        pygame.draw.line(screen, COULEUR_GRILLE,
                         (colonne * GRANDEUR_TUILE, 0), (colonne * GRANDEUR_TUILE, HAUTEUR))
```

Alors si nous ajoutons cette fonction dans notre `main()` voici ce que donne le résultat :

![Affichage de notre grille de jeu](grille.png)

## Mise à jour de notre affichage

Maintenant que nous avons une belle grille de jeu, il manque simplement à ajouter des cellules vivantes qui interagissent entre elles. Pour faire cela nous allons créer la fonction `mise_a_jour_affichage()`, elle prendra plusieurs paramètres comme : **screen** (l'écran pygame), **cells** (notre tableau de cellules) et **grandeur_tuile**.

### Initialisation tableau de cellules

Pour commencer, créons notre tableau de cellules vide et ajoutons des cellules aléatoires dans notre grille :

```python
def main():
    # Initialisation de la grille de cellules
    cells = np.zeros((HAUTEUR_GRILLE, GRANDEUR_GRILLE))

    # Création de 50% de cellules vivantes aléatoires
    cells[np.random.random(cells.shape) < 0.5] = 1

	# Boucle infinie
	while True:
		... reste du code

		# Affichage des cellules
		cells = mise_a_jour_affichage(screen, cells, GRANDEUR_TUILE)

        Afficher_grille()
        pygame.display.flip()
		# Initialisation de l'horloge
		clock.tick(20)
```

### Fonction mise_a_jour_affichage

Ensuite, nous allons faire la fonction `mise_a_jour_affichage()`. Celle-ci a plusieurs rôles importants :

- **Mettre à jour** la position des cellules.
- **Parcourir** chaque cellule avec `numpy` et trouver les cellules voisines.
- **Déterminer leur état** selon les conditions de ses voisins.
- **Afficher** chaque cellule avec `pygame`

Voici la définition de la fonction et le tableau mis à jour avec aucune donnée :

```python
def mise_a_jour_affichage(screen, cells, grandeur_tuile):
    cellule_mise_a_jour = np.zeros((cells.shape[0], cells.shape[1]))
```

Maintenant nous devons parcourir chaque rangée et colonne et déterminer si une cellule est vivante (1) ou morte (0). Pour faire cela, il suffit de regarder chaque **voisin de droite ou de gauche** des rangées, et de regarder chaque **voisin du haut ou du bas** de chaque colonne.

Aussi, nous avons une variable pour définir la couleur d'une cellule selon son état **vivant (1) ou mort (0)**.

```python
# Parcourir rangées et colonnes
for rangee, colonne in np.ndindex(cells.shape):
		# Calcul du nombre de cellules vivantes voisines
        vivante = np.sum(
            cells[rangee-1:rangee+2, colonne-1:colonne+2]) - cells[rangee, colonne]
		# Variable couleur si morte ou vivante
        couleur = COULEUR_ARRIERE_PLAN if cells[rangee,
                                                colonne] == 0 else COULEUR_CELLULE_VIVANTE
```

### Conditions des cellules

Par la suite, nous devons vérifier les cellules vivantes et leurs voisins. Pour ce faire, nous allons vérifier si une cellule possède **moins de 2 ou plus de 3 voisins elle doit mourir**. Sinon, une cellule qui a **2 ou 3 voisins reste vivante**. De plus, si une cellule redevient vivante on sauvegarde dans notre tableau `cellule_mise_a_jour` et on sauvegarde notre nouvelle couleur selon son état.

```python
if cells[rangee, colonne] == 1:
    if vivante < 2 or vivante > 3:
        couleur = COULEUR_CELLULE_MORTE
    elif 2 <= vivante <= 3:
        cellule_mise_a_jour[rangee, colonne] = 1
        couleur = COULEUR_CELLULE_VIVANTE
```

D'autre part, vérifions les cellules mortes et si elle a **exactement 3 voisins vivants** elle devient vivante.

```python
else:
    if vivante == 3:
        cellule_mise_a_jour[rangee, colonne] = 1
        couleur = COULEUR_CELLULE_VIVANTE
```

Par la suite, nous affichons chaque cellule avec sa couleur :

```python
pygame.draw.rect(screen, couleur, (colonne * grandeur_tuile,
        rangee * grandeur_tuile, grandeur_tuile - 1, grandeur_tuile - 1))
```

Et nous retournons notre tableau cellule_mise_a_jour :

```python
return cellule_mise_a_jour
```

## Conclusion

Voici notre Game of Life personnalisé et qui démontre notre concept d'émergence :

![Conclusion Game of Life](game-of-life-video.gif)

## [Repo Git](https://github.com/Jonathan-deschenes/Game-of-life.git)
