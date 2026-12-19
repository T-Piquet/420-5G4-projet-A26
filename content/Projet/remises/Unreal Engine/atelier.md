+++
title = "Atelier Unreal Engine"
weight = 3
+++

## Atelier Unreal Engine – Robot et collecte de pièces

## Objectif de l'atelier

Dans cet atelier, vous devez créer un petit jeu avec Unreal Engine 5.

Le joueur doit collecter 20 pièces pendant qu'il évite un ennemi qui le poursuit.


## Préparation du niveau

Créez un niveau dans lequel le joueur peut se déplacer librement.

- Ajoutez une lumière sur le personnage principal.
- Ajoutez un robot dans le niveau.
- Faites en sorte que le robot suive le joueur.

### Étape 2 : Ajouter une lumière sur le personnage

1. Ouvrez `BP_ThirdPersonCharacter`.
2. Dans **Components**, sélectionnez **FollowCamera**, puis cliquez sur **+ Add → Spot Light**. La lumière devient enfant de la caméra et suivra donc le regard du joueur.


### Étape 3 : Créer le robot

1. Dans le Content Browser : **clic droit → New Folder** → `Enemy`.
2. Dans ce dossier : **clic droit → Blueprint Class → Character**. Nommez-le `BP_Enemy` et ouvrez-le.
3. Sélectionnez le component **Mesh (CharacterMesh0)** et réglez :
   - **Skeletal Mesh Asset** : `SKM_Manny_Simple`
   - **Location** : Z = -90
   - **Rotation** : Z = -90
   - **Anim Class** : `ABP_Unarmed`
4. Dans **Materials**, choisissez un matériau d'une autre couleur pour distinguer le robot du joueur (example: rouge).

### Étape 4 : Activer l'intelligence artificielle

1. Cliquez sur **Class Defaults** dans la barre du haut. Dans la section **Pawn** :
   - **Auto Possess AI** : `Placed in World or Spawned`
   - **AI Controller Class** : `AIController`
   - **Use Controller Rotation Yaw** : décoché
2. Sélectionnez le component **Character Movement** :
   - **Max Walk Speed** : 610(un peu plus vite que le joueur)
   - **Orient Rotation to Movement** : coché

### Étape 5 : Faire suivre le joueur

Dans l'**Event Graph** de `BP_Enemy` :

1. Depuis **Event BeginPlay**, ajoutez **Set Timer by Event** :
   - **Time** : 0.5 (Toutes les 0,5 seconde, le robot recalcule son chemin vers le joueur.)
   - **Looping** : coché
2. Depuis la broche rouge **Event** du timer, ajoutez **Add Custom Event** et nommez-le `SuivreJoueur`.
3. Depuis **SuivreJoueur**, ajoutez **AI MoveTo** :
   - **Pawn** : `Get a reference to self`
   - **Target Actor** : `Get Player Character`
   - **Acceptance Radius** : 50

![Programation de l'ennemi](EnnemiMouvement.png)

### Étape 6 : Ajouter la zone de navigation

Sans zone de navigation (*NavMesh*), l'IA ne sait pas où elle peut marcher.

1. Dans la barre d'outils, cliquez sur **Quick Add (+) → Volumes → Nav Mesh Bounds Volume**.
2. Agrandissez le volume (**Brush Settings** : X = 5000, Y = 5000, Z = 500) pour qu'il couvre tout le sol.
3. Appuyez sur **P** dans le Viewport : les zones praticables deviennent **vertes**.
4. Glissez `BP_Enemy` dans le niveau, sur une zone verte, puis testez avec **Play**.

### Étape 7 : Créer le matériau doré

1. Créez un dossier `Coin`. Dans ce dossier : **clic droit → Material**, nommez-le `M_Gold` et ouvrez-le.
2. Maintenez **3** et cliquez dans le graphe pour créer une couleur. Choisissez un jaune doré (R = 1, G = 0.7, B = 0) et reliez-la à **Base Color**.
3. Maintenez **1** et cliquez pour créer une valeur. Mettez **1** et reliez-la à **Metallic**.
4. Créez une deuxième valeur à **0.3** et reliez-la à **Roughness**.


### Étape 8 : Créer le Blueprint de la pièce

1. Dans `Coin` : **clic droit → Blueprint Class → Actor**. Nommez-le `BP_Coin`.
2. **+ Add → Static Mesh**, nommé `CoinMesh` :
   - **Static Mesh** : `Cylinder` (cochez **Show Engine Content** dans les options de la liste au besoin)
   - **Scale** : jouer avec les dimensions jusqu'à ça ressemble à une pièce
   - **Rotation** : X = 90
   - **Materials** : `M_Gold`
   - **Collision Presets** : `NoCollision`
3. **+ Add → Sphere Collision**. Vérifiez qu'elle est attachée à **DefaultSceneRoot** et non à `CoinMesh` :
   - **Sphere Radius** : 50
   - **Scale** : 1 / 1 / 1
   - **Collision Presets** : `OverlapAllDynamic`
4. **+ Add → Rotating Movement**, avec **Rotation Rate** Z = 180, pour que la pièce tourne.

### Étape 9 : Créer le compteur

1. Ouvrez `BP_ThirdPersonCharacter`.
2. Dans **My Blueprint**, cliquez sur **+** à côté de **Variables**. Nommez la variable `Coins`, type **Integer**.

### Étape 10 : Ramasser la pièce

Dans l'**Event Graph** de `BP_Coin` :

1. Sélectionnez **Sphere**, puis dans Details → **Events**, cliquez sur **+** à côté de **On Component Begin Overlap**.
2. Depuis **Other Actor**, ajoutez **Cast To BP_ThirdPersonCharacter**.
3. Depuis **As BP Third Person Character**, ajoutez **Get Coins**, puis un nœud **+** (Add) avec la valeur **1**.
4. Depuis **As BP Third Person Character**, ajoutez **Set Coins** et reliez le résultat de l'addition à son entrée **Coins**.
5. Après **Set Coins**, ajoutez **Destroy Actor** (Target = self).

![Coin programmation](coinFinal.png)

> [!info]
> Un fil va toujours d'une **sortie** (à droite d'un nœud) vers une **entrée** (à gauche). Pour supprimer un fil, maintenez **Alt** et cliquez sur une de ses broches.

### Étape 11 : Placer les pièces

1. Glissez `BP_Coin` dans le niveau.
2. Pour la copier, maintenez **Alt** et déplacez la pièce avec une flèche. Placez **au moins 20 pièces**.
3. Testez avec **Play** : les pièces doivent disparaître au contact du joueur.

### Étape 12 : Afficher le compteur (HUD)

1. Dans `Coin` : **clic droit → User Interface → Widget Blueprint → User Widget**. Nommez-le `WBP_HUD`.
2. Dans la **Palette**, glissez un **Canvas Panel**, puis un **Text** à l'intérieur.
3. Placez le texte en haut à gauche, avec **Anchors** en haut à gauche et **Font Size** à 32.

![Interface widget](InterfaceWidget.png)


4. À côté de la propriété **Text**, cliquez sur **Bind → Create Binding** et construisez :

```text
[GetText] ──► [Cast To BP_ThirdPersonCharacter] ──► [Return Node]
                 ▲ Object                              ▲ Return Value
[Get Owning Player Pawn]   [Get Coins] ──► [Format Text "Pièces : {Coins}"]
```

> [!info]
> Utilisez **Get Owning Player Pawn** (le personnage) et non **Get Owning Player** (le contrôleur), sinon le Cast échoue.

5. Dans `BP_ThirdPersonCharacter`, affichez le HUD au démarrage :

```text
[Event BeginPlay] ──► [Create Widget (Class = WBP_HUD)] ──► [Add to Viewport]
                          ▲ Owning Player
                 [Get Player Controller]
```


### Étape 13 : Créer l'écran Game Over

1. Créez un dossier `UI`. Dans ce dossier, créez un **Widget Blueprint** nommé `WBP_EndScreen`.
2. Dans le **Designer**, ajoutez un **Canvas Panel**, puis :
   - un **Text** centré : `GAME OVER`, taille 36 ;
   - un **Button** centré sous le texte, avec un **Text** à l'intérieur : `Recommencer`.
3. Sélectionnez le **Button**. Dans Details → **Events**, cliquez sur **+** à côté de **On Clicked**.
4. Dans le **Graph**, construisez :

![Programmation bouton](BoutonWidget.png)

Le niveau est rechargé : le joueur, les pièces et le robot reviennent à leur état de départ.

### Étape 14 : Détecter le contact avec le robot

1. Ouvrez `BP_Enemy` et cliquez sur **Capsule component** :
2. Dans le menu détail de droite allez jusqu'aux évents et rajouter le On Component Begin Overlap
3. Construisez la logique suivante :

![Ennemi contact](EnnemiContact.png)

   - Pour **Create Widget**, **Set Show Mouse Cursor** et **Set Input Mode UI Only**, branchez **Get Player Controller** sur *Owning Player*, *Target* ou *Player Controller*.
   - **Do Once** empêche l'écran de s'afficher plusieurs fois.
   - **Set Game Paused** arrête le robot et le joueur.


### Étape 15 : Créer l'écran de victoire

1. Dans le Content Browser, faites un **clic droit** sur `WBP_EndScreen` → **Duplicate**. Nommez la copie `WBP_Victory`.
2. Ouvrez-la et modifiez le texte : `Bien joué, vous avez gagné`

Le bouton **Recommencer** fonctionne déjà, puisque sa logique a été copiée avec le widget.

### Étape 16 : Vérifier le nombre de pièces

La vérification se fait **à chaque collecte**. C'est le seul moment où le nombre de pièces change.

1. Ouvrez `BP_Coin`.
2. Entre **Set Coins** et **Destroy Actor**, ajoutez la vérification :

```text
[Set Coins] ──► [Branch : Coins >= 20 ?]
                   ├─(True)──► [Create Widget (WBP_Victory)] ──► [Add to Viewport]
                   │             ──► [Set Show Mouse Cursor] ──► [Set Input Mode UI Only]
                   │             ──► [Set Game Paused] ──► [Destroy Actor]
                   └─(False)─► [Destroy Actor]
```

   - Depuis la sortie **Coins** du **Set Coins**, ajoutez un nœud **>=** et entrez **20**.
   - Reliez le résultat à la condition du **Branch**.
   - Sur la sortie **True**, refaites la même chaîne qu'à l'étape 14, avec `WBP_Victory`.
   - Reliez la fin de la chaîne **True** et la sortie **False** au **Destroy Actor**.


## Résultat attendu

À la fin de l'atelier, vous devez avoir créé un jeu fonctionnel comprenant :

- Un personnage contrôlable.
- Un robot qui suit le joueur.
- Un système de collecte de pièces.
- Un compteur de pièces.
- Un ennemi qui peut faire perdre le joueur.
- Un écran Game Over.
- Un écran de victoire après la collecte de 20 pièces.
- Des boutons permettant de recommencer la partie.


## Dépot git du projet

[https://github.com/ChristianBostan/ProjetUnrealEngine](https://github.com/ChristianBostan/ProjetUnrealEngine)