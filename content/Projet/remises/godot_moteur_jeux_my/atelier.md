+++
title = "Atelier"
weight = 3
+++

## Objectifs
Dans cet atelier, vous allez télécharger Godot 4.5.1 avec C# et installer SDK .NET. 

Ensuite, on va explorer Godot et apprendre les concepts de base (noeuds, scripts, scènes) en créant la base d'un jeu 2D simple. 

</br>

## Prérequis
Avant de télécharger Godot, assurez-vous que votre ordinateur ou votre portable a ces critères au minimum : 

>[!tip]- Windows
>
> - Système d'exploitation : Windows 10 et plus
> - Processeur (CPU) : x86 32 bits (SSE2), x64 (SSE4.2) ou ARMv8
> - Carte graphique (GPU) : Vulkan 1.0 OU OpenGL 3.3
> - Mémoire vive (RAM) : 4 Go
> - Stockage : 200 Mo
> - Modèles d'exportation : Environ 1.5 Go supplémentaires
>
> Exemples de processeurs compatibles : 
> - Intel Core 2 Duo E8200
> - AMD FX-4100
> - Snapdragon X Elite


>[!tip]- Linux
>
> - Système d'exploitation : Distribution Linux publiée après 2018
> - Processeur (CPU) : x86 32 bits (SSE2), x64 (SSE4.2), ARMv7 ou ARMv8
> - Carte graphique (GPU) : Vulkan 1.0 OU OpenGL 3.3
> - Mémoire vive (RAM) : 4 Go
> - Stockage : 200 Mo
> - Modèles d'exportation : Environ 1.5 Go supplémentaires
> 
> Exemples de processeurs compatibles : 
> - Intel Core 2 Duo E8200
> - AMD FX-4100
> - Raspberry Pi 4


>[!tip]- macOS
>
> - Système d'exploitation : macOS 11, 12, ou 13 selon le processeur et le moteur de rendu
> - Processeur (CPU) : Intel x86_64 ou Apple Silicon
> - Carte graphique (GPU) : Compatible avec le moteur de rendu choisi
> - Mémoire vive (RAM) : 4 Go
> - Stockage : 200 Mo
> - Modèles d'exportation : Environ 1.5 Go supplémentaires
> 
> Exemples de processeurs compatibles : 
> - Intel de 7e génération (Kaby Lake)
> - Apple M1
> 
> Précision concernant macOS :
> - Mac Intel avec moteur Compatibilité : macOS 11 minimum.
> - Mac Intel avec Forward+ ou Mobile : macOS 12 minimum.
> - Mac Apple Silicon : macOS 13 minimum.

</br>

## Étape 1 - Télécharger Godot
Parmi les deux types de téléchargement Standard et .NET, nous allons télécharger le moteur de jeu Godot .NET (C#), version 4.5.1. La version standard inclut seulement le langage de programmation de Godot, GDScript. Dans cet atelier, on va apprendre à utiliser C# avec GDScript.

Puisque le fichier téléchargé de Godot est un conteneur, il n'y a pas d'installation et de configuration à faire.

1. Allez sur le site de Godot : https://godotengine.org/download/archive/

2. Cherchez Godot 4.5.1-stable.

3. Cliquez sur Download (Télécharger).

4. Repérez votre système d'exploitation et cliquez sur *.NET* afin de pouvoir coder avec C#.

5. Extraire le fichier zip.

</br>

## Étape 2 - Installer SDK .NET
1. Téléchargez le SDK .NET 11.0 pour votre système d'exploitation sur ce site :
</br> https://dotnet.microsoft.com/fr-fr/download

![Photo](/420-5G4/images/InstallerSDK/site_telecharger_sdkNET.png)

2. Ouvrez le fichier téléchargé, nommé dotnet-sdk-11.0.101-win-x64.exe

3. Cliquez sur Installer.
![Photo](/420-5G4/images/InstallerSDK/ouvrir_sdknet_telecharger.png)

4. Lorsque vous avez fini d'installer, cliquez sur Fermer.

</br>

## Étape 3 - Créer notre projet
1. Ouvrez le fichier téléchargé de Godot, nommé Godot_v4.5.1-stable_mono_win64.exe.

![Photo](/420-5G4/images/CreerProjet/ouvrir_fichier_telecharger_godot.png)

2. Cliquez sur *+Créer un nouveau projet*.

![Photo](/420-5G4/images/CreerProjet/godot_ouvert.png)

3. Écrivez le nom du projet *atelier_debut_godot*.

![Photo](/420-5G4/images/CreerProjet/creer_nom_projet.png)

4. Cliquez sur  *Créer*.

5. L'éditeur Godot s'ouvre immédiatement.

![Photo](/420-5G4/images/CreerProjet/editeur_ouvert.png)

</br>

## Étape 4 - Créer la scène principale de notre jeu
1. Téléchargez le paquet de [Brackeys](https://brackeysgames.itch.io/brackeys-platformer-bundle). 

    Nous allons utiliser son paquet pour créer notre jeu. Il est très complémentaire puisqu'il inclut sons, musique, dessins de personnages, et des tuiles pour créer notre paysage du jeu.

![Photo](/420-5G4/images/CreerScenes/telecharger_paquet_scene.png)


2. Pour bien séparer nos fichiers, créer 3 dossiers en dessous de *res://* dans la section *Système de fichiers* nommés assets, scenes et scripts. Cette section se retrouve tous les fichiers qu'on va créer et utiliser tout au long de notre jeu.
![Photo](/420-5G4/images/CreerScenes/creer_trois_dossiers.png)


3. Allez au dossier où le paquet de Brackeys a été téléchargé, sélectionnez tous les sous-dossiers du paquet (fonts, music, sounds et sprites) et glissez-les dans le dossier *assets* dans la section *Système de fichiers*.


![Photo](/420-5G4/images/CreerScenes/glisser_paquet_dans_assets.png)


4. À gauche de l'éditeur, dans l'onglet *Scène*, double-cliquez sur *Scène 2D*.

![Photo](/420-5G4/images/CreerScenes/double_cliquer_scene2D.png)


5. Double-cliquez sur *Node2D* dans la section *Scène* pour changer de nom à *Jeu*. Ce noeud principal est notre racine du jeu.


6. En haut de l'écran, cliquez sur l'onglet *Scène* et sur *Enregistrer la scène* 
</br> (Raccourci clavier : Ctrl + S).


7. Sauvegardez le fichier dans le dossier *scenes*. 

8. Cliquez sur *Enregistrer*. Dans la section *Système de fichiers*, le fichier apparaît sous *scenes*.

![Photo](/420-5G4/images/CreerScenes/scene_jeu_sous_scenes.png)

</br>

## Étape 5 - Dessiner le paysage de notre jeu
1. Dans la section *Scène*, clique-droit sur la souris sur *Jeu* (Raccourci : Ctrl+A). 
</br> Cliquez sur *+ Ajouter un noeud enfant...*

![Photo](/420-5G4/images/DessinerPaysage/ajouter_noeud_enfant_jeu.png)


2. Cherchez dans la barre de recherche *TileMapLayer*. Cliquez *Créer*.

![Photo](/420-5G4/images/DessinerPaysage/chercher_tilemaplayer.png)


3. Sélectionnez *TileMapLayer* (français : Couche de tuiles) pour afficher ses propriétés dans la section droite de l'écran dans l'onglet *Inspecteur*.

4. Cliquez sur la petite flèche pour afficher le menu de la propriété *Tile Set*. Choisissez *TileSet* sous *Nouveau*.

![Photo](/420-5G4/images/DessinerPaysage/tilemaplayer_petite_fleche.png)


5. Sur la même propriété *Tile Set*, cliquez sur la valeur choisie *TileSet* (français : Ensemble de tuiles) pour apparaître des propriétés cachées. Assurez-vous que les valeurs de *Tile Size* (français : "Taille des tuiles) x et y soient à 16 px.

![Photo](/420-5G4/images/DessinerPaysage/tileset_tilesize.png)


6. Allez dans le panneau inférieur de l'écran, cliquez sur *TileSet* pour l'ouvrir.

7. Pour peinturer notre paysage du jeu, on va insérer des ensembles de tuiles qui se retrouvent déjà dans notre dossier *assets/sprites*. Glissez le fichier *world_tileset.png* dans l'espace foncé sous l'onglet *Sources des tuiles*.

![Photo](/420-5G4/images/DessinerPaysage/inserer_world_tileset.png)


8. Cliquez *Oui* pour créer automatiquement des tuiles dans l'atlas.

![Photo](/420-5G4/images/DessinerPaysage/cliquer_oui_changer_texture.png)


9. Voici ce que votre panneau inférieur devrait ressembler : 

![Photo](/420-5G4/images/DessinerPaysage/resultats_bottom_panel.png)


10. Cliquez sur l'onglet *TileMap* en bas du panneau inférieur. La zone d'affichage va apparaître des grilles rouges où qu'on va mettre les tuiles pour peinturer notre paysage du jeu.

>[!tip]- Tip
> Dans l'ensemble des tuiles (TileSet), vous allez voir des tuiles grisées. Ce sont des tuiles non utilisées comme des espaces blancs. Les éléments utilisés ont un fond gris.
> 
> Si vous devez utiliser un élément qui n'a pas un fond gris, cliquez sur l'icône Efface à côté des trois petits points. Désélectionner les cases du dessin en fond gris que vous avez besoin.
> 
> Ensuite, cliquez sur votre clavier Shift et glissez votre souris sur les tuiles pour en composer une.


11. Cliquez sur l'icône de crayon pour commencer à peinturer.

![Photo](/420-5G4/images/DessinerPaysage/cliquer_icone_crayon_peinturer.png)


12. Sélectionnez des tuiles et glissez-les dans la zone d'affichage pour dessiner le paysage du jeu. Vous pouvez suivre mon dessin ci-dessous ou créer votre propre univers de jeu avec vos propres obstacles.

    Appuyez sur Shift pour sélectionner plusieurs tuiles à la fois dans l'ensemble des tuiles (*TileSet*).

    Cliquez sur l'icône souris pour sélectionner et glissez plusieurs tuiles dans la zone d'affichage (*Viewport*).

![Photo](/420-5G4/images/DessinerPaysage/zone_affichage_jeu.png)

</br>


## Étape 6 - Aperçu de notre jeu

1. On va démarrer le jeu pour avoir un aperçu de notre paysage. Cliquez en haut de l'éditeur l'icône Play.

![Photo](/420-5G4/images/CreerScenes/icone_play.png)

2. Une petite fenêtre apparaît. Cliquez sur *Choisir l'actuelle*.

3. On remarque que le paysage est coupé. On va le régler après avoir créé notre personnage.


</br>


## Étape 7 - Créer notre personnage
1. Pour créer notre personnage, on va créer une nouvelle scène. Cliquez sur *+* à côté de l'onglet *jeu*.

![Photo](/420-5G4/images/CreerPersonnage/ajouter_scene.png)


2. Cliquez + dans la section Scène pour ajouter notre noeud principal et pour créer notre personnage. 
</br> (Raccourci : Ctrl + A)


3. Cherchez dans la barre de recherche *CharacterBody2D*.

![Photo](/420-5G4/images/CreerPersonnage/search_character_body.png)


4. Cliquez sur *Créer*.


5. Cliquez droit sur *CharacterBody2D*, et ajoutez un noeud enfant afin de l'afficher dans notre scène.

![Photo](/420-5G4/images/CreerPersonnage/ajouter_noeud_enfant.png)


5. Cherchez dans la barre de recherche *Sprite2D*

![Photo](/420-5G4/images/CreerPersonnage/ajout_noeud_enfant_animated_sprite2D.png)


6. Voici ce que vous devriez avoir :
![Photo](/420-5G4/images/CreerPersonnage/resultats_ajout_animated_sprite2D.png) 


7. Dans la scène, sélectionnez *AnimatedSprite2D* et ses propriétés vont s'afficher dans la section droite de l'écran sous l'onglet *Inspecteur*.

</br>

## Étape 8 - Ajouter de l'animation à notre personnage

1. Das la section des propriétés, cherchez la propriété *Sprite Frames*. Cliquez sur la petite flèche, un menu apparaît. Sélectionnez *SpriteFrames*.

![Photo](/420-5G4/images/CreerPersonnage/proprietes_ajout_spriteframes.png)


2. En bas de l'écran, une section nommée *Animations / Trames d'animation* apparaît. Cliquez sur l'icône carrée avec des trous à côté de l'icône dossier pour ajouter des images à partir d'une feuille de sprite. 

![Photo](/420-5G4/images/CreerPersonnage/cliquer_icone_feuille_sprite.png)


3. Une fenêtre apparaît. Ouvrez le dossier *assets* pour ouvrir le sous-dossier *sprites*. Sélectionnez la feuille de sprite *knight.png*. Cliquez *Ouvrir*.

4. La fenêtre des trames apparaît pour afficher la feuille de sprite, qui permet de mettre toutes les images composant les animations d'un personnage dans une seule image. Cela évite d'avoir plusieurs différents fichiers pour un personnage.

![Photo](/420-5G4/images/CreerPersonnage/fenetre_trame_knight.png)


5. Avant d'utiliser les trames de la feuille sprite de ce personnage *knight*, on va séparer les dessins dans leur propre case. À droite de la fenêtre, changez ces propriétés :

    Horizontal : 8 
    </br>
    Vertical : 8


6. On va créer notre première animation de notre personnage. Sur la première ligne horizontale (idle), sélectionnez les quatre premières cases à partir de la gauche. Les chiffres affichés sont l'ordre de l'animation. Ensuite, cliquez sur *Ajouter 4 Trame(s)*.

![Photo](/420-5G4/images/CreerPersonnage/ajouter_trames_idle.png)


7. L'image du personnage est affichée dans la scène. Utilisez la roue de défilement de votre souris pour défiler afin d'agrandir l'image. 

8. L'image est floue, car par défaut, Godot essait de les rendre plus claires, mais pour les images pixelisées, cela ne fonctionne pas. On va désactiver ce paramètre par défaut. 

    Ouvrez l'onglet de l'écran *Projet*, cliquez sur *Paramètres du projet...*, cherchez sous la section *Rendu* et cliquez sur *Textures*.


9. Dans la catégorie *Textures de canvas*, changez la propriété de *Linear* à *Nearest*. L'image sera plus claire. Cliquez sur *Fermer*.

![Photo](/420-5G4/images/CreerPersonnage/changer_texture.png)


10. On va rendre l'animation plus vite. Dans la section en-bas de l'écran, changez le IPS à 10.0.

11. Changez le nom de l'animation *default* à *idle* en double-cliquant dessus.

12. Cliquez sur l'icône flèche pointée vers la droite entre l'icône bleue de bouclage et l'icône de poubelle. Il active l'animation dès le chargement du jeu.

13. Sélectionnez l'image du chevalier et déplacez sur l'entrecroisé de la scène.

![Photo](/420-5G4/images/CreerPersonnage/changements_idle_knight.png)


</br>

## Étape 9 - Collision du personnage
1. Pour que le personnage puisse interagir avec l'univers du jeu, on va l'ajouter une collision. Clique-droit sur la souris sur *CharacterBody2D* et cliquez sur *+ Ajouter un noeud enfant*.

2. Cherchez dans la barre de recherche *CollisionShape2D* pour la sélectionner.

3. Cliquez sur *Créer*.

4. Dans la section *Scène*, sélectionnez *CollisionShape2D* pour afficher les propriétés dans l'*Inspecteur* à droite de l'écran.

5. Cliquez la petite flèche à la propriété *Shape* pour afficher son menu. Sélectionnez *CircleShape2D*.

6. Un cercle apparaît sur le personnage. On va le réduire de taille pour l'ajuster à la taille de notre personnage en appuyant avec notre souris sur le point rouge à l'extrémité du cercle.

![Photo](/420-5G4/images/CreerPersonnage/ajuster_collision_knight.png)


7. Changer le nom *CharacterBody2D* à *Player* en double-cliquant dessus.

    L'autre alternative est de faire une clique-droit sur votre souris sur *CharacterBody2D*, et sélectionnez *Renommer*.

8. Sauvegarder la scène du personnage avec le raccourci Ctrl + S.

9. Cliquez sur *Enregistrer*.


</br>

## Étape 10 - Ajouter notre personnage dans la scène du jeu
1. Retourner à notre scène du jeu en cliquant sur l'onglet *jeu*.

2. Dans le système de fichiers, ouvrez le sous-dossier *scenes*. 

3. Sélectionnez *player.tscn* et glissez-le dans votre paysage du jeu.

![Photo](/420-5G4/images/AjouterPersoSceneJeu/glisser_personnage_scene_jeu.png)

4. On va démarrer le jeu pour avoir un aperçu de notre personnage dans le jeu. Cliquez en haut de l'éditeur l'icône Play.
    
5. Le personnage reste dans les airs. C'est normal, car nous n'avons pas codé les règles d'action sur la gravité. On le fera dans les prochaines étapes.
    
</br>


## Étape 11 - Point de vue du personnage
1. On va changer pour que la fenêtre reste centrée sur le personnage.

2. Dans la section *Scène* sur la racine *jeu*, clique-droit dessus et sélectionnez *+ Ajouter un noeud enfant...*.

3. Cherchez *Camera2D*. 

4. Cliquez *Créer* ou double-cliquez pour la sélectionner.

5. Dans la zone d'affichage, on voit un gros encadré rose. Si vous démarrez le jeu, on peut voir la scène entière de notre jeu.

![Photo](/420-5G4/images/AjouterPersoSceneJeu/encadre_rose_scene_jeu.png)


6. On va agrandir la vue au point de notre personnage. Lorsque le joueur joue, il pourra voir les actions de son personnage plus facilement. Déplacez le noeud enfant *Camera2D* sous *Player*.

7. Dans la section *scene*, cliquez sur *Camera2D* pour afficher ses propriétés à droite de l'écran. Changez les valeurs x et y de la propriété *Zoom* à 4.  

8. Activez la propriété *Position smoothing* pour que la caméra puisse suivre le personnage avec plus de fluidité.

8. Déplacez l'encadré rose avec le point au milieu sur le personnage. La vue suivra automatiquement le personnage lorsqu'on va jouer.

9. Démarrer le jeu. Vous verrez qu'on voit mieux le personnage.


</br>

## Étape 12 - Attacher un script à notre personnage
1. Retournons à notre scène de notre personnage Chevalier en cliquant sur l'onglet *player* pour lui ajouter un script afin de lui ajouter plus tard des actions.

    Si vous ne le trouvez pas, cherchez le fichier *player.tscn* sous le dossier *assets/scenes* dans le Système de fichiers. 

2. Sélectionnez "Player" dans la section *Scène*. Cliquez en-haut l'icône + feuillet pour ajouter un script au personnage.

![Photo](/420-5G4/images/AjouterActionsPersonnage/ajouter_script_personnage.png)


3. Cliquez sur l'icône Dossier pour changer de chemin. 

4. Sauvegardez ce script dans le dossier *Script*. Pour monter de dossier, cliquer sur ⬆️.

5. Le script s'ouvre. Godot nous offre un fichier de base avec du code.

![Photo](/420-5G4/images/AjouterActionsPersonnage/script_personnage_base.png)


6. Démarrer le jeu pour voir ce que le code fait avec l'icône ▶️ en-haut à droit de l'écran.

7. On remarque que le personnage tombe dans le jeu. Même si le paysage est dessiné, nous n'avons pas encore introduit de collisions où le personnage peut se tenir debout dessus. C'est comme un humain qui essaie de toucher un fantôme. Le fantôme, qui représente la plateforme du jeu, n'est pas encore en forme solide selon les règles de la physique et de la gravité.


</br>

## Étape 13 - Collision avec l'univers du jeu
1. Pour que le personnage ne tombe pas avec la gravité, on va retourner dans notre vue 2D. Cliquez en-haut au milieu de l'écran sur 2D.

2. Cliquez sur l'onglet *jeu*.

3. Dans la section *Scène*, sélectionnez *TileMapLayer* pour afficher ses propriétés à droite de l'écran.

4. Cliquez sur la valeur *TileSet* dans la propriété *Tile Set*. En dessous de *Tile Size*, cliquez sur la catégorie *Physics Layers* pour l'ouvrir.

5. Cliquez sur *+ Ajouter un élément*. Il n'y a pas de modifications à faire.

![Photo](/420-5G4/images/CollisionsUniversJeu/physics_layers_ajouter_element.png)


6. Agrandissez le panneau inférieur et cliquez sur *TileSet*. On ne veut pas se bloquer contre un arbre ou certains paysages de notre jeu. On va choisir les tuiles où le personnage ne peut pas traverser à travers.

7. Cliquez sur l'onglet *Peindre*.

8. Cliquez sur le menu déroulant de *Propriétés de la peintures* à *Calque physique 0*.

9. Dans l'ensemble des tuiles (*TileSet*), sélectionnez les tuiles que vous ne voulez pas que le personnage passe à travers.

    Pour désélectionner les tuiles choisies pour une forme physique solide, cliquez sur les trois petits points sous *Pointage :*. Cliquez sur *Vider*.

    Pour retourner à la sélection des formes physiques, cliquez les trois petits points sous *Pointage :*. Cliquez sur *Réinitialiser à la forme de tuile par défaut*.


>[!tip]- Tip
> __Raccourcis__
</br>
    Cliquez à l'intérieur de la zone d'affichage dans *Pointage*. Ensuite, appuyez sur une des lettres sur le claver :
</br>
</br>
> __F__ = Sélectionner et mettre une forme physique
</br>
> __C__ = Vider ou annuler la sélection physique

![Photo](/420-5G4/images/CollisionsUniversJeu/collision_tuiles_formes_physiques.png)


10. Certaines tuiles représentent des ponts en pierre. Il faut donc faire des collisions partielles pour éviter que le personnage se coince à ces emplacements.

11. Choisissez une tuile avec des pierres rondes, sélectionnez-la, allez dans la zone d'affichage et cliquez sur les quatre points pour ajuster la collision à l'image.

![Photo](/420-5G4/images/CollisionsUniversJeu/collision_partielle_forme_physique.png)


12. Répéter jusqu'à ce qu'il n'en reste plus.

13. Démarrer le jeu pour voir si le personnage ne traverse pas dans les blocs de murs. Le personnage peut se déplacer en cliquant à gauche et à droite sur le clavier. La barre d'espace permet de sauter.


</br>

## 10. Vérifier l'atelier avec la solution
Comparez avec la solution de l'atelier, voici le repo GitHub :
</br>
https://github.com/mayuSolar/atelier_debut_godot


Voici le [résultat final en vidéo](https://cmontmorency365-my.sharepoint.com/:v:/r/personal/1036969_cmontmorency_qc_ca/Documents/A26%20-%20Technologies%20%C3%A9mergentes/video_resultat_atelier_godot.mp4?d=w080dd3ee2db944958b8def83a540f453&csf=1&web=1&e=i7lsvj&nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJTdHJlYW1XZWJBcHAiLCJyZWZlcnJhbFZpZXciOiJTaGFyZURpYWxvZy1MaW5rIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXcifX0%3D).
</br>

</br>
</br>

## 👍 Bravo! Vous avez terminé l'atelier! 🎉


</br>
</br>
</br>

##### Références
Brackeys. (2024, 28 avril). How to make a Video Game - Godot Beginner Tutorial [Vidéo]. YouTube. https://www.youtube.com/watch?v=LOhfqjmasi0

Configuration requise. (s. d.). Godot Engine Documentation. https://docs.godotengine.org/fr/4.x/about/system_requirements.html#exported-godot-project

Mina Pêcheux. (2023, 20 septembre). Et si on parlait. . . des *bases des tilemaps* en Godot 4/C #  ?  [Vidéo]. YouTube. https://www.youtube.com/watch?v=vFhg3nwwsWw

__Images__ </br>
Télécharger .NET (Linux, MacOS et Windows) | .NET. (s. d.). Microsoft. https://dotnet.microsoft.com/fr-fr/download