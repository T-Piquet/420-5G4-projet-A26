+++
title = "Atelier"
weight = 3
+++

<!-- Votre atelier, avec un éventuelle lien vers un repos git. -->

Dans cet atelier, vous allez installer Godot 4.5.1, le configurer et créer un petit jeu 2D simple.

## Prérequis
Avant d'installer Godot, assurez-vous que votre ordinateur ou votre portable a ces critères au minimum : 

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
</br>

## 1. Installation et configuration du projet
Nous allons faire l'installation du moteur de jeu Godot, version 4.5.1.

1. Allez sur le site de Godot : https://godotengine.org/download/archive/

2. Cherchez Godot 4.5.1-stable.

3. Cliquez sur Download (Télécharger).

4. Repérez votre système d'exploitation et cliquez sur  « Standard ».

5. Extraire le fichier zip.

6. Ouvrez le fichier Godot_v4.5.1-stable_win64.exe.
![Photo](/420-5G4/images/ouvrir_fichier_telechargement.png)

7. Cliquez sur « +Créer un nouveau projet ».
![Photo](/420-5G4/images/godot_ouvert.png)

8. Écrivez le nom du projet « atelier_debut_godot ».
![Photo](/420-5G4/images/creer_nom_projet.png)

9. Cliquez sur  « Créer ».

10. L'éditeur Godot s'ouvre immédiatement.
![Photo](/420-5G4/images/editeur_ouvert.png)

</br>
</br>

## 2. Créer la scène de notre jeu
1. Téléchargez le paquet de CHimmyChim https://drive.google.com/drive/folders/1hYfdNzHXwcJ1vfRx159eGt5tt3RrVlKs. Nous allons utiliser son paquet pour créer la scène de notre jeu.
![Photo](/420-5G4/images/telecharger_paquet.png)

2. À gauche de l'éditeur, dans l'onglet « Scène », double-cliquez sur Scéne 2D.

3. Cliquez sur l'onglet en-haut « Scène », et « Enregistrer la scène » (Ctrl + S).

4. Le nom du fichier par défaut est « node_2d.tscn », cliquez sur « Enregistrer ».

5. À gauche et en-bas de l'éditeur, sélectionnez « icon.svg » et glissez l'image à l'intérieur et au milieu de l'écran.

6. On va démarrer le jeu. Cliquez en-haut de l'éditeur l'icône Play.
![Photo](/420-5G4/images/icone_play.png)

7. Une petite fenêtre apparaît. Cliquez sur « Choisir l'actuelle ».

8. Glissez le dossier du paquet téléchargé dans le Système de fichiers.

9. En-haut de l'éditeur, sous l'onglet « Projet », cliquez « Paramètres du projet ».
![Photo](/420-5G4/images/chemin_parametres_projet.png)

10. Sous l'onglet « Général », trouvez « Affichage », cliquez sur « Fenêtre ».

11. En-haut à droite de l'écran, cliquez sur « Paramètres avancées ».

12. Changez ces paramètres : </br>
    Largeur de la fenêtre d'affichage : 384 </br>
    Hauteur de la fenêtre d'affichage : 216 </br>
    Redéfinir la largeur de la fenêtre : 1280 </br>
    Redéfinir la hauteur de la fenêtre : 720 </br>
    Étirement -> Mode : canvas_items </br>

    Cliquez sur fermer.

13. Supprimer l'image.


</br>
</br>

## 3. Créer notre personnage
1. Pour commencer, on va créer notre premier noeud. Cliquez droit sur Node2D. Ajoutez un noeud enfant.
![Photo](/420-5G4/images/add_child_node.png)

2. Cherchez dans la barre de recherche « CharacterBody2D ».
![Photo](/420-5G4/images/search_character_body.png)

3. Cliquez sur « Créer ».

4. Cliquez droit sur CharacterBody2D, et ajoutez un autre noeud enfant.

5. Cherchez dans la barre de recherche « Sprite2D »

6. Voici ce que vous devriez avoir :
![Photo](/420-5G4/images/resultats_add_nodes.png)

7. Dans le système de fichiers, dans le dossier téléchargé, cherchez « PlayerType3.png » et glissez dans l'entrecroisé des lignes dans l'interface affichée.
![Photo](/420-5G4/images/add_playertype3.png)

8. 

9. 

10. 


</br>
</br>

## 4. Ajouter des actions



</br>
</br>


### BONUS - Si créer des tilemaps vous intéresse



</br>
</br>

## 4. Corrigé



##### Références
ChimmyChim. (2026, 17 février). How to start making games with Godot 4 !  [Vidéo]. YouTube. https://www.youtube.com/watch?v=k340oCBXW-0

Configuration requise. (s. d.). Godot Engine Documentation. https://docs.godotengine.org/fr/4.x/about/system_requirements.html#exported-godot-project

Mina Pêcheux. (2023, 20 septembre). Et si on parlait. . . des *bases des tilemaps* en Godot 4/C #  ?  [Vidéo]. YouTube. https://www.youtube.com/watch?v=vFhg3nwwsWw