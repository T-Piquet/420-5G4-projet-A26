+++
title = "Notes de cours"
weight = 2
+++

## Introduction

Roblox est une plateforme où on peut jouer à des jeux créés par la communauté. Dans Roblox, on appelle ces jeux des *expériences*. Ça peut être aussi simple qu'un parcours d'obstacles, de simulation, de tycoon ou aussi complexe qu'un jeu de rôle (RPG). Pour donner une idée de la taille de la plateforme, Roblox comptait en moyenne 111,8 millions d'utilisateurs actifs par jour au deuxième trimestre de 2025. [Rapport officiel de Roblox](https://about.roblox.com/newsroom/2025/09/roblox-annual-economic-impact-report)

Roblox Studio, c'est l'application gratuite qu'on utilise pour créer ces expériences. On peut monter une scène en 3D, ajouter une interface et écrire des scripts en Luau, un langage qui vient directement de Lua. Par exemple, si je veux faire un parcours d'obstacles, je peux placer mes plateformes dans l'éditeur, puis ajouter un script pour garder en mémoire le dernier point de contrôle atteint par le joueur. Je peux ensuite tester mon jeu dans Studio et le publier sur Roblox. [Documentation de Roblox Studio](https://create.roblox.com/docs/studio) · [Documentation sur les scripts](https://create.roblox.com/docs/scripting)

![Interface de Roblox Studio : Toolbox à gauche, vue 3D au centre, Explorer et Properties à droite, Output en bas](../images/studio-interface.png)

Ça fait quelques années que j'utilise Studio pour faire des jeux, et j'ai vu l'outil évoluer avec le temps. Un des changements qui m'intéresse, c'est l'arrivée d'outils comme le serveur MCP de Roblox, qui peut aider à préparer un plan avant de modifier un projet. Dans ces notes, je vais expliquer comment les objets d'un jeu sont organisés, comment on leur donne un comportement avec Luau et comment le client et le serveur travaillent ensemble quand plusieurs joueurs rejoignent la même partie. [Présentation de Roblox Assistant](https://about.roblox.com/newsroom/2026/04/roblox-studio-going-agentic)

## Architecture de Roblox Studio

Dans Roblox Studio, tous les objets d'un jeu sont organisés dans une structure qu'on appelle le *data model*. Une pièce (plateforme), un script, un dossier ou même un bouton dans un menu, ce sont tous des objets que Roblox appelle des instances. Chaque instance a une classe qui détermine les propriétés qu'elle peut avoir. Par exemple, une `Part` a une taille, une couleur et une position. On peut aussi activer sa propriété `Anchored` pour qu'elle reste en place quand on lance le jeu. [Documentation sur le data model](https://create.roblox.com/docs/projects/data-model)

Dans la fenêtre **Explorer**, on voit comment ces objets sont placés les uns dans les autres. Si je reprends mon exemple de parcours d'obstacles, je peux mettre mes points de contrôle dans un dossier nommé `Checkpoints`, lui-même dans `Workspace`. Le dossier est le parent des points de contrôle et chaque point de contrôle est un de ses enfants. Quand je sélectionne une plateforme dans **Explorer**, je peux aller dans **Properties** pour changer ses propriétés. Si je veux rendre mon premier point de contrôle plus facile à repérer, je peux par exemple lui donner un nom et une couleur différente directement dans cette fenêtre. [Explorer](https://create.roblox.com/docs/studio/explorer) · [Properties](https://create.roblox.com/docs/studio/properties)

![Fenêtre Explorer : les services du data model](../images/explorer.png)

![Fenêtre Properties d'une SpawnLocation sélectionnée](../images/properties.png)

Quand j'ajoute un objet, il faut aussi savoir dans quel service le placer. Voici ceux que j'utiliserais pour organiser le parcours. [Documentation sur les services du data model](https://create.roblox.com/docs/projects/data-model)

| Service | Ce que j'y mettrais dans mon parcours |
|---|---|
| `Workspace` | Les plateformes, les obstacles et les points de contrôle présents dans le monde 3D. |
| `ReplicatedStorage` | Les objets que le serveur et les clients doivent pouvoir retrouver, comme un `RemoteEvent` utilisé pour annoncer la fin du parcours. |
| `ServerScriptService` | Le script qui vérifie si le joueur a atteint un point de contrôle. Il s'exécute sur le serveur. |
| `ServerStorage` | Un modèle d'obstacle gardé sur le serveur jusqu'au moment où le jeu en a besoin. Le serveur peut alors en placer une copie dans `Workspace`. |
| `StarterGui` | L'interface de départ, par exemple un compteur de points de contrôle. Son contenu est copié dans le `PlayerGui` de chaque joueur. |

Le choix du service change donc ce qui arrive à l'objet quand le jeu démarre. Par exemple, si je mets un obstacle dans `ServerStorage`, il reste en réserve. Si je veux que les joueurs le voient dans le parcours, je peux le placer dans `Workspace`. La prochaine section montre comment on peut utiliser Luau pour agir sur ces objets.

## Le langage Luau

Pour donner un comportement aux objets du parcours, j'utilise Luau. C'est un langage dérivé de Lua 5.1. Dans Studio, Luau me donne la syntaxe pour écrire mon code, et Roblox me donne les objets et les fonctions qui me permettent d'agir sur le jeu. Par exemple, `local` et `function` font partie du langage, tandis que `Part` et son événement `Touched` viennent de Roblox. [Documentation sur les scripts](https://create.roblox.com/docs/scripting) · [Dépôt de Luau](https://github.com/luau-lang/luau)

Je déclare mes variables avec `local` pour les garder dans le bloc où je les utilise. Je peux aussi regrouper des valeurs dans une *table*. Dans l'exemple qui suit, j'utilise une table pour ranger deux couleurs sous les noms `inactive` et `active`. Luau a un typage graduel. Je peux laisser le langage déduire le type d'une variable d'après sa valeur ou l'indiquer moi-même. Avec `--!strict`, Studio applique une vérification plus stricte des types. Par exemple, si ma fonction attend un `Color3` et que je lui passe le texte `"vert"`, Studio peut me signaler l'erreur avant que je lance le jeu. [Documentation sur les types en Luau](https://luau.org/types)

Pour essayer, je mets un `Script` directement dans une `Part` ancrée dans `Workspace`. Le script utilise `script.Parent` pour retrouver cette plateforme. Quand un objet la touche, sa couleur passe au vert pendant une seconde. [Documentation sur les événements](https://create.roblox.com/docs/scripting/events)

```lua
--!strict
local platform = script.Parent
if not platform:IsA("BasePart") then
    return
end

local colors = {
    inactive = Color3.fromRGB(120, 120, 120),
    active = Color3.fromRGB(40, 200, 80),
}
local isActive = false

local function setColor(part: BasePart, color: Color3)
    part.Color = color
end

setColor(platform, colors.inactive)

platform.Touched:Connect(function()
    if isActive then
        return
    end

    isActive = true
    setColor(platform, colors.active)
    task.wait(1)
    setColor(platform, colors.inactive)
    isActive = false
end)
```

Le `:Connect()` relie la fonction à l'événement `Touched`. Le contact peut déclencher l'événement plusieurs fois, par exemple si les deux pieds du personnage touchent la plateforme. La variable `isActive` évite de repartir une deuxième fois pendant que la plateforme est déjà verte. J'utilise `task.wait(1)` pour mettre cette fonction en pause environ une seconde. C'est la version à utiliser à la place de l'ancien `wait()`. [Documentation de la bibliothèque task](https://create.roblox.com/docs/reference/engine/libraries/task)

![Éditeur de script de Roblox Studio avec un Script Luau dans ServerScriptService](../images/script-luau.png)

## Modèle client-serveur

Quand deux joueurs rejoignent le même parcours, chacun joue sur son propre **client**. Le client affiche le monde et l'interface du joueur, puis capte ses actions, comme un clic ou un saut. Le **serveur** est responsable de l'état du jeu. Par exemple, si le serveur ouvre la porte à la fin du parcours, Roblox transmet ce changement aux clients pour que les joueurs puissent voir la porte s'ouvrir. C'est ce qu'on appelle la *réplication*. En général, un changement fait seulement sur un client n'est pas transmis au serveur. Il y a des exceptions, par exemple certains mouvements liés à la physique d'un personnage quand son client en gère la simulation. [Documentation sur le modèle client-serveur](https://create.roblox.com/docs/projects/client-server) · [Guide pour les développeurs](https://create.roblox.com/docs/onboarding/developers)

### Où le code s'exécute

- Un `Script` placé dans `ServerScriptService` s'exécute sur le serveur avec les réglages par défaut. C'est là que je mets la logique qui décide si un achat est accepté. La propriété `RunContext` permet aussi de configurer certains `Script` pour qu'ils roulent côté client.
- Un `LocalScript` roule sur le client. Je peux en mettre un dans l'interface de ma boutique pour détecter quand le joueur clique sur « Acheter » et afficher le résultat.
- Un `ModuleScript` contient du code réutilisable. Il s'exécute quand un script le charge avec `require()`, du côté où l'appel est fait. Si le serveur et le client chargent le même module placé dans `ReplicatedStorage`, chacun l'exécute de son côté et garde ses propres variables.

[Documentation - types de scripts](https://create.roblox.com/docs/scripting/locations)

### Exemple de la boutique

Disons que je veux vendre un objet dans mon jeu. Quand le joueur clique sur *Acheter*, son `LocalScript` peut utiliser un `RemoteEvent` dans `ReplicatedStorage` pour envoyer au serveur l'identifiant de l'objet choisi. Le `RemoteEvent` laisse le script continuer tout de suite après l'envoi, car c'est asynchrone. Si le client doit attendre qu'une valeur lui soit retournée, comme pour demander le prix actuel d'un objet (s'il a changé), il peut utiliser une `RemoteFunction`. Par contre, c'est synchrone. [Documentation sur les RemoteEvents et RemoteFunctions](https://create.roblox.com/docs/scripting/events/remote)

![RemoteEvent et RemoteFunction dans ReplicatedStorage, Script côté serveur et LocalScript côté client](../images/client-serveur.png)

Pour l'achat, c'est le serveur qui vérifie que l'objet existe et que le joueur a assez d'argent. Il va chercher le prix dans son propre catalogue (table ou datastore), puis il déduit le montant et donne l'objet si tout est correct. Le prix, le solde et le résultat de l'achat sont décidés par le serveur. Le client peut ensuite afficher un message de confirmation ou indiquer que le joueur n'a pas assez d'argent. [Guide pour les développeurs](https://create.roblox.com/docs/onboarding/developers)

Pour voir les deux côtés en action, je peux lancer un test avec **Play** dans Studio. Même si je teste seul, Studio lance une simulation du client et une du serveur sur mon ordi. Je peux passer de la vue **Client** à la vue **Server** pour voir les objets de chaque côté. Par exemple, je peux vérifier que le bouton de la boutique apparaît dans le `PlayerGui` du client. Je peux également vérifier que l'achat a été validé par le script qui se trouve dans `ServerScriptService` du côté serveur. [Documentation sur les modes de test](https://create.roblox.com/docs/studio/testing-modes)

![Test en mode Play : onglets Client et Server, la SpawnLocation devient verte quand le joueur la touche](../images/test-client-serveur.png)

## Physique, rendu et publication

Roblox Studio a déjà un moteur physique qui s'occupe de la gravité, des collisions et des contraintes entre les objets. Si je place une `Part` dans les airs et que je lance le jeu, elle va tomber si elle n'est pas ancrée. Je dois donc activer `Anchored` sur mes plateformes pour qu'elles restent en place. Comme dans l'exercice 3 du laboratoire, je peux désactiver `CanCollide` pour que le joueur tombe à travers une plateforme. Le moteur peut aussi confier à un client le calcul de la physique de certaines pièces, ce qu'on appelle le *network ownership*. [Physique](https://create.roblox.com/docs/physics) · [Network ownership](https://create.roblox.com/docs/physics/network-ownership)

Pour ce qui est du rendu, je peux changer l'apparence de mon parcours avec le service `Lighting`, qui permet entre autres de modifier l'éclairage et le ciel. Je peux aussi changer le matériau de mes plateformes, par exemple mettre du métal ou du néon. Le même jeu peut fonctionner sur PC, mobile, console et VR selon les appareils pris en charge. Je peux lancer des tests d'émulation sur d'autres appareils, comme les téléphones, pour voir comment les interfaces s'affichent sur un écran différent. Roblox adapte la qualité graphique en fonction de l'appareil et des réglages du joueur. Pour une grosse carte, je peux utiliser `StreamingEnabled` pour charger progressivement les objets autour du joueur au lieu de charger toute la carte d'un coup. [Lighting](https://create.roblox.com/docs/environment/lighting) · [Streaming](https://create.roblox.com/docs/workspace/streaming)

Une fois que j'ai terminé mon parcours, je peux le publier directement à partir de Studio avec **File → Publish to Roblox**, puis le rendre public. Roblox s'occupe de l'hébergement des serveurs sans que j'aie à en louer un. La seule contrainte pour la distribution, c'est que mon jeu reste sur Roblox. Je ne peux pas l'exporter pour le vendre sur Steam. Du au derniere restrictions de roblox récemment, les jeux sont bloqué par défaut a 16+. Il faudra payer une somme pour pouvoir le débloquer a toute les ages ou faire jouer au plus 100 joueur qui sont des véritables joueurs et non des faux joueurs (bots) dans le jeu. [Publier une expérience](https://create.roblox.com/docs/production/publishing/publish-experiences-and-places)

## Comparaison avec Unity et Unreal Engine

J'ai comparé Roblox Studio à deux autres moteurs de jeu, Unity et Unreal Engine. Les trois permettent de créer des jeux en 3D, mais la façon de développer et de distribuer un jeu change selon le moteur.

| Critère | Roblox Studio | Unity | Unreal Engine |
|---|---|---|---|
| Langage | Luau | C# | C++ et Blueprints |
| Courbe d'apprentissage | Assez rapide pour un premier jeu multijoueur | Il faut apprendre à configurer les composants et les outils du projet | Beaucoup d'outils à apprendre, surtout pour des projets complexes |
| Multijoueur | Réplication et hébergement intégrés | Solutions réseau à configurer, comme Netcode | Réplication intégrée, hébergement à organiser |
| Publication | Sur Roblox | Export vers différentes plateformes | Export vers différentes plateformes |
| Plateformes cibles | Appareils compatibles avec Roblox | PC, mobile, Web et consoles selon la licence | PC, mobile et consoles selon les plateformes prises en charge |
| Monétisation | Robux et conversion avec DevEx sous certaines conditions | Vente du jeu, achats intégrés, abonnement Unity selon les revenus | Vente du jeu, achats intégrés, redevances selon les revenus et la licence |

Pour reprendre l'exemple du bloc de ma veille technologique, dans Roblox Studio, je peux créer une `Part` dans les airs et décocher `Anchored`. Elle va tomber quand je lance le jeu. Dans Unity, il faut ajouter un composant `Rigidbody` à un cube, alors que dans Unreal il faut activer la simulation physique sur son composant. C'est un exemple où Studio demande moins de configuration. Pour des projets plus complexes, les trois moteurs ont leurs avantages et le choix dépend beaucoup de ce qu'on veut faire. [Roblox pour les développeurs Unity](https://create.roblox.com/docs/unity) · [Roblox pour les développeurs Unreal](https://create.roblox.com/docs/unreal)

Pour ce qui est de la monétisation, un développeur Roblox peut vendre des objets ou des avantages dans son jeu avec des Robux, puis convertir ses Robux admissibles en argent avec le programme DevEx. Avec Unity et Unreal, on peut aussi vendre le jeu directement sur des magasins comme Steam, en tenant compte des licences des moteurs et des conditions du magasin. [Earning on Roblox](https://create.roblox.com/docs/production/earning-on-roblox) · [Licences Unity](https://unity.com/products) · [Licence Unreal Engine](https://www.unrealengine.com/license)

## Cas d'utilisation

Si je veux faire un premier jeu multijoueur, par exemple un parcours d'obstacles, un tycoon ou un petit jeu de survie entre amis, Roblox Studio est un bon choix. Je peux me concentrer sur les mécaniques du jeu et les tester rapidement avec des amis grâce au système client-serveur intégré. C'est aussi pratique pour faire un prototype, parce que je peux essayer une idée avec quelques blocs et scripts avant de passer du temps à créer les modèles et les interfaces.

Roblox peut aussi être intéressant si je veux rejoindre un public jeune. Par contre, si mon objectif est de vendre mon jeu sur Steam ou de le distribuer comme une application indépendante, je choisirais plutôt Unity ou Unreal. Pour un jeu qui demande des graphismes très réalistes et beaucoup de contrôle sur le rendu, Unreal Engine 5 serait aussi un meilleur choix. [Roblox Studio](https://create.roblox.com/docs/studio) · [Roblox pour les développeurs Unreal](https://create.roblox.com/docs/unreal)

## Conclusion

Roblox Studio permet de créer un jeu multijoueur en utilisant les outils disponibles dans le moteur. On a vu comment le data model organise les objets et comment Luau permet de les modifier pendant une partie. Il faut bien évidemment bien comprendre la séparation entre le client et le serveur pour que le jeu fonctionne correctement. Avec les exercices du laboratoire, on va pouvoir mettre des concepts en pratique en créant nos premiers objets et scripts.

## Sources

- [Data model](https://create.roblox.com/docs/projects/data-model)
- [Client-server runtime](https://create.roblox.com/docs/projects/client-server)
- [Onboarding for developers](https://create.roblox.com/docs/onboarding/developers)
- [Roblox for Unity developers](https://create.roblox.com/docs/unity)
- [Roblox for Unreal developers](https://create.roblox.com/docs/unreal)
- [Luau](https://luau.org/)
- [dépôt GitHub](https://github.com/luau-lang/luau)
- [Earning on Roblox](https://create.roblox.com/docs/production/earning-on-roblox)
- [Annonce hausse DevEx de 42 %](https://about.roblox.com/newsroom/2026/04/roblox-fuels-high-fidelity-games-over-18-players-increases-qualifying-devex-rate-42)
- [Connect to the Roblox Studio MCP server](https://create.roblox.com/docs/studio/mcp)
- [Roblox Studio going agentic](https://about.roblox.com/newsroom/2026/04/roblox-studio-going-agentic)
- [Unity](https://docs.unity3d.com/)
- [Unreal Engine](https://dev.epicgames.com/documentation/en-us/unreal-engine)
- [Rapport officiel de Roblox](https://about.roblox.com/newsroom/2025/09/roblox-annual-economic-impact-report)
- [Documentation de Roblox Studio](https://create.roblox.com/docs/studio)
- [Documentation sur les scripts](https://create.roblox.com/docs/scripting)
- [Explorer](https://create.roblox.com/docs/studio/explorer)
- [Properties](https://create.roblox.com/docs/studio/properties)
- [Documentation sur les types en Luau](https://luau.org/types)
- [Documentation sur les événements](https://create.roblox.com/docs/scripting/events)
- [Documentation de la bibliothèque task](https://create.roblox.com/docs/reference/engine/libraries/task)
- [Documentation - types de scripts](https://create.roblox.com/docs/scripting/locations)
- [Documentation sur les RemoteEvents et RemoteFunctions](https://create.roblox.com/docs/scripting/events/remote)
- [Documentation sur les modes de test](https://create.roblox.com/docs/studio/testing-modes)
- [Physique](https://create.roblox.com/docs/physics)
- [Network ownership](https://create.roblox.com/docs/physics/network-ownership)
- [Lighting](https://create.roblox.com/docs/environment/lighting)
- [Streaming](https://create.roblox.com/docs/workspace/streaming)
- [Publier une expérience](https://create.roblox.com/docs/production/publishing/publish-games-and-places)
- [Roblox Kids et Select](https://create.roblox.com/docs/production/publishing/kids-and-select)
- [Licences Unity](https://unity.com/products)
- [Licence Unreal Engine](https://www.unrealengine.com/license)
