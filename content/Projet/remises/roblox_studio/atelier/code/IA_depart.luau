-- CODE DE DÉPART de l'atelier : IA de l'ennemi
-- Script (serveur) placé directement dans le modèle « Ennemi »
--
-- Le code fourni est complet. Vous complétez les fonctions marquées
-- « À COMPLÉTER (partie X) », dans l'ordre des parties de l'atelier.
-- En attendant, chaque fonction à compléter ne fait rien de dangereux :
-- vous pouvez lancer le jeu (F5) après chaque exercice.

local Players = game:GetService("Players")
local PathfindingService = game:GetService("PathfindingService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local Difficulte = require(ReplicatedStorage:WaitForChild("Difficulte"))

local ennemi = script.Parent
local humanoid = ennemi:WaitForChild("Humanoid")
local racine = ennemi:WaitForChild("HumanoidRootPart")
local dossierPatrouille = workspace:WaitForChild("Patrouille")

-- Réglages fixes (les autres dépendent de la difficulté, voir le module Difficulte)
local PORTEE_OUIE = 12 -- l'ennemi entend un joueur à moins de 12 studs, même dans son dos
local PORTEE_ATTAQUE = 5 -- distance à partir de laquelle il peut frapper
local DUREE_RECHERCHE = 8 -- secondes de recherche avant d'abandonner
local INTERVALLE = 0.1 -- secondes entre deux décisions de l'IA

-- Le serveur garde le contrôle de la physique de l'ennemi
racine:SetNetworkOwner(nil)

-- Un objet Path réutilisé à chaque calcul de chemin
local chemin = PathfindingService:CreatePath({
	AgentRadius = 2,
	AgentHeight = 5,
	AgentCanJump = true,
})

-- Les rayons ignorent le corps de l'ennemi lui-même
local parametresRayon = RaycastParams.new()
parametresRayon.FilterType = Enum.RaycastFilterType.Exclude
parametresRayon.FilterDescendantsInstances = { ennemi }

-- La « mémoire » de l'ennemi
local etat = nil -- "Patrouille", "Poursuite", "Attaque" ou "Recherche"
local dernierCoup = 0 -- moment du dernier coup porté
local dernierePosition = nil -- dernier endroit où l'ennemi a perçu un joueur
local finRecherche = nil -- moment où l'ennemi abandonnera la recherche
local prochaineFouille = 0 -- moment où il choisira un nouvel endroit à fouiller
local indexPatrouille = 1 -- point de patrouille visé

-- Un symbole au-dessus de la tête montre l'état de l'ennemi
local indicateur = Instance.new("BillboardGui")
indicateur.Size = UDim2.fromOffset(60, 60)
indicateur.StudsOffset = Vector3.new(0, 2.5, 0)
indicateur.AlwaysOnTop = true
indicateur.Parent = ennemi:WaitForChild("Head")

local symbole = Instance.new("TextLabel")
symbole.Size = UDim2.fromScale(1, 1)
symbole.BackgroundTransparency = 1
symbole.Font = Enum.Font.GothamBlack
symbole.TextScaled = true
symbole.TextStrokeTransparency = 0
symbole.Text = ""
symbole.Parent = indicateur

local SYMBOLES = {
	Patrouille = { texte = "", couleur = Color3.new(1, 1, 1) },
	Recherche = { texte = "?", couleur = Color3.fromRGB(255, 200, 0) },
	Poursuite = { texte = "!", couleur = Color3.fromRGB(255, 60, 60) },
	Attaque = { texte = "!!", couleur = Color3.fromRGB(255, 60, 60) },
}

local function changerEtat(nouvelEtat)
	if nouvelEtat ~= etat then
		etat = nouvelEtat
		ennemi:SetAttribute("Etat", etat)
		symbole.Text = SYMBOLES[etat].texte
		symbole.TextColor3 = SYMBOLES[etat].couleur
		print("Ennemi :", etat)
	end
end

-- (fourni) Les réglages de la difficulté choisie (voir le module Difficulte, partie 9)
local function lireReglages()
	local niveau = ReplicatedStorage:GetAttribute("Difficulte")
	return Difficulte.NIVEAUX[niveau] or Difficulte.NIVEAUX.Normal
end

-- PARTIE 4 : aucun obstacle entre l'ennemi et le personnage?
local function aLigneDeVue(personnage)
	-- À COMPLÉTER (partie 4) : lancez un rayon (workspace:Raycast) de racine.Position
	-- vers personnage.HumanoidRootPart.Position, avec parametresRayon.
	-- Retournez true si la partie touchée fait partie du personnage (IsDescendantOf).
	return false
end

-- PARTIE 4 : la position est-elle devant l'ennemi, dans son champ de vision?
local function estDansChampDeVision(position, angle)
	-- À COMPLÉTER (partie 4) : direction vers la position (.Unit), produit scalaire
	-- (:Dot) avec racine.CFrame.LookVector, comparé à math.cos(math.rad(angle / 2)).
	return false
end

-- PARTIES 3 et 4 : le joueur vivant le plus proche que l'ennemi perçoit
local function percevoir(reglages)
	local cible = nil
	local distanceMin = math.huge

	for _, joueur in Players:GetPlayers() do
		-- À COMPLÉTER (partie 3) :
		-- 1. Récupérez joueur.Character (attention : il peut valoir nil).
		-- 2. Récupérez son Humanoid (FindFirstChildOfClass) et sa HumanoidRootPart.
		-- 3. Ignorez les joueurs morts (Health <= 0).
		-- 4. Calculez la distance entre les deux : (a - b).Magnitude.
		-- 5. Gardez le plus proche à moins de reglages.porteeVision (cible, distanceMin).
		-- PARTIE 4 : à l'étape 5, gardez plutôt le joueur s'il est VU ou ENTENDU.
	end

	return cible, distanceMin
end

-- (fourni) Débogage : rend visible le mouvement de l'ennemi (exercice 5.2)
-- Mettez true pour voir les billes : bleues = chemin calculé, rouge = destination actuelle
local MONTRER_MOUVEMENT = false
local marqueurs = {}

local function ajouterMarqueur(position, couleur, taille)
	if not MONTRER_MOUVEMENT then
		return
	end
	local bille = Instance.new("Part")
	bille.Shape = Enum.PartType.Ball
	bille.Size = Vector3.one * taille
	bille.Position = position + Vector3.new(0, 0.5, 0) -- un peu au-dessus du sol
	bille.Anchored = true
	bille.CanCollide = false -- ne bloque personne, ni le pathfinding
	bille.CanQuery = false -- ignorée par les rayons de aLigneDeVue et par les armes
	bille.CanTouch = false
	bille.Material = Enum.Material.Neon
	bille.Color = couleur
	bille.Parent = ennemi -- dans le modèle : les billes disparaissent avec lui
	table.insert(marqueurs, bille)
end

local function effacerMarqueurs()
	for _, bille in marqueurs do
		bille:Destroy()
	end
	table.clear(marqueurs)
end

-- PARTIE 5 : avancer d'un point de passage vers la destination
local function suivreChemin(destination)
	-- À COMPLÉTER (partie 5) :
	-- 1. Appelez chemin:ComputeAsync(racine.Position, destination) dans un pcall.
	-- 2. En cas d'échec (erreur ou chemin.Status ~= Enum.PathStatus.Success) :
	--    humanoid:MoveTo(destination) en ligne droite (plan B), puis return.
	-- 3. Pour chaque point de chemin:GetWaypoints(), appelez
	--    ajouterMarqueur(point.Position, Color3.fromRGB(0, 170, 255), 0.6).
	-- 4. Prenez le 2e point (le 1er est la position actuelle de l'ennemi). Si son
	--    Action est Enum.PathWaypointAction.Jump, mettez humanoid.Jump = true.
	--    Puis marchez vers lui avec humanoid:MoveTo.
end

-- (fourni) Distance horizontale (on ignore la hauteur)
local function distanceAuSol(position)
	local ecart = position - racine.Position
	return Vector3.new(ecart.X, 0, ecart.Z).Magnitude
end

-- PARTIE 6 : frapper, au plus une fois par délai d'attaque
local function attaquer(personnage, reglages)
	-- À COMPLÉTER (partie 6) : si reglages.delaiAttaque secondes sont passées depuis
	-- dernierCoup (utilisez time()), mémorisez le moment présent dans dernierCoup et
	-- appelez personnage.Humanoid:TakeDamage(reglages.degats).
	-- PARTIE 7 : si ce coup élimine le joueur, remettez dernierePosition à nil.
end

-- PARTIE 7 : faire le tour des points de patrouille, dans l'ordre de leur nom
local function patrouiller()
	local points = dossierPatrouille:GetChildren()
	if #points == 0 then
		humanoid:MoveTo(racine.Position)
		return
	end
	table.sort(points, function(a, b)
		return a.Name < b.Name
	end)

	if indexPatrouille > #points then
		indexPatrouille = 1
	end
	local point = points[indexPatrouille]

	-- À COMPLÉTER (partie 7) : à moins de 4 studs du point (distanceAuSol), visez le
	-- point suivant (indexPatrouille); sinon, marchez vers lui avec suivreChemin.
	-- En attendant, l'ennemi reste sur place :
	humanoid:MoveTo(racine.Position)
end

-- PARTIE 7 : aller voir la dernière position connue et fouiller autour
local function rechercher()
	-- À COMPLÉTER (partie 7) :
	-- 1. Au début d'une recherche (finRecherche == nil) :
	--    finRecherche = time() + DUREE_RECHERCHE.
	-- 2. Temps écoulé : oubliez le joueur (dernierePosition et finRecherche à nil).
	-- 3. Sinon, à plus de 4 studs de dernierePosition (distanceAuSol) :
	--    suivreChemin vers elle.
	-- 4. Sinon, une fois par seconde (prochaineFouille), MoveTo vers un endroit au
	--    hasard autour : math.random(-8, 8) en X et en Z.
	-- En attendant, l'ennemi oublie le joueur tout de suite :
	dernierePosition = nil
end

-- (fourni) Quand un joueur le touche, l'ennemi sait d'où vient le tir
local evenementTouche = ServerScriptService:WaitForChild("Blaster"):WaitForChild("Events"):WaitForChild("Tagged")
evenementTouche.Event:Connect(function(joueur, humanoidTouche)
	if humanoidTouche ~= humanoid then
		return
	end
	local personnage = joueur.Character
	local hrp = personnage and personnage:FindFirstChild("HumanoidRootPart")
	if hrp then
		dernierePosition = hrp.Position
		finRecherche = nil
	end
end)

-- (fourni) Boucle principale : une machine à états à quatre états
while humanoid.Health > 0 do
	effacerMarqueurs() -- efface les billes de la décision précédente
	local reglages = lireReglages()
	humanoid.WalkSpeed = reglages.vitesse

	local cible, distance = percevoir(reglages)

	if cible then
		-- L'ennemi perçoit un joueur : il mémorise sa position
		dernierePosition = cible.HumanoidRootPart.Position
		finRecherche = nil

		if distance <= PORTEE_ATTAQUE then
			changerEtat("Attaque")
			humanoid:MoveTo(cible.HumanoidRootPart.Position)
			attaquer(cible, reglages)
		else
			changerEtat("Poursuite")
			if aLigneDeVue(cible) then
				humanoid:MoveTo(cible.HumanoidRootPart.Position)
			else
				suivreChemin(cible.HumanoidRootPart.Position)
			end
		end
	elseif dernierePosition then
		changerEtat("Recherche")
		rechercher()
	else
		changerEtat("Patrouille")
		patrouiller()
	end

	-- Où l'ennemi marche en ce moment (le dernier MoveTo)
	ajouterMarqueur(humanoid.WalkToPoint, Color3.fromRGB(255, 60, 60), 1.2)

	task.wait(INTERVALLE)
end

effacerMarqueurs()
