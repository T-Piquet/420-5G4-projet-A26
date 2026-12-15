+++
title = "Atelier"
weight = 3
+++

<!--
  Durée visée : 2-3 h pour un débutant (≈ 45 min pour quelqu'un qui connaît).
  Les consignes doivent être rédigées par toi. Inclure un corrigé.
-->

## Installation

<!-- Créer un compte Roblox, installer Roblox Studio (Windows / macOS seulement : pas de Dockerfile possible, à expliquer). -->

## Exercice 1 : Prise en main de l'interface

## Exercice 2 : Premier script Luau

## Exercice 3 : Interaction (événements, ex. une plateforme qui réagit au joueur)

## Exercice 4 : Client-serveur (RemoteEvent, interface utilisateur)

## Corrigé

### Exercice 1

Pas de code. On doit avoir ouvert un *Baseplate*, ajouté une `Part` dans le `Workspace` avec l'onglet **Home → Part**, et modifié ses propriétés (`Color`, `Size`, `Anchored`) dans la fenêtre **Properties**.

### Exercice 2

`Script` placé dans `ServerScriptService` :

```lua
print("Bonjour depuis le serveur!")

-- Créer une pièce par le code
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

local dernierAppel = {} -- limite d'une pièce par 2 secondes par joueur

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

Point à faire remarquer : si le `LocalScript` créait la pièce lui-même, seul ce joueur la verrait, parce que les changements du client ne sont pas répliqués au serveur.
