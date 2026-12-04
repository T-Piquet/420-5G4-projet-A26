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


## Audit des citations : 

En vérifiant les sources, on voit que l’ia a bien résumé les articles et qu’il n’y a pas d’erreurs techniques majeure. Presque tout ce que l’IA explique est juste et fidèle aux textes de départ.
Par contre, il y a deux petits défauts que nous avons trouvés :
- **Une petite exagération** : l’IA dit que le réseau utilise « de plus en plus eBPF », mais elle l’ajoute un peu d’elle-même. Le site de Cilium dit seulement que c’est une technologie moderne, sans prouver que tout le monde se convertie à celle-ci.
- **Quelques détails oubliés et manque d'explications** : en résumé, elle a laissé de côté certains éléments techniques qui étaient pourtant dans les sources, comme `kube-proxy` ou le fait que la Gateway API gère aussi le trafic interne et pas seulement celui qui vient de l’extérieur. Elle a également simplement listé plusieurs éléments techniques sans pour autant les expliquer.
En somme, le résumé reste quand même fiable. L’IA a juste un peu généralisé sur un point et simplifié le reste pour que la réponse reste courte.
 