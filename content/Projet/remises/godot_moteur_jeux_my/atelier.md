+++
title = "Atelier"
weight = 3
+++

<!-- Votre atelier, avec un éventuelle lien vers un repos git. -->

Dans cet atelier, vous allez télécharger Godot 4.5.1 avec C# et installer SDK .NET. Ensuite, on va créer un petit jeu 2D simple.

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
</br>

## 1. Télécharger Godot
Parmi les deux types de téléchargement Standard et .NET, nous allons télécharger le moteur de jeu Godot .NET (C#), version 4.5.1. La version standard inclut seulement le language de programmation de Godot, GDScript. Dans cet atelier, on va apprendre à utiliser C# avec GDScript.

Puisque le fichier téléchargé de Godot est un conteneur, il n'y a pas d'installation et de configuration à faire.

1. Allez sur le site de Godot : https://godotengine.org/download/archive/

2. Cherchez Godot 4.5.1-stable.

3. Cliquez sur Download (Télécharger).

4. Repérez votre système d'exploitation et cliquez sur  « .NET » afin de pouvoir coder avec C#.

5. Extraire le fichier zip.

</br>
</br>

## 2. Installer SDK .NET
1. Téléchargez le SDK .NET 11.0 pour votre système d'exploitation sur ce site :
</br> https://dotnet.microsoft.com/fr-fr/download

![Photo](/420-5G4/images/InstallerSDK/site_telecharger_sdkNET.png)

2. Ouvrez le fichier téléchargé, nommé dotnet-sdk-11.0.101-win-x64.exe

3. Cliquez sur Installer.
![Photo](/420-5G4/images/InstallerSDK/ouvrir_sdknet_telecharger.png)

4. Lorsque vous avez fini d'installer, cliquez sur Fermer.

</br>
</br>

## 3. Créer notre projet
1. Ouvrez le fichier téléchargé de Godot, nommé Godot_v4.5.1-stable_mono_win64.exe.

![Photo](/420-5G4/images/CreerProjet/ouvrir_fichier_telecharger_godot.png)

2. Cliquez sur « +Créer un nouveau projet ».

![Photo](/420-5G4/images/CreerProjet/godot_ouvert.png)

3. Écrivez le nom du projet « atelier_debut_godot ».

![Photo](/420-5G4/images/CreerProjet/creer_nom_projet.png)

4. Cliquez sur  « Créer ».

5. L'éditeur Godot s'ouvre immédiatement.

![Photo](/420-5G4/images/CreerProjet/editeur_ouvert.png)

</br>
</br>

## 4. Créer la scène de notre jeu
1. Téléchargez le paquet de CHimmyChim https://drive.google.com/drive/folders/1hYfdNzHXwcJ1vfRx159eGt5tt3RrVlKs. 

    Nous allons utiliser son paquet pour créer la scène de notre jeu.

![Photo](/420-5G4/images/CreerScenes/telecharger_paquet.png)

2. À gauche de l'éditeur, dans l'onglet « Scène », double-cliquez sur Scéne 2D.

3. Cliquez sur l'onglet en-haut « Scène », et « Enregistrer la scène » (Raccourci clavier : Ctrl + S).

4. Le nom du fichier par défaut est « node_2d.tscn », cliquez sur « Enregistrer ».

5. À gauche et en-bas de l'éditeur, sélectionnez « icon.svg » et glissez l'image à l'intérieur et au milieu de l'écran.

6. On va démarrer le jeu. Cliquez en-haut de l'éditeur l'icône Play.
![Photo](/420-5G4/images/CreerScenes/icone_play.png)

7. Une petite fenêtre apparaît. Cliquez sur « Choisir l'actuelle ».

8. Glissez le dossier du paquet téléchargé dans le Système de fichiers.

9. En-haut de l'éditeur, sous l'onglet « Projet », cliquez « Paramètres du projet ».
![Photo](/420-5G4/images/CreerScenes/chemin_parametres_projet.png)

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

## 5. Créer notre personnage
1. Pour commencer, on va créer notre premier noeud. Cliquez droit sur Node2D. Ajoutez un noeud enfant.

![Photo](/420-5G4/images/CreerPersonnage/add_child_node.png)

2. Cherchez dans la barre de recherche « CharacterBody2D ».

![Photo](/420-5G4/images/CreerPersonnage/search_character_body.png)

3. Cliquez sur « Créer ».

4. Cliquez droit sur CharacterBody2D, et ajoutez un autre noeud enfant.

5. Cherchez dans la barre de recherche « Sprite2D »

6. Voici ce que vous devriez avoir :

![Photo](/420-5G4/images/CreerPersonnage/resultats_add_nodes.png)

7. Dans le système de fichiers, dans le dossier téléchargé, cherchez « PlayerType3.png » et glissez dans l'entrecroisé des lignes dans l'interface affichée.

![Photo](/420-5G4/images/CreerPersonnage/add_playertype3.png)

8. 

9. 

10. 


</br>
</br>

## 6. Ajouter des actions



</br>
</br>

## 7. Solution
Voici le repo GitHub où se trouve la solution à l'atetlier : [INSÉRER LIEN]

</br>
</br>

## BONUS - Si créer des tilemaps vous intéresse



</br>
</br>




##### Références
ChimmyChim. (2026, 17 février). How to start making games with Godot 4 !  [Vidéo]. YouTube. https://www.youtube.com/watch?v=k340oCBXW-0

Configuration requise. (s. d.). Godot Engine Documentation. https://docs.godotengine.org/fr/4.x/about/system_requirements.html#exported-godot-project

Mina Pêcheux. (2023, 20 septembre). Et si on parlait. . . des *bases des tilemaps* en Godot 4/C #  ?  [Vidéo]. YouTube. https://www.youtube.com/watch?v=vFhg3nwwsWw

__Images__ </br>
Télécharger .NET (Linux, MacOS et Windows) | .NET. (s. d.). Microsoft. https://dotnet.microsoft.com/fr-fr/download