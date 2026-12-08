+++
title = "Notes de cours"
weight = 2
+++

> [!note] Version de suivi
> Voici le plan des notes de cours. La rédaction complète (environ 3 500 mots) suivra.

## Plan

| # | Section | Contenu prévu | Mots |
|---|---|---|---|
| 1 | **Qu'est-ce que le cloud ?** | La définition du NIST et ses 5 caractéristiques essentielles. Le passage du CapEx (acheter des serveurs) à l'OpEx (payer à l'utilisation). | 350 |
| 2 | **Les modèles de service et de déploiement** | IaaS, PaaS et SaaS, avec un exemple pour chacun (l'analogie de la pizza). Cloud public, privé et hybride. | 400 |
| 3 | **L'infrastructure mondiale d'AWS** | Régions, zones de disponibilité, *edge locations*. Le choix de la région (latence, coûts, lois sur les données, ex. `ca-central-1` à Montréal). | 350 |
| 4 | **Le modèle de responsabilité partagée** | Ce qu'AWS sécurise (« la sécurité **du** cloud ») et ce que le client sécurise (« la sécurité **dans** le cloud »). Les différences selon IaaS, PaaS et SaaS. | 350 |
| 5 | **Les identités et les accès (IAM)** | Utilisateurs, rôles et politiques JSON. Le principe du moindre privilège. | 400 |
| 6 | **Calcul et stockage** | EC2 (machines virtuelles), Lambda (*serverless*), S3 (stockage d'objets), avec les cas d'usage de chacun | 500 |
| 7 | **Réseau et bases de données** | VPC et sous-réseaux. RDS (relationnelle) comparé à DynamoDB (NoSQL). | 350 |
| 8 | **Tarification et coûts** | À la demande, réservé et *Savings Plans*, *spot*. L'offre gratuite, Cost Explorer, les budgets. Introduction au FinOps. | 400 |
| 9 | **AWS, Azure et GCP** | Un tableau des services équivalents (EC2 / Azure VM / Compute Engine, S3 / Blob Storage / Cloud Storage, Lambda / Azure Functions / Cloud Run Functions, etc.). Les parts de marché et les points forts de chacun. | 350 |
| 10 | **Cas d'usage et limites** | Exemples tirés de l'assurance (traitement des données, IA, reprise après sinistre). Les limites : coûts imprévus, dépendance à un fournisseur, souveraineté des données. | 300 |
| 11 | **Conclusion et sources** | Résumé et corpus repris de la veille | 150 |
| | | **Total estimé** | **≈ 3 900** |

## Objectifs d'apprentissage

À la fin de ces notes, l'étudiant pourra :

- expliquer ce qu'est le cloud et le distinguer d'un centre de données traditionnel ;
- choisir entre IaaS, PaaS et SaaS selon un besoin ;
- expliquer le modèle de responsabilité partagée ;
- associer un besoin à un service AWS de base, puis trouver son équivalent chez Azure et GCP ;
- comparer les modèles de tarification et nommer les principaux pièges de coûts.

## Sources

Voir le corpus de la [veille technologique](../veille_techno/).
