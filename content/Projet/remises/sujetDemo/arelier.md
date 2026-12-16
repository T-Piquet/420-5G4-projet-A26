+++
title = "Atelier"
weight = 3
+++

## Prototype d'un pemier jeu: Bricks

Dans cet atelier, nous allons créer le premier prototype d'un jeu d'arcade style Bricks.
Pour la remise, faire un fork sur le dépôt github suivant: https://github.com/icmontmorency/atelierTechno.git
N'oubliez pas de push!


### 1. Fichier main.lua

Définir les fonctions **load, draw et update.**

```lua

function love.load()
end
 
-- function... (continuer)
```

### 2. Initialiser les objets
Dans la fonction load, définir les propriétés de la balle.

```lua

ball = {} -- Ne pas écrire local: on veut pouvoir accéder à la balle à l'extérieur de la fonction load
ball.radius = 10
ball.position_x = 300
-- ... (continuer)
```

Initialiser les propriétés **position_x, position_y, speed_x et speed_y.** Faites de même pour l'objet **platforme** et l'objet **brique**. Attribuez-leur les mêmes propriétés, tant qu'elles sont pertinentes (ex: les briques n'ont pas besoin de speed_x, car elles sont immobiles). N'oubliez pas les paramètres visuels pour les briques, les murs et la platforme (ex: width)
Pour les murs, utiliser **love.graphics.getHeight()** et **love.graphics.getWidth()** pour utiliser la hauteur et la largeur de l'écran (utile pour leur position)

Ensuite, loader les briques. Pour ce faire, nous allons utiliser un tableau d'objets.
```lua
bricks = {} -- À mettre hors de love.load, à la première ligne du fichier

-- ...

bricks.rows = 8
bricks.columns = 11
bricks.top_left_position_x = 70
bricks.top_left_position_y = 50
bricks.brick_width = 50
bricks.brick_height = 30
bricks.horizontal_distance = 10
bricks.vertical_distance = 15

-- TODO: Écrire une boucle qui crée un champs de briques

```

> [!warning]
> Comme sur Tkinter, le point (0,0) est **en haut à gauche de l'écran.**

> [!info]
>##### Conseil
> Pour les murs, initialiser **4 rectangles différents:** mur de gauche, mur de droite, mur du haut et mur du bas.

### 3. Préparer love.update

Écrire un love.update de base:

```lua
function love.update( dt )
   ball.position_x = -- TODO: Calculer la position x en fonction de la vitesse de la balle
   ball.position_y = -- TODO: Calculer la position y en fonction de la vitesse de la balle
   
   if love.keyboard.isDown("right") -- TODO: Empêcher la platforme d'aller out of bounds
   then
      platform.position_x = -- TODO: Faire bouger la platforme à droite
   end
   if love.keyboard.isDown("left") -- TODO: Empêcher la platforme d'aller out of bounds
   then
      platform.position_x = -- TODO: Faire bouger la platforme à gauche
   end

   -- TODO: Ajouter les autres méthodes importantes
end
```
> [!info]
>##### Paramètre dt
> Le paramètre dt, accronyme de **delta-time**, permet de synchroniser les calculs de l'ordinateur selon notre fps. C'est pour éviter qu'un 
> joueur qui joue à 120 fps de bouger 4 fois plus vite que quelqu'un qui joue à 30 fps (puisque que love.update s'exécute à chaque frames). Normalement, le game engine s'en occupe, mais ce n'est pas le cas de LOVE.
> Ainsi, **multiplier toutes les variables de vitesses par dt afin d'éviter ce problème.**

### 4. Compléter love.draw

Pour afficher les composantes à l'écran:

```lua
function love.draw()

   local segments_in_circle = 16
   love.graphics.circle( 'line',
                -- TODO: Consulter la documentation sur graphics.circle et initialiser le cercle
                )
   love.graphics.rectangle( 'line',
			    -- TODO: Consulter la documentation sur graphics.rectangle et initialiser la platforme
                )

	-- TODO: Dessiner les briques et les murs à l'écran
                
end
```

### 5. Collisions

Pour gérer les collision, écriver les fonctions suivantes:

```lua
function check_rectangles_overlap( a, b )
   local overlap = false
   if not( --TODO: Écrire l'expression booléenne pour vérifier si les rectangles overlap (indice: additionner le x et le width ainsi que le y et le height des deux rectangles et vérifier leurs valeurs overlap)
) then
      overlap = true
      if ( --TODO: Écrire l'expression booléenne qui vérifie si la position x du milieu de b est à gauche du milieu x de a
       ) then
         shift_b_x = ( a.x + a.width ) - b.x                    
      else 
         shift_b_x = a.x - ( b.x + b.width )                    
      end
      if ( --TODO: Écrire l'expression booléenne qui vérifie si la position y du milieu de b est à gauche du milieu y de a
       ) then
         shift_b_y = ( a.y + a.height ) - b.y
      else
         shift_b_y = a.y - ( b.y + b.height )
      end 
   end
   return overlap, shift_b_x, shift_b_y
end

function ball_rectangle_collision(ball, rectangle)

   -- Pour des raison de simplicité, on donne une hitbox carré à la balle
    local ball_rect = {
        x = ball.position_x - ball.radius,
        y = ball.position_y - ball.radius,
        -- TODO: Compléter la création du rectangle
    }

    local rect = {
        x = rectangle.position_x,
        y = rectangle.position_y,
        -- TODO: Compléter la création du rectangle
    }

    local overlap, shift_x, shift_y =
        check_rectangles_overlap(rect, ball_rect)

    if overlap then
        rebound({x = shift_x, y = shift_y})
    end
end

function ball_bricks_collision( ball, bricks )
   local overlap, shift_ball_x, shift_ball_y
   
   -- TODO:
   -- 1. Looper les briques et vérifier si la balle overlap avec eux.

   -- 2. Si ils overlap, faire rebondire la balle et deleter la brique
end

function bricks.brick_hit_by_ball( i, brick, shift_ball_x, shift_ball_y )
   table.remove( bricks.current_level_bricks, i )                
end

function rebound(shift_ball)
   -- TODO: Écrire la fonction rebound
end
```

> [!warning]
> N'oubliez pas de vérifier les collisions dans **love.update**, afin qu'elle s'exécutent à chaque
> frame. À noter que même si les collsions déplace la balle, utiliser delta-time n'est
> pas nécessaire, puisque ce n'est qu'un seul mouvement, et non une suite de mouvements qui 
> s'étend sur plusieurs frames.

![alt text](/420-5G4/images/schema.png)


### 6. Gagner et perdre
Pour vérifier si la partie est terminé, il faut vérifier si la balle est plus basse que la platforme ou qu'il ne reste plus de briques.
```lua
function check_partie_termine(y) 
    -- TODO: Vérifier si la partie est terminé et lancer l'event pour fermer le jeu. Consultez la documentation de LOVE au besoin.
end
```

### 7. Quitter proprement

Pour finir, ajouter la fonction love.quit, qui gère la fermeture du jeu:

```lua
function love.quit()
  print("Au revoir!")
end
```

### Pistes d'amélioration pour aller plus loin
1. Ajouter des briques dynamiquement en utilisant des listes et des dictionnaires
2. Permettre l'ajout de niveaux différents
3. Ajouter des power-ups pour la balle
4. Mode 2 joueurs avec deux platformes
5. Briques détruisables et score

### Solutionnaire

Le solutionnaire est disponible à la racine du projet!
