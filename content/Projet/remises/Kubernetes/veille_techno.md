+++
title = "Veille Technologique"
weight = 1

+++


## 1. Premier prompt utilisé auprès d'un LLM :

Pour débuter notre recherche nous avons décidé d'utiliser un LLM qui possède une connexion internet afin d'obtenir une vue d'ensemble des concepts fondamentaux des Kubernetes afin de savoir dans comprendre dans quoi est ce que l'on s'embarque sans forcément rentrer énormément en détail dans le sujet.



> [!info] Prompt utilisé
> comment résumer les bases de Kubernetes aujourd'hui ? (produit un fichier md)


## 2. Réponse du modèle (Gemini Neon) : 

> [!info] Réponse
> Kubernetes (K8s) est un orchestrateur open source qui automatise le déploiement, la mise à l'échelle et la résilience d'applications conteneurisées. Son fonctionnement repose sur une approche déclarative : vous décrivez l'état souhaité (en YAML) et le cluster ajuste en permanence l'état réel pour y correspondre.
>
> **1. Les bases de Kubernetes aujourd'hui**
>
> Un cluster Kubernetes s'articule autour de deux couches distinctes : le **Control Plane** (qui orchestre) et les **Worker Nodes** (qui exécutent vos charges de travail).
>
> - **Le Control Plane** : regroupe l'`kube-apiserver` (point d'entrée unique de l'API), `etcd` (base clé-valeur qui stocke l'état du cluster), le `kube-scheduler` (qui place les pods sur les nœuds) et le `kube-controller-manager` (qui maintient l'état désiré).
> - **Les Worker Nodes** : exécutent le `kubelet` (agent de communication avec le plan de contrôle), un moteur de conteneurs (`containerd` ou `CRI-O`) et la couche réseau (plugins CNI, de plus en plus basés sur eBPF comme Cilium).
>
> Au quotidien, cinq objets couvrent l'essentiel des besoins :
>
> - **Pod** : la plus petite unité déployable, regroupant un ou plusieurs conteneurs qui partagent le même réseau et le même stockage.
> - **Deployment** : gère le cycle de vie des pods sans état (*stateless*), les mises à jour progressives et le nombre de réplicas.
> - **Service** : expose un groupe de pods éphémères derrière une adresse IP et un nom DNS stables.
> - **Ingress / Gateway API** : gère le routage du trafic externe (HTTP/HTTPS, TLS) vers vos services. La Gateway API est aujourd'hui le standard moderne qui succède progressivement à Ingress.
> - **ConfigMap & Secret** : injectent la configuration et les données sensibles dans les pods sans les intégrer aux images de conteneurs.


>
> **Sources données par l'IA:** \
> https://kubernetes.io/docs/concepts/overview/components/ \
> https://kubernetes.io/docs/concepts/ \
> https://gateway-api.sigs.k8s.io/docs/introduction/ \
> https://cilium.io/get-started/


## 3. Audit des citations : 

En vérifiant les sources, on voit que l’ia a bien résumé les articles et qu’il n’y a pas d’erreurs techniques majeure. Presque tout ce que l’IA explique est juste et fidèle aux textes de départ.
Par contre, il y a deux petits défauts que nous avons trouvés :
- **Une petite exagération** : l’IA dit que le réseau utilise « de plus en plus eBPF », mais elle l’ajoute un peu d’elle-même. Le site de Cilium dit seulement que c’est une technologie moderne, sans prouver que tout le monde se convertie à celle-ci.
- **Quelques détails oubliés et manque d'explications** : en résumé, elle a laissé de côté certains éléments techniques qui étaient pourtant dans les sources, comme `kube-proxy` ou le fait que la Gateway API gère aussi le trafic interne et pas seulement celui qui vient de l’extérieur. Elle a également simplement listé plusieurs éléments techniques sans pour autant les expliquer.
En somme, le résumé reste quand même fiable. L’IA a juste un peu généralisé sur un point et simplifié le reste pour que la réponse reste courte.

## 4. Comparaison méthodologique : 

En comparant la réponse de l'IA avec une recherche manuelle, on remarque assez vite que les deux techniques ne donnent pas tout exactement la même chose.
* **Par rapport à un moteur de recherche et à la documentation officiel** : l'IA fait gagner pas mal de temps au début parce qu'elle rassemble et résume les bases au même endroit au lieu de devoir ouvrir dix pages différentes et filtrer les tutoriels qui sont parfois plus à jour. Par contre, comme elle essaie de rester courte, elle coupe les coins ronds dans le contenu. En allant directement sur la documentation officielle (`kubernetes.io/docs/concepts/`), on se rend compte qu'il manque quand même des morceaux assez importants dans son résumé, comme le stockage persistant (les Volumes / `PVC`), les `Namespaces`, les `StatefulSet` ou la sécurité (`RBAC`), sans parler des schémas  qui aident vraiment à visualiser l'architecture.
* **Par rapport à GitHub** : sur le dépôt officiel (`github.com/kubernetes/kubernetes`), on peut voir les dernières versions sorties en direct, ce qui change vraiment dans le projet, alors que l'ia reste surtout dans des généralités.
En résumé, le LLM avec accès à internet est vraiment pratique pour débroussailler un sujet rapidement et savoir par où commencer, mais il ne remplace pas la documentation officielle ni GitHub dès qu'on veut des détails techniques fiables et complets.

## 5. Source pivot

La ressource de référence principale est la documentation officielle de Kubernetes, en particulier les sections [Concepts](https://kubernetes.io/docs/concepts/) et [Kubernetes Components](https://kubernetes.io/docs/concepts/overview/components/).

C'est ce guide officiel qui sert de base à presque toute les réponses de l'IA, puisqu'on y retrouve l'architecture complète avec le *Control Plane*, les *Worker Nodes* et `kubelet`, ainsi que les objets principaux comme `Pod`, `Deployment`, `Service`, `ConfigMap` et `Secret`.

Ainsi, la documentation officielle de Kubernetes est la source pivot pour comprendre les bases de l'architecture.

## 6. Corpus pour les notes de cours : 

Pour constituer le corpus de mes notes de cours sur les bases de Kubernetes, j'ai retenu trois sources principales qui permettent d'avoir une vue complète, fiable et à jour de la technologie :

1. **La documentation officielle de Kubernetes** ([Concepts](https://kubernetes.io/docs/concepts/) et [Kubernetes Components](https://kubernetes.io/docs/concepts/overview/components/)) : j'ai choisi cette ressource parce qu'elle sont la référence absolue étant donnée qu'elles proviennent directement du site officiel. Elle explique bien, sans simplification excessive, l'architecture globale entre le **Control Plane** et les **Worker Nodes**, ainsi que le rôle exact de chaque composant système comme `kube-proxy` et des objets de base comme les `Pods` ou les `Deployments`. 
2. **La documentation officielle de la Gateway API** ([gateway-api.sigs.k8s.io](https://gateway-api.sigs.k8s.io/)) accompagnée du [blog officiel Kubernetes](https://kubernetes.io/blog/) : j'ai retenu ce standard parce qu'il remplace progressivement l'ancien objet `Ingress` et qu'il est désormais la norme officielle pour gérer le routage du trafic, aussi bien externe qu'interne au cluster. Cela permet de garder des notes de cours alignées avec les pratiques actuelles en production.
3. **La documentation technique de Cilium** ([cilium.io](https://cilium.io/)) : ce choix s'explique par le fait que le réseau dans Kubernetes s'appuie sur des plugins externes, et Cilium est une référence majeure pour comprendre comment la technologie eBPF modernise le réseau et la sécurité des conteneurs. Cette source permet de vérifier vraiment comment fonctionne le réseau au lieu de se fier uniquement aux résumés aux coins coupés de l'intelligence artificielle.

## 7. Communauté et réseaux sociaux :

L'état de la communauté est un très bon indicateur de la santé d'une technologie, et dans notre cas pour Kubernetes, on voit clairement que celle-ci est énorme et très active :

- **TechWorld with Nana  [Kubernetes Crash Course for Absolute Beginners](https://www.youtube.com/watch?v=s_o8dwzRlu4)** : cette vidéo d'introduction dépasse plusieurs millions de vues (environ 4 millions), ce qui montre à quel point la demande pour apprendre Kubernetes reste forte. C'est une chaine de vulgarisation qui explique les bases des technologies abordées.
- **Fireship  [Kubernetes Explained in 100 Seconds](https://www.youtube.com/watch?v=PziYflu8cB8)** : avec plus de 1,4 million de vues, cette vidéo montre aussi la popularité du sujet chez les développeurs qui veulent entrez dans le sujet. cette chaine est reconnue pour résumer les technologies en étant très rapide et sans langue de bois commerciale.
- **Le Slack officiel de Kubernetes  [slack.k8s.io](https://slack.k8s.io/)** : slack étant un réseau sociale (semblable à un discord professionel) c'est le vrai point de rencontre de la communauté au quotidien, avec plus de 150 000 membres, on retrouve des centaines de salons d'entraide (comme `#kubernetes-users`) et des groupes spécialisés où l'on peut retrouver des chats en direct.

Entre des millions de vues sur des vidéos plus-ou-moins techniques indépendantes et un slack officiel aussi vivant, on peut voir que Kubernetes repose sur une communauté solide et durable, ce qui est rassurant pour l'avenir de la technologie.