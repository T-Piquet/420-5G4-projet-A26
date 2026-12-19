+++
title = "Atelier"
weight = 3
+++

Dans cet atelier, on apprend l'architecture client-serveur Roblox Studio en quatre exercices : l'interface, un premier script Luau, un événement qui réagit au joueur, puis une communication entre le client et le serveur.

> [!info] Durée prévue
> Environ 1 à 3 heures pour quelqu'un qui n'a jamais utiliser Roblox Studio.

## Installation

> [!warning] Pas de Dockerfile pour cet atelier
> Roblox Studio est une application graphique qui fonctionne seulement sur **Windows** et **macOS**. Elle a besoin d'une carte graphique et d'une connexion à votre compte Roblox. Donc on ne peut pas la faire rouler dans un conteneur Docker. Sur Linux, il faut utiliser une machine Windows ou macOS.

1. Créez un compte gratuit sur [roblox.com](https://www.roblox.com/). Si vous avez déjà un compte, vous pouvez l'utiliser.
2. Allez sur [create.roblox.com](https://create.roblox.com/), puis cliquez sur **Start Creating** pour télécharger Roblox Studio.
3. Lancez l'installateur, puis connectez-vous dans Studio avec votre compte.
4. Sur l'écran d'accueil, choisissez **New → Baseplate**. Vous obtenez un plan vide avec un sol gris et un point d'apparition (`SpawnLocation`).
5. Dans l'onglet **View** (ou le menu **Window**), assurez-vous que les fenêtres **Explorer**, **Properties** et **Output** sont ouvertes. On va s'en servir dans tous les exercices.

![Interface de Roblox Studio avec Explorer, Properties et Output](../images/studio-interface.png)

## Exercice 1 : Interface Roblox Studio

**But :** Comprendre comment les objets sont organisés dans l'Explorer et comment on modifie leurs propriétés.

1. Dans l'Explorer, dépliez `Workspace`. Repérez la `Baseplate` et la `SpawnLocation`.
2. Dans l'onglet **Home**, cliquez sur **Part** pour ajouter un bloc dans la scène. Vérifiez qu'il apparaît dans `Workspace`.
3. Sélectionnez votre `Part`, puis, dans **Properties** :
   - changez son nom pour `MonBloc` ;
   - changez sa couleur (`Color`) ;
   - changez sa taille (`Size`) pour `6, 1, 6`.
4. Déplacez le bloc dans les airs avec l'outil **Move**.
5. Lancez le jeu avec **Play** (F5). Que se passe-t-il ? Arrêtez le test, cochez la propriété `Anchored` du bloc, puis relancez. Quelle est la différence ?

![Le bloc MonBloc sélectionné et sa fenêtre Properties (BrickColor, Color, Name, Size)](../images/ex1-properties.png)

## Exercice 2 : Premier script Luau

**But :** écrire un script qui roule sur le serveur et qui crée un objet par le code.

1. Dans l'Explorer, survolez `ServerScriptService`, cliquez sur le **+** et ajoutez un `Script`.
2. Faites afficher un message de bienvenue dans la fenêtre **Output** avec `print`.
3. Dans le même script, créez une nouvelle `Part` avec `Instance.new`. Donnez-lui un nom, une taille, une position au-dessus du sol et une couleur, puis placez-la dans `workspace`.
4. Laissez la Part **non ancrée**. Lancez le jeu : la Part devrait tomber toute seule grace a la physique du moteur.
5. Ajoutez une boucle `for` qui change la couleur de la Part 5 fois, avec une pause d'une seconde entre chaque changement (`task.wait`). Affichez le numéro du changement dans l'Output.

> [!tip] Astuce
> Utilisez `task.wait()` et non `wait()`, qui est l'ancienne version. Beaucoup d'anciens tutoriels utilisent encore `wait()`.

## Exercice 3 : Interaction (une plateforme qui réagit au joueur)

**But :** utiliser un événement pour réagir quand un joueur touche un objet.

1. Ajoutez une `Part` ancrée nommée `Plateforme`, assez grande pour marcher dessus.
2. Ajoutez un `Script` **directement dans** la `Plateforme`. Dans le script, `script.Parent` vous donne la plateforme.
3. Connectez une fonction à l'événement `Touched` de la plateforme.
4. Dans cette fonction, vérifiez que c'est bien un joueur qui touche la plateforme : son parent doit contenir un `Humanoid`.
5. Quand un joueur la touche, la plateforme doit :
   - devenir verte ;
   - après 1 seconde, devenir presque transparente et laisser passer le joueur (`CanCollide`) ;
   - après 3 secondes, revenir comme avant.
6. Testez avec **Play**. Remarquez que `Touched` se déclenche plusieurs fois de suite. Ajoutez une variable (*debounce*) pour que l'effet ne se lance qu'une fois à la fois.

![Une plateforme qui devient verte quand le joueur la touche](../images/test-client-serveur.png)

## Exercice 4 : Client-serveur (RemoteEvent et interface)

**But :** faire communiquer le client et le serveur avec un `RemoteEvent`, et comprendre pourquoi le serveur doit valider les demandes.

1. Dans `ReplicatedStorage`, ajoutez un `RemoteEvent` nommé `DemandePiece`.
2. Dans `StarterGui`, ajoutez un `ScreenGui`, puis un `TextButton` dedans. Mettez le texte « Créer une Part » sur le bouton.
3. Dans le bouton, ajoutez un `LocalScript`. Quand le joueur clique sur le bouton, le script envoie une demande au serveur avec le `RemoteEvent`.
4. Dans `ServerScriptService`, ajoutez un `Script` qui écoute ce `RemoteEvent`. Quand il reçoit une demande, il crée une `Part` de couleur aléatoire au-dessus du joueur qui a cliqué.
5. Côté serveur, limitez chaque joueur à une Part toutes les 2 secondes. Le serveur ne doit jamais faire confiance au client.
6. Testez avec **Test → Clients and Servers**, avec 2 joueurs. Est-ce que les deux joueurs voient les Parts ?

**Question de réflexion :** que se passerait-il si le `LocalScript` créait la Part lui-même, sans passer par le serveur ?

![Structure de l'exercice 4 : DemandePiece dans ReplicatedStorage, ServeurPieces dans ServerScriptService, et le bouton avec son LocalScript dans StarterGui](../images/ex4-explorer.png)

## Corrigé

### Exercice 1

Pas de code. On doit avoir ouvert un *Baseplate*, ajouté une `Part` dans le `Workspace` avec l'onglet **Home → Part**, et modifié ses propriétés (`Color`, `Size`, `Anchored`) dans la fenêtre **Properties**.

Réponse à la question : sans `Anchored`, le bloc tombe au sol dès qu'on lance le jeu, parce que le moteur physique l'attire vers le bas. Avec `Anchored` coché, il reste fixer dans les airs.

### Exercice 2

`Script` placé dans `ServerScriptService` :

```lua
print("Bonjour depuis le serveur!")

-- Créer une Part par le code
local part = Instance.new("Part")
part.Name = "MaPiece"
part.Size = Vector3.new(4, 1, 4)
part.Position = Vector3.new(0, 10, 0)
part.BrickColor = BrickColor.new("Bright red")
part.Anchored = false -- elle tombe grâce au moteur physique
part.Parent = workspace

-- Boucle : changer la couleur 5 fois
for i = 1, 5 do
	task.wait(1)
	part.BrickColor = BrickColor.random()
	print("Changement de couleur", i)
end
```

### Exercice 3

`Script` placé **dans** une `Part` ancrée nommée `Plateforme` :

```lua
local plateforme = script.Parent
local enCours = false -- anti-rebond (debounce)

plateforme.Touched:Connect(function(autre)
	local humanoid = autre.Parent:FindFirstChildOfClass("Humanoid")
	if humanoid == nil or enCours then
		return
	end

	enCours = true
	plateforme.BrickColor = BrickColor.new("Lime green")
	task.wait(1)
	plateforme.Transparency = 0.8
	plateforme.CanCollide = false -- le joueur tombe à travers

	task.wait(3)
	plateforme.Transparency = 0
	plateforme.CanCollide = true
	plateforme.BrickColor = BrickColor.new("Medium stone grey")
	enCours = false
end)
```

### Exercice 4

1. Dans `ReplicatedStorage`, créer un `RemoteEvent` nommé `DemandePiece`.
2. Dans `StarterGui`, créer un `ScreenGui` contenant un `TextButton` nommé `Bouton`.

`LocalScript` placé dans le `TextButton` (client) :

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local demandePiece = ReplicatedStorage:WaitForChild("DemandePiece")

script.Parent.Activated:Connect(function()
	demandePiece:FireServer()
end)
```

`Script` placé dans `ServerScriptService` (serveur) :

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local demandePiece = ReplicatedStorage:WaitForChild("DemandePiece")

local dernierAppel = {} -- limite d'une Part par 2 secondes par joueur

demandePiece.OnServerEvent:Connect(function(joueur)
	-- Ne jamais faire confiance au client : on valide côté serveur
	local maintenant = os.clock()
	if dernierAppel[joueur] and maintenant - dernierAppel[joueur] < 2 then
		return
	end
	dernierAppel[joueur] = maintenant

	local personnage = joueur.Character
	local racine = personnage and personnage:FindFirstChild("HumanoidRootPart")
	if racine == nil then
		return
	end

	local part = Instance.new("Part")
	part.Size = Vector3.new(2, 2, 2)
	part.BrickColor = BrickColor.random()
	part.Position = racine.Position + Vector3.new(0, 5, 0)
	part.Parent = workspace -- créée par le serveur : visible par tous les joueurs
end)

game:GetService("Players").PlayerRemoving:Connect(function(joueur)
	dernierAppel[joueur] = nil
end)
```

Point à faire remarquer : si le `LocalScript` créait la Part lui-même, seul ce joueur la verrait, parce que les changements du client ne sont pas répliqués au serveur.
