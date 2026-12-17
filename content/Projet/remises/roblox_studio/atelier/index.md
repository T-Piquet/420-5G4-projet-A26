+++
title = "Atelier"
weight = 3
+++

> [!info]
> Vous créez un petit **jeu de tir à la première personne** (FPS) dans Roblox Studio. L'arme est fournie par Roblox; vous programmez un **ennemi contrôlé par une IA** qui fait sa ronde, vous repère, vous poursuit, vous attaque et vous cherche quand vous vous cachez. Vous ajoutez ensuite un **menu de difficulté**.
>
> **Durée estimée :** de 2 h 30 à 3 h. **Préalable :** les [notes de cours](../notes_de_cours/), surtout Luau, les scripts et le modèle client-serveur.

![L'ennemi a repéré le joueur : un point d'exclamation apparaît au-dessus de sa tête](images/10_ennemi_alerte.jpg)

## Objectifs

- Repérer ce qui s'exécute sur le client et sur le serveur dans un gabarit officiel.
- Programmer une IA sous forme de **machine à états** (patrouille, poursuite, attaque, recherche).
- Donner des « sens » à l'ennemi : **champ de vision** (produit scalaire), **ligne de vue** (raycasting) et ouïe.
- Contourner les obstacles avec le **PathfindingService**.
- Faire communiquer le client et le serveur avec un **RemoteEvent**, en validant ce que le client envoie.

Le gabarit de Roblox fournit les armes, l'arène et la caméra. Nous vous fournissons le **code de départ** de l'IA : vous le collez dans Studio à la fin de la partie 2. Ensuite, chaque exercice vous demande de compléter une ou deux fonctions marquées `-- À COMPLÉTER`. Le [corrigé](#corrige) de chaque partie et le projet terminé sont à la fin de la page.

| Partie | Contenu | Durée |
|---|---|---|
| 0 | Installer Roblox Studio | 10 min |
| 1 | Découvrir le gabarit *FPS System* | 15 min |
| 2 | Préparer la scène et coller le code de départ | 20 min |
| 3 | La machine à états et le joueur le plus proche | 15 min |
| 4 | Voir et entendre | 20 min |
| 5 | Contourner les obstacles | 20 min |
| 6 | Attaquer | 10 min |
| 7 | Patrouiller et chercher | 20 min |
| 8 | Réapparaître | 10 min |
| 9 | Menu de difficulté (client-serveur) | 20 min |

---

## Partie 0 – Installation

Roblox Studio fonctionne seulement sous **Windows** et **macOS**, et il a besoin d'Internet pour démarrer. Il n'y a pas de version Linux, donc pas de Dockerfile : vous travaillez directement sur votre poste.

1. Créez un compte gratuit sur [roblox.com](https://www.roblox.com/) si vous n'en avez pas.
2. Installez Studio en suivant la page [Roblox Studio setup](https://create.roblox.com/docs/studio/setup), puis connectez-vous.
3. Ouvrez la fenêtre **Output** (**Window > Output**) : vos `print` et vos erreurs y apparaîtront.

> [!note]
> Les captures viennent de Studio en anglais (décembre 2026). Les noms des boutons peuvent varier selon votre langue ou votre version.

---

## Partie 1 – Le gabarit *FPS System*

### Exercice 1.1 – Créer le projet

1. Sur la page d'accueil de Studio, cliquez sur **Templates**, puis sur **FPS System**.
2. Testez avec **F5** : touches **1** et **2** pour changer d'arme, clic gauche pour tirer sur les cibles. Arrêtez avec **Shift + F5**.

![Le gabarit FPS System dans la liste des gabarits de Studio](images/01_gabarit_fps_system.jpg)

### Exercice 1.2 – Lire le code d'un autre

Dans l'**Explorer**, repérez :

| Emplacement | Contenu |
|---|---|
| `StarterPack` | Les armes `AutoBlaster` et `Blaster`. Leurs réglages (dégâts, chargeur) sont des **attributs**, dans **Properties**. |
| `ReplicatedStorage > Blaster` | Les modules de l'arme, surtout utilisés par le client. |
| `ServerScriptService > Blaster` | Le script serveur qui **valide** chaque tir et applique les dégâts. |
| `Workspace > Targets` | Les cibles : des modèles qui contiennent un `Humanoid`. |

Ouvrez `ServerScriptService > Blaster > Scripts > Blaster` et `ReplicatedStorage > Blaster > Utility > canPlayerDamageHumanoid`, puis répondez :

**a)** Qui applique les dégâts, le client ou le serveur? Pourquoi?
**b)** Que se passe-t-il si on tire sur un `Humanoid` qui n'appartient à aucun joueur?

[→ Corrigé de la partie 1](#corrige-1)

---

## Partie 2 – Préparer la scène

### Exercice 2.1 – L'ennemi

1. Onglet **Home > Character**, gardez **R15** et cliquez sur **Block Avatar (2012)**. Un modèle `Rig` apparaît.
2. Renommez-le **`Ennemi`**. Dans **Origin**, mettez **Position** = `0, 0.1, -35` et **Orientation** = `0, 180, 0`.
3. Dans `Ennemi > Body Colors`, mettez le torse et les bras en rouge.
4. Vérifiez que `HumanoidRootPart` n'est **pas** ancrée (**Anchored** décoché), sinon l'ennemi ne pourra pas bouger.

![La fenêtre Generate Rig, ouverte avec le bouton Character](images/02_generer_rig.jpg)

> [!warning]
> Prenez un avatar **sans accessoires**. L'arme cherche le `Humanoid` dans le parent de la partie touchée : un tir dans un chapeau ne fait aucun dégât.

### Exercice 2.2 – Un mur et des points de patrouille

1. Insérez une **Part** nommée `Mur` : **Size** = `30, 10, 2`, **Position** = `0, 5, -20`, **Anchored** coché.
2. Dans le `Workspace`, insérez un **Folder** nommé **`Patrouille`**. Ajoutez-y une **Part** `Point1` : **Size** = `2, 0.2, 2`, **Anchored** coché, **CanCollide**, **CanQuery** et **CanTouch** décochés, **Material** = `Neon`, couleur jaune. Dupliquez-la (**Ctrl + D**) pour obtenir quatre points :

| Nom | Position |
|---|---|
| `Point1` | `-17, 0.1, -35` |
| `Point2` | `-17, 0.1, -8` |
| `Point3` | `17, 0.1, -8` |
| `Point4` | `17, 0.1, -35` |

**CanQuery** décoché : les rayons de la partie 4 ignoreront les points.

**Vérification :** lancez le jeu et tirez sur l'ennemi (placez-le temporairement devant le mur). Il perd de la vie, puis tombe en morceaux.

![L'ennemi placé dans l'arène, devant le mur](images/03_ennemi_place.jpg)

### Exercice 2.3 – Coller le code de départ

Nous vous fournissons le code de départ de l'IA. Il est complet et déjà dans le bon ordre; vous compléterez une ou deux fonctions à chaque partie.

1. Dans `ReplicatedStorage`, insérez un **ModuleScript** nommé **`Difficulte`** et remplacez son contenu par le code ci-dessous. Il contient les réglages des trois niveaux de difficulté. L'IA les utilise dès maintenant, en mode **Normal**; vous ajouterez le menu à la partie 9.

{{% expand title="Code du module Difficulte (à copier)" %}}
```lua
-- ModuleScript « Difficulte » placé dans ReplicatedStorage
-- Il est partagé : le serveur (IA, validation) et le client (interface) l'utilisent.

local Difficulte = {}

-- L'ordre d'affichage des boutons (un dictionnaire n'a pas d'ordre)
Difficulte.ORDRE = { "Facile", "Normal", "Difficile" }

Difficulte.NIVEAUX = {
	Facile = {
		vitesse = 10, -- WalkSpeed de l'ennemi (le joueur marche à 20)
		degats = 5, -- points de vie retirés par coup
		delaiAttaque = 1.5, -- secondes entre deux coups
		porteeVision = 50, -- distance de vision, en studs
		angleVision = 90, -- largeur du champ de vision, en degrés
		couleur = Color3.fromRGB(70, 170, 80),
	},
	Normal = {
		vitesse = 14,
		degats = 10,
		delaiAttaque = 1,
		porteeVision = 80,
		angleVision = 120,
		couleur = Color3.fromRGB(220, 160, 40),
	},
	Difficile = {
		vitesse = 18,
		degats = 20,
		delaiAttaque = 0.7,
		porteeVision = 120,
		angleVision = 180,
		couleur = Color3.fromRGB(200, 55, 55),
	},
}

return Difficulte
```
{{% /expand %}}

2. Insérez un **Script** (pas un `LocalScript`) nommé **`IA`** directement dans le modèle `Ennemi`, et remplacez son contenu par le code de départ ci-dessous (aussi dans le fichier [IA_depart.luau](code/IA_depart.luau)). Un `Script` placé dans le `Workspace` s'exécute sur le serveur.

{{% expand title="Code de départ du script IA (à copier)" %}}
```lua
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
```
{{% /expand %}}

Prenez quelques minutes pour parcourir le script :

- **Fourni :** l'indicateur au-dessus de la tête (`changerEtat`), la lecture de la difficulté (`lireReglages`), les billes de débogage, la réaction aux tirs et la **boucle principale**, à la fin.
- **À compléter :** les fonctions marquées `-- À COMPLÉTER (partie X)`. Les étapes sont écrites en commentaire dans chacune. En attendant, elles ne font rien de dangereux : vous pouvez lancer le jeu après chaque exercice.

**Vérification :** lancez le jeu (**F5**). Output affiche `Ennemi : Patrouille`, sans erreur rouge. L'ennemi reste immobile : c'est normal, il ne sait encore rien faire.

---

## Partie 3 – La machine à états et le joueur le plus proche

L'IA est une **boucle** qui recommence toutes les 0,1 s : elle **perçoit**, **décide**, puis **agit**. La décision dépend de son **état** : c'est une **machine à états finis**. La boucle à la fin du script `IA` réalise ce diagramme :

```mermaid
stateDiagram-v2
    [*] --> Patrouille
    Patrouille --> Poursuite : voit ou entend un joueur
    Patrouille --> Recherche : est touché par un tir
    Poursuite --> Attaque : le joueur est assez proche
    Attaque --> Poursuite : le joueur s'éloigne
    Poursuite --> Recherche : perd le joueur
    Recherche --> Poursuite : retrouve le joueur
    Recherche --> Patrouille : abandonne après 8 s
    Attaque --> Patrouille : le joueur est éliminé
```

### Exercice 3.1 – Lire la boucle

Lisez la boucle `while` à la fin du script, puis répondez :

**a)** Que fait l'ennemi s'il perçoit un joueur à 3 studs? Et à 20 studs?
**b)** Que fait-il s'il ne perçoit personne, mais se souvient d'une position (`dernierePosition`)?
**c)** Pourquoi la boucle se termine-t-elle par `task.wait(INTERVALLE)`?

### Exercice 3.2 – Trouver le joueur le plus proche

Complétez la fonction `percevoir` en suivant les étapes en commentaire. Pour l'instant, l'ennemi perçoit tout joueur vivant à moins de `porteeVision` studs (80 en mode Normal), même à travers les murs.

**Vérification :** approchez-vous de l'ennemi, même derrière le mur : un `!` apparaît au-dessus de sa tête et Output affiche `Ennemi : Poursuite`. Il ne bouge pas encore.
**Question :** pourquoi vérifier que `joueur.Character` n'est pas `nil`?

[→ Corrigé de la partie 3](#corrige-3)

---

## Partie 4 – Voir et entendre

L'ennemi **voit** un joueur s'il est assez proche, **devant** lui (champ de vision) et **sans obstacle** entre eux (ligne de vue). Il **entend** un joueur à moins de `PORTEE_OUIE` (12 studs), même dans son dos. Il le **perçoit** s'il le voit **ou** l'entend.

**La ligne de vue.** `workspace:Raycast(origine, direction, parametres)` lance un rayon et retourne la première partie touchée. La longueur de `direction` est la longueur du rayon. Les `parametresRayon` du script font ignorer au rayon le corps de l'ennemi.

**Le champ de vision.** Le **produit scalaire** de deux vecteurs de longueur 1 vaut le **cosinus** de l'angle entre eux : 1 droit devant, 0 sur le côté, -1 derrière. Avec un champ de 120°, le joueur est visible si le produit scalaire entre le regard de l'ennemi (`racine.CFrame.LookVector`) et la direction vers le joueur est ≥ cos(60°) = 0,5.

### Exercice 4.1 – Deux nouveaux sens

Complétez `aLigneDeVue` et `estDansChampDeVision`, puis modifiez la dernière étape de `percevoir` : gardez le joueur s'il est **vu ou entendu**.

**Vérification :**
- Au point d'apparition, rien : le mur vous cache.
- Devant l'ennemi : `!`, et il marche droit vers vous.
- Dans son dos, à plus de 12 studs : rien. À moins de 12 studs : `!`, il vous entend.
- Caché derrière le mur, à moins de 12 studs : `!`, mais il reste bloqué. Il apprendra à contourner le mur à la partie 5.

[→ Corrigé de la partie 4](#corrige-4)

---

## Partie 5 – Contourner les obstacles

`humanoid:MoveTo(position)` fait marcher l'ennemi en ligne droite, donc dans le mur. Le **PathfindingService** calcule plutôt un chemin qui contourne les obstacles : une liste de **points de passage** (*waypoints*). Comme le joueur bouge sans arrêt, on recalcule le chemin à chaque décision et on avance seulement vers le **deuxième** point (le premier est la position actuelle).

> [!note]
> En haut du script, `racine:SetNetworkOwner(nil)` garde la physique de l'ennemi sur le serveur. Sinon, Roblox peut la confier au client du joueur le plus proche : le mouvement serait moins fluide, et un tricheur pourrait déplacer l'ennemi.

### Exercice 5.1 – Suivre un chemin

Complétez `suivreChemin` en suivant les étapes en commentaire.

**Vérification :** cachez-vous derrière le mur, à moins de 12 studs : l'ennemi vous entend et contourne le mur.

### Exercice 5.2 – Voir où va l'ennemi

À chaque décision, l'ennemi choisit **une seule destination** et appelle `MoveTo`. Le `Humanoid` marche ensuite tout seul vers ce point jusqu'à la décision suivante, 0,1 s plus tard. La destination actuelle est gardée dans `humanoid.WalkToPoint`.

| Situation | Où va l'ennemi |
|---|---|
| Il voit le joueur | droit vers le joueur |
| Un mur les sépare | vers le **2e point** du chemin calculé (`suivreChemin`) |
| Le calcul du chemin échoue | droit vers la destination (plan B) |
| Il ne perçoit personne | nulle part pour l'instant : la ronde arrive à la partie 7 |

Pour le **voir**, mettez `MONTRER_MOUVEMENT` à `true` en haut du script. Des billes lumineuses apparaissent : **bleues** pour les points du chemin (ajoutées par votre `suivreChemin`), **rouge** pour la destination actuelle (ajoutée par la boucle).

**Observez :** cachez-vous derrière le mur, à moins de 12 studs.

- Les billes bleues dessinent le chemin autour du mur, et la rouge est toujours sur la **2e** bille bleue.
- Quand vous bougez, tout le chemin change : il est recalculé 10 fois par seconde.
- Sortez de derrière le mur : le bleu disparaît et la bille rouge se colle à vous, car l'ennemi marche maintenant en ligne droite.

[→ Corrigé de la partie 5](#corrige-5)

---

## Partie 6 – Attaquer

L'ennemi frappe s'il est à `PORTEE_ATTAQUE` (5 studs) ou moins, mais pas plus d'une fois par `delaiAttaque`. Pas de `task.wait(1)` : toute l'IA serait gelée pendant une seconde. On mémorise plutôt le moment du dernier coup avec `time()` (secondes depuis le début de la partie) dans la variable `dernierCoup`.

Complétez `attaquer` (la ligne « PARTIE 7 » viendra plus tard).

**Vérification :** l'ennemi vous rejoint, le symbole devient `!!` et votre vie baisse de 10 par seconde.

[→ Corrigé de la partie 6](#corrige-6)

---

## Partie 7 – Patrouiller et chercher

Pour l'instant, l'ennemi reste planté sur place quand il ne voit personne, et il oublie le joueur dès qu'il le perd de vue. On lui donne une **ronde** et une **mémoire** : `dernierePosition` retient le dernier endroit où il a perçu un joueur, et la boucle passe à l'état `Recherche` tant que cette position existe.

### Exercice 7.1 – La ronde et la recherche

1. Complétez la fin de `patrouiller` : l'ennemi fait le tour des points jaunes du dossier `Patrouille`.
2. Complétez `rechercher` : il va voir la dernière position connue, fouille autour, puis abandonne après `DUREE_RECHERCHE` secondes.
3. Ajoutez la ligne « PARTIE 7 » dans `attaquer` : un joueur éliminé n'a pas besoin d'être cherché.

Le script fourni réagit déjà aux tirs : l'arme déclenche l'événement `Tagged` à chaque tir réussi, et l'ennemi mémorise alors la position du tireur.

**Vérification :** l'ennemi fait le tour des points jaunes. Montrez-vous (`!`), puis cachez-vous : `?`, il va voir où il vous a perçu, fouille autour et retourne patrouiller après 8 s. Tirez-lui dans le dos de loin : il se retourne et vient vers vous. Avec `MONTRER_MOUVEMENT` à `true`, la bille rouge montre chaque destination.

[→ Corrigé de la partie 7](#corrige-7)

---

## Partie 8 – Réapparaître

1. Glissez `Ennemi` dans **`ServerStorage`** (laissez `Patrouille` dans le `Workspace`).
2. Dans `ServerScriptService`, créez un **Script** `Reapparition` qui clone le modèle dans le `Workspace` et, quand son `Humanoid` meurt (événement `Died`), attend 3 s, détruit la copie et en fait apparaître une nouvelle.

**Question :** pourquoi le script `IA` ne s'exécute-t-il pas dans `ServerStorage`, mais s'exécute dans la copie?

[→ Corrigé de la partie 8](#corrige-8)

---

## Partie 9 – Menu de difficulté

Le menu s'affiche sur le **client**, mais l'ennemi vit sur le **serveur**. Le client **demande** donc le changement avec un `RemoteEvent`. Le serveur valide la demande, puis enregistre la difficulté dans un **attribut** de `ReplicatedStorage`, copié automatiquement chez tous les clients. L'IA lit déjà cet attribut à chaque décision : c'est la fonction `lireReglages`, fournie dans le code de départ.

![Le menu de difficulté, avec la difficulté actuelle affichée en haut de l'écran](images/09_menu_difficulte.jpg)

```mermaid
sequenceDiagram
    participant C as Client (menu)
    participant S as Serveur
    participant IA as Script IA
    C->>S: ChangerDifficulte:FireServer("Difficile")
    S->>S: vérifie la valeur, puis SetAttribute("Difficulte", "Difficile")
    S-->>C: l'attribut est copié : le menu affiche « Difficile »
    IA->>IA: lit l'attribut à chaque décision (lireReglages)
```

### Exercice 9.1 – Le serveur valide

Dans `ReplicatedStorage`, créez un **RemoteEvent** nommé `ChangerDifficulte`. Puis, dans `ServerScriptService`, créez un **Script** `GestionDifficulte` :

```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Difficulte = require(ReplicatedStorage:WaitForChild("Difficulte"))
local evenement = ReplicatedStorage:WaitForChild("ChangerDifficulte")

ReplicatedStorage:SetAttribute("Difficulte", "Normal")

evenement.OnServerEvent:Connect(function(joueur, niveau)
	-- À COMPLÉTER : si niveau n'est pas une chaîne (typeof) ou n'existe pas dans
	-- Difficulte.NIVEAUX, faites un warn et arrêtez. Sinon, changez l'attribut.
end)
```

**Question :** `OnServerEvent` reçoit toujours le joueur en premier paramètre. Pourquoi Roblox ne laisse-t-il pas le client dire qui il est?

### Exercice 9.2 – Le menu (client)

Dans `StarterPlayer > StarterPlayerScripts`, créez un **LocalScript** `InterfaceDifficulte` et collez-y le fichier [InterfaceDifficulte_depart.luau](code/InterfaceDifficulte_depart.luau). Sa partie 1 construit le menu; complétez les parties 2 à 4 : afficher la difficulté actuelle, envoyer le choix au serveur (`FireServer`), ouvrir et fermer le menu avec **M**.

> [!note]
> Le jeu est à la première personne : la souris est bloquée au centre. `Modal = true` sur les boutons la libère tant que le menu est visible.

**Vérification :** le menu s'ouvre au départ. En **Facile**, l'ennemi est lent et voit à 50 studs; en **Difficile**, il est presque aussi rapide que vous et voit sur 180°. Output affiche *« VotreNom a choisi la difficulté Difficile »*.

[→ Corrigé de la partie 9](#corrige-9)

À la fin, votre Explorer devrait ressembler à ceci :

![La structure finale dans l'Explorer](images/11_explorateur_complet.png)

---

## Défis (facultatifs)

- **Compter les éliminations :** l'arme déclenche aussi l'événement `Eliminated`. Affichez le nombre d'ennemis éliminés dans le tableau des joueurs (indice : un dossier nommé `leaderstats` dans le joueur). Corrigé : [Score.luau](code/Score.luau).
- **Animer l'ennemi :** il glisse sans bouger les jambes, car son script `Animate` est un `LocalScript`, qui ne s'exécute pas dans le `Workspace`. Collez cette ligne dans la barre de commande (**Window > Script > Command Bar**) pour le convertir en `Script` avec `RunContext = Client` :

```lua
local e = workspace:FindFirstChild("Ennemi") or game.ServerStorage.Ennemi local old = e.Animate local s = Instance.new("Script") s.Name = "Animate" s.RunContext = Enum.RunContext.Client s.Source = old.Source for _, c in old:GetChildren() do c.Parent = s end old:Destroy() s.Parent = e
```

- **Plusieurs ennemis**, un **curseur** de difficulté de 1 à 10, ou une difficulté que seul le premier joueur peut changer (vérifiée sur le serveur).

---

## Problèmes fréquents

| Symptôme | Solution |
|---|---|
| L'ennemi ne bouge pas, ou erreur avec `SetNetworkOwner`. | Décochez **Anchored** sur ses parties. Vérifiez que `IA` est un `Script`, pas un `LocalScript`. |
| *Infinite yield possible on ... WaitForChild("Patrouille")* ou *("Difficulte")* | Le dossier `Patrouille` doit être dans le `Workspace` et le module `Difficulte` dans `ReplicatedStorage`, avec ces noms exacts. |
| Erreur rouge juste après avoir complété une fonction. | Cliquez sur l'erreur dans Output pour voir la ligne. Souvent, il manque un `end` ou une parenthèse. |
| Les tirs ne lui font aucun dégât. | Utilisez un avatar sans accessoires (**Block Avatar**). |
| On ne peut pas cliquer sur les boutons du menu. | `Modal = true` sur les boutons; le `LocalScript` doit être dans `StarterPlayerScripts`. |
| Avertissement orange *ContentId ... failed* dans Output. | Il vient du gabarit, pas de votre code. Ignorez-le. |

---

## Corrigé {#corrige}

Chaque corrigé est caché : ouvrez seulement celui dont vous avez besoin.

### Partie 1 {#corrige-1}

{{% expand title="Corrigé 1.2" %}}
**a)** Le **serveur**. Le client envoie la liste des `Humanoid` touchés; le serveur refait ses vérifications (`validateTag` : distance, angle, mur) puis appelle `TakeDamage`. Un tricheur contrôle son client : s'il appliquait les dégâts lui-même, il pourrait toucher tout le monde, même à travers les murs.

**b)** `canPlayerDamageHumanoid` retourne `true` : les dégâts sont permis. C'est ce qui permettra à notre ennemi d'être touché **sans modifier le système d'armes**.
{{% /expand %}}

### Partie 3 {#corrige-3}

{{% expand title="Corrigé 3.1 et 3.2" %}}
**3.1 a)** À 3 studs (≤ `PORTEE_ATTAQUE`), il passe à l'état `Attaque` : il marche vers le joueur et appelle `attaquer`. À 20 studs, il passe à `Poursuite` : droit vers le joueur s'il le voit, sinon avec `suivreChemin`.
**b)** Il passe à `Recherche` et appelle `rechercher`.
**c)** Sans pause, la boucle tournerait sans arrêt et bloquerait le serveur (Roblox finit par arrêter le script). Dix décisions par seconde suffisent largement.

**3.2**
```lua
	for _, joueur in Players:GetPlayers() do
		local personnage = joueur.Character
		if personnage then
			local hum = personnage:FindFirstChildOfClass("Humanoid")
			local hrp = personnage:FindFirstChild("HumanoidRootPart")
			if hum and hrp and hum.Health > 0 then
				local distance = (hrp.Position - racine.Position).Magnitude
				if distance <= reglages.porteeVision and distance < distanceMin then
					distanceMin = distance
					cible = personnage
				end
			end
		end
	end
```
Pendant une réapparition, `joueur.Character` vaut `nil`. Sans la vérification, le script plante (*attempt to index nil*).
{{% /expand %}}

### Partie 4 {#corrige-4}

{{% expand title="Corrigé 4.1" %}}
```lua
local function aLigneDeVue(personnage)
	local origine = racine.Position
	local direction = personnage.HumanoidRootPart.Position - origine
	local resultat = workspace:Raycast(origine, direction, parametresRayon)
	return resultat ~= nil and resultat.Instance:IsDescendantOf(personnage)
end

local function estDansChampDeVision(position, angle)
	local versCible = (position - racine.Position).Unit
	local produit = racine.CFrame.LookVector:Dot(versCible)
	return produit >= math.cos(math.rad(angle / 2))
end
```
Dans `percevoir`, la dernière étape devient :
```lua
				local entend = distance <= PORTEE_OUIE
				local voit = distance <= reglages.porteeVision
					and estDansChampDeVision(hrp.Position, reglages.angleVision)
					and aLigneDeVue(personnage)
				if (voit or entend) and distance < distanceMin then
					distanceMin = distance
					cible = personnage
				end
```
On divise l'angle par 2 parce que le champ s'ouvre de chaque côté du regard. On teste la distance en premier : Luau arrête d'évaluer un `and` dès qu'une condition est fausse, ce qui évite de lancer un rayon inutile.
{{% /expand %}}

### Partie 5 {#corrige-5}

{{% expand title="Corrigé 5.1" %}}
```lua
local function suivreChemin(destination)
	local ok = pcall(function()
		chemin:ComputeAsync(racine.Position, destination)
	end)

	if not ok or chemin.Status ~= Enum.PathStatus.Success then
		humanoid:MoveTo(destination) -- plan B : ligne droite
		return
	end

	local points = chemin:GetWaypoints()
	for _, point in points do
		ajouterMarqueur(point.Position, Color3.fromRGB(0, 170, 255), 0.6)
	end
	local prochain = points[2] -- points[1] est la position actuelle de l'ennemi
	if prochain then
		if prochain.Action == Enum.PathWaypointAction.Jump then
			humanoid.Jump = true
		end
		humanoid:MoveTo(prochain.Position)
	end
end
```
Recalculer 10 fois par seconde convient pour quelques ennemis. Pour une destination fixe, la documentation de Roblox suit plutôt tous les points et recalcule seulement sur l'événement `Blocked`.
{{% /expand %}}

### Partie 6 {#corrige-6}

{{% expand title="Corrigé 6" %}}
```lua
local function attaquer(personnage, reglages)
	local maintenant = time()
	if maintenant - dernierCoup >= reglages.delaiAttaque then
		dernierCoup = maintenant
		personnage.Humanoid:TakeDamage(reglages.degats)
	end
end
```
C'est le serveur qui retire la vie : un script du joueur pourrait être modifié par un tricheur pour ne jamais en perdre.
{{% /expand %}}

### Partie 7 {#corrige-7}

{{% expand title="Corrigé 7.1" %}}
Fin de `patrouiller` :
```lua
	if distanceAuSol(point.Position) < 4 then
		indexPatrouille += 1 -- point atteint : on vise le suivant
	else
		suivreChemin(point.Position)
	end
```
`rechercher` :
```lua
local function rechercher()
	if finRecherche == nil then
		finRecherche = time() + DUREE_RECHERCHE
	end

	if time() > finRecherche then
		dernierePosition = nil -- rien trouvé : retour à la patrouille
		finRecherche = nil
	elseif distanceAuSol(dernierePosition) > 4 then
		suivreChemin(dernierePosition)
	elseif time() >= prochaineFouille then
		prochaineFouille = time() + 1
		local hasard = Vector3.new(math.random(-8, 8), 0, math.random(-8, 8))
		humanoid:MoveTo(dernierePosition + hasard)
	end
end
```
Dans `attaquer`, juste après `TakeDamage` :
```lua
		if personnage.Humanoid.Health <= 0 then
			dernierePosition = nil -- joueur éliminé : inutile de le chercher
		end
```
On trie les points parce que `GetChildren()` ne garantit pas l'ordre. Remarquez que chaque état a sa fonction : la boucle ne fait que **choisir** l'état, ce qui rend la machine facile à faire grandir.
{{% /expand %}}

### Partie 8 {#corrige-8}

{{% expand title="Corrigé 8" %}}
```lua
local modele = game:GetService("ServerStorage"):WaitForChild("Ennemi")

local function faireApparaitre()
	local ennemi = modele:Clone()
	ennemi.Parent = workspace
	ennemi:WaitForChild("Humanoid").Died:Connect(function()
		task.wait(3)
		ennemi:Destroy()
		faireApparaitre()
	end)
end

faireApparaitre()
```
Un `Script` s'exécute seulement dans le `Workspace` ou `ServerScriptService`. Chaque copie placée dans le `Workspace` démarre donc sa propre IA, avec sa propre mémoire.
{{% /expand %}}

### Partie 9 {#corrige-9}

{{% expand title="Corrigé 9" %}}
Serveur :
```lua
evenement.OnServerEvent:Connect(function(joueur, niveau)
	if typeof(niveau) ~= "string" or Difficulte.NIVEAUX[niveau] == nil then
		warn(joueur.Name .. " a envoyé une difficulté invalide :", niveau)
		return
	end
	ReplicatedStorage:SetAttribute("Difficulte", niveau)
	print(joueur.Name .. " a choisi la difficulté " .. niveau)
end)
```
Client (parties 2 à 4) :
```lua
local function afficherDifficulte()
	local actuel = ReplicatedStorage:GetAttribute("Difficulte") or "Normal"
	etiquette.Text = "Difficulté : " .. actuel .. "   [M]"
	for niveau, bouton in boutons do
		bouton.UIStroke.Enabled = (niveau == actuel)
	end
end
ReplicatedStorage:GetAttributeChangedSignal("Difficulte"):Connect(afficherDifficulte)
afficherDifficulte()

for niveau, bouton in boutons do
	bouton.Activated:Connect(function()
		evenement:FireServer(niveau)
		menu.Visible = false
	end)
end

UserInputService.InputBegan:Connect(function(entree, traiteParLeJeu)
	if not traiteParLeJeu and entree.KeyCode == Enum.KeyCode.M then
		menu.Visible = not menu.Visible
	end
end)
```
Un tricheur peut appeler `FireServer` avec n'importe quoi (`"Impossible"`, un nombre, une table) : le serveur doit vérifier. Et si le client pouvait dire qui il est, il pourrait se faire passer pour un autre joueur; c'est Roblox qui sait d'où vient le message. Remarquez aussi que le client ne change pas l'étiquette lui-même : il attend l'attribut du serveur. `or Difficulte.NIVEAUX.Normal`, dans `lireReglages`, couvre le tout début de la partie, avant que le serveur ait créé l'attribut.
{{% /expand %}}

### Le projet complet {#corrige-complet}

- **Le projet Studio terminé :** [AtelierFPS_corrige.rbxl](https://drive.google.com/file/d/1UdtdfEH2xz0EyXcbzra5k5RELUVCxW_Q/view?usp=sharing) (Google Drive). Téléchargez-le, puis double-cliquez dessus pour l'ouvrir dans Studio.
- **Les scripts :** [IA.luau](code/IA.luau) (dans `Ennemi`), [Reapparition.luau](code/Reapparition.luau) et [GestionDifficulte.luau](code/GestionDifficulte.luau) (dans `ServerScriptService`), [Difficulte.luau](code/Difficulte.luau) (dans `ReplicatedStorage`), [InterfaceDifficulte.luau](code/InterfaceDifficulte.luau) (dans `StarterPlayerScripts`) et [Score.luau](code/Score.luau).

Ces fichiers sont aussi dans le dépôt Git, dans `content/Projet/remises/roblox_studio/atelier/code/`.

---

## Références

- [Templates](https://create.roblox.com/docs/resources/templates) – Les gabarits *Laser Tag* et *FPS System*.
- [Rig Generator](https://create.roblox.com/docs/studio/rig-builder) – Insérer un personnage.
- [Raycasting](https://create.roblox.com/docs/workspace/raycasting) – `Raycast` et `RaycastParams`.
- [Character pathfinding](https://create.roblox.com/docs/characters/pathfinding) – `CreatePath`, `ComputeAsync` et points de passage.
- [Remote events and callbacks](https://create.roblox.com/docs/scripting/events/remote) – Communication client-serveur.
- [Humanoid](https://create.roblox.com/docs/reference/engine/classes/Humanoid) et [GuiButton](https://create.roblox.com/docs/reference/engine/classes/GuiButton) – Références de l'API.
- [Roblox Studio setup](https://create.roblox.com/docs/studio/setup) – Installation.
