+++
title = "NAS partie 3: Apps,VMs,Containers"
weight = 40
+++

## Cour Partie 3: Apps, VMs, Containers

Vous avez terminé l'installation, vous avez créé vos dossiers et envoyé vos fichiers. Vous avez bien créé un NAS.

Mais ce qui sépare les NAS d'avant et les NAS d'aujourd'hui, ce sont les applications et la création de VMs et de conteneurs rapide et efficace.

### 1. Les Applications
Pour commencer, dans TrueNAS ou dans HexOS, allez tout simplement dans l'onglet Apps.

TrueNAS : cliquez sur Add App et recherchez votre application voulue.

HexOS : parcourez les applications que HexOS vous offre. (Attention/Rappel : s'il manque une application dans HexOS qui existe dans TrueNAS, vous pouvez aller l'installer directement dans TrueNAS (ex. : Tailscale)).

Certaines applications vont vous demander des options ou des dépendances. Par exemple, une application de base de données va demander un dataset et des variables d'environnement, et une application de média va demander le chemin vers vos fichiers.

<!-- Image : onglet Apps de TrueNAS. -->
![](../imageNote/apps.png)
<!-- Image : catalogue d'applications de HexOS. -->
![](../imageNote/hexApps.png)

#### Suggestion d'application
Les applications que je vous suggère sont :

Le plus important : si vous voulez un moyen simple de vous connecter à votre serveur à distance, cette application est parfaite pour vous.

Tailscale : Tailscale est un service VPN qui fait la connexion comme si elle était locale et sans avoir besoin d'ouvrir les ports.

Ports : ligne de connexion du routeur. Normalement fermés aux appareils hors du réseau. Il faut les ouvrir manuellement, mais ceci ouvre une vulnérabilité au système.

Tailscale est extrêmement sécurisé, alors l'accès va être très utile.

Jellyfin : une application open-source qui laisse votre serveur être utilisé comme Netflix ou tout autre service de média (vidéo, audio, images, etc.).

<!-- Image : interface Tailscale (tailnet). -->
![](../imageNote/tailscale.png)

### 2. Les Containers et VMs
> [!warning]
> Pour faire des VMs dans TrueNAS ou HexOS, il faut un minimum de puissance :
> 8 Go de RAM
> Environ 20 Go+ d'espace HDD (non recommandé) ou SSD.
> Il faut aussi avoir le minimum nécessaire pour la VM et pour créer des VMs.

Si les applications ne sont pas suffisantes pour vous, les VMs et les conteneurs vont être votre meilleur ami. Les conteneurs sont encore nouveaux dans TrueNAS et pas encore accessibles dans HexOS.

Les VMs sont souvent utilisées pour avoir des services non offerts dans TrueNAS. Les deux plus grandes utilisations des VMs en ce moment sont Home Assistant OS (un OS qui gère les objets « Smart Home ») et les AIs.

> [!note]
> Voici la différence entre les conteneurs et les VMs (TrueNAS, 2026) :
> - **Conteneurs (Docker/LXC)** : légers, ils partagent le noyau de l'hôte. Parfaits pour les applications comme Jellyfin, Nextcloud, Vaultwarden ou Minecraft.
> - **VMs (KVM)** : isolation complète, chaque VM a son propre noyau. Parfaites pour Home Assistant OS (2 Go de RAM, 2 vCPU, port 8123) ou les AIs.
>
> TrueNAS 25.10 « Goldeye » a des interfaces séparées pour la « Virtualization » (VMs) et les « Containers ».

<!-- Image : interface Virtualization (VMs) de TrueNAS. -->
![](../imageNote/VM.png)

## Sources

- TrueNAS — site officiel : [truenas.com](https://www.truenas.com/) et [TrueNAS Community Edition](https://www.truenas.com/truenas-community-edition/) (consulté en décembre 2026).
- TrueNAS, « TrueNAS 25.10 "Goldeye" Release » (2026). [Lien](https://www.truenas.com/blog/truenas-goldeye-25-10-release/)
- HexOS — site officiel : [hexos.com](https://hexos.com/) (consulté en décembre 2026).
- Tailscale, « TrueNAS integration ». [Lien](https://tailscale.com/docs/integrations/truenas)
