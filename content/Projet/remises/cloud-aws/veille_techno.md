+++
title = "Veille technologique"
weight = 1
+++

## 1. Premiers prompts avec un LLM

### 1.1 Premier LLM : Claude

| | |
|---|---|
| **Outil** | Claude Code (application de bureau Claude) |
| **Modèle et version** | Claude Opus 5.5 (`claude-opus-5-5`) |
| **Mode actif** | Recherche web activée (6 recherches lancées par le modèle) |
| **Date** | 8 décembre 2026 |

**Prompt :**

> Je prépare une veille technologique sur le cloud computing pour des étudiants en informatique qui n'ont jamais utilisé de cloud public. Dresse une cartographie du sujet centrée sur AWS : (1) les concepts fondamentaux (définition du cloud, IaaS/PaaS/SaaS, régions et zones de disponibilité, modèle de responsabilité partagée) ; (2) les services de base d'AWS (calcul, stockage, réseau, identités, bases de données, serverless) ; (3) les modèles de tarification et la gestion des coûts ; (4) les équivalents chez Microsoft Azure et Google Cloud, avec les parts de marché actuelles ; (5) les outils pour s'exercer sans payer (offre gratuite, émulateurs locaux) ; (6) les sources primaires de référence. Cite une source vérifiable pour chaque affirmation.

**Réponse obtenue :**

{{% expand "Afficher la réponse complète de Claude" %}}

**1. Concepts fondamentaux**

- **Définition :** le NIST (SP 800-145, 2011) définit le cloud par 5 caractéristiques essentielles : libre-service à la demande, accès réseau étendu, mise en commun des ressources, élasticité rapide et service mesuré. Il décrit aussi 3 modèles de service (IaaS, PaaS, SaaS) et 4 modèles de déploiement (privé, communautaire, public, hybride). [NIST SP 800-145](https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-145.pdf)
- **Infrastructure :** AWS déclare 123 zones de disponibilité réparties dans 39 régions, et en annonce 2 autres (Arabie saoudite et Chili). Chaque région compte au moins 3 zones de disponibilité isolées physiquement. [AWS Global Infrastructure](https://aws.amazon.com/about-aws/global-infrastructure/)
- **Responsabilité partagée :** AWS est responsable de la sécurité **du** cloud (matériel, installations, couche de virtualisation). Le client est responsable de la sécurité **dans** le cloud (données, chiffrement, permissions IAM, configuration du système d'exploitation et du pare-feu). La part du client dépend des services choisis. [AWS Shared Responsibility Model](https://aws.amazon.com/compliance/shared-responsibility-model/)

**2. Services de base d'AWS**

| Besoin | AWS | Azure | Google Cloud |
|---|---|---|---|
| Machines virtuelles | EC2 | Virtual Machines | Compute Engine |
| Stockage d'objets | S3 | Blob Storage | Cloud Storage |
| Serverless | Lambda | Azure Functions | Cloud Run functions |
| Réseau privé | VPC | Virtual Network | VPC |
| Identités | IAM | Microsoft Entra ID | Cloud IAM |
| Base relationnelle | RDS | Azure SQL Database | Cloud SQL |
| Base NoSQL | DynamoDB | Cosmos DB | Firestore / Bigtable |

Sources : [Google Cloud : comparaison AWS, Azure, GCP](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison), [Microsoft Learn : services de calcul Azure et AWS](https://learn.microsoft.com/azure/architecture/aws-professional/compute)

**3. Tarification et coûts**

- Les modèles principaux sont la tarification à la demande, les instances réservées et les *Savings Plans* (engagement de 1 ou 3 ans), et les instances *spot* (capacité inutilisée vendue à rabais). [Amazon EC2 Pricing](https://aws.amazon.com/ec2/pricing/)
- **L'offre gratuite a changé le 15 juillet 2025.** Les nouveaux comptes reçoivent 100 $ de crédits à l'inscription, et peuvent en gagner 100 $ de plus en essayant certains services. Le plan gratuit prend fin après 6 mois, ou plus tôt si les crédits sont épuisés. Plus de 30 services restent toujours gratuits, dans certaines limites. [AWS What's New, juillet 2025](https://aws.amazon.com/about-aws/whats-new/2025/07/aws-free-tier-credits-month-free-plan), [FAQ de l'offre gratuite](https://aws.amazon.com/free/faqs/)

**4. Parts de marché (T3 2026, Synergy Research Group)**

AWS détient 26 % du marché (29 % un an plus tôt), Microsoft Azure 19 % (20 %) et Google Cloud 16 % (13 %). Le marché total atteint environ 168 milliards de dollars par trimestre, en hausse d'environ 55 % sur un an, une croissance surtout portée par l'IA. [CRN Asia](https://www.crnasia.com/news-network/2026/cloud-market-share-q3-google-cloud-gains-as-aws-loses-ground-anthropic-and-spacex-crack-into-top-10), [DatacenterDynamics](https://www.datacenterdynamics.com/en/news/synergy-enterprise-cloud-infrastructure-spending-jumped-55-yoy-in-q3/)

**5. S'exercer sans payer**

- **L'offre gratuite d'AWS**, avec les crédits décrits plus haut.
- **LocalStack**, un émulateur d'AWS dans Docker. Depuis le 23 mars 2026, l'image `latest` exige un compte gratuit et un jeton (`LOCALSTACK_AUTH_TOKEN`). L'ancienne image communautaire ne reçoit plus de mises à jour. [Issue testcontainers-java #11568](https://github.com/testcontainers/testcontainers-java/issues/11568)

**6. Sources primaires de référence**

NIST SP 800-145, la documentation officielle d'AWS (infrastructure, responsabilité partagée, tarification), les tableaux de correspondance officiels de Google et de Microsoft, et les données de Synergy Research Group pour le marché.

{{% /expand %}}

**Discussion :** À COMPLÉTER. La réponse est-elle complète ? Qu'est-ce qui manque ou semble faux ? Comment se compare-t-elle à ce que vous saviez déjà ?

## 2. Audit des citations

À COMPLÉTER : ouvrir chaque source citée par le LLM et remplir le tableau.

| Affirmation du LLM | Source citée | Fidèle ? | Commentaire |
|---|---|---|---|
| | | Oui / Non / Partiel | |
| | | | |

**Point à vérifier en priorité :** les parts de marché et les prix changent souvent. Les LLM donnent fréquemment des chiffres périmés.

## 3. Comparaison méthodologique

À COMPLÉTER :

- **Second LLM :** poser le même prompt à un autre outil et noter les différences.
- **Recherche manuelle :** comparer avec la documentation officielle d'AWS et une recherche Google classique.
- **Constat attendu :** le LLM résume vite, mais la documentation officielle est plus à jour et plus précise. C'est notamment le cas pour les changements récents : par exemple, LocalStack exige un compte depuis mars 2026, un changement que certains LLM ignorent.

## 4. Source pivot

**AWS Cloud Practitioner Essentials** (AWS Skill Builder) et le livre blanc **Overview of Amazon Web Services**. Ils couvrent la même étendue que la synthèse du LLM : concepts, infrastructure mondiale, services de base, tarification et responsabilité partagée. Ces deux ressources viennent directement d'AWS et suivent le programme de la certification d'entrée *AWS Certified Cloud Practitioner*.

## 5. Corpus pour les notes de cours

| Source | Type | Pourquoi ce choix |
|---|---|---|
| [NIST SP 800-145 : The NIST Definition of Cloud Computing](https://csrc.nist.gov/pubs/sp/800/145/final) | Standard | La définition de référence du cloud (5 caractéristiques, 3 modèles de service, 4 modèles de déploiement) |
| [Overview of Amazon Web Services](https://docs.aws.amazon.com/whitepapers/latest/aws-overview/introduction.html) | Livre blanc officiel | Vue d'ensemble des services AWS |
| [AWS Global Infrastructure](https://aws.amazon.com/about-aws/global-infrastructure/) | Documentation officielle | Régions, zones de disponibilité, *edge locations* |
| [Shared Responsibility Model](https://aws.amazon.com/compliance/shared-responsibility-model/) | Documentation officielle | La répartition de la sécurité entre AWS et le client |
| [AWS Well-Architected Framework](https://docs.aws.amazon.com/wellarchitected/latest/framework/welcome.html) | Guide officiel | Les bonnes pratiques, dont le pilier « optimisation des coûts » |
| [Amazon EC2 Pricing](https://aws.amazon.com/ec2/pricing/) | Documentation officielle | Les modèles de tarification (à la demande, réservé, *Savings Plans*, *spot*) |
| [Azure : comparaison des services AWS et Azure](https://learn.microsoft.com/fr-ca/azure/architecture/aws-professional/) | Documentation officielle (Microsoft) | Les équivalences entre AWS et Azure |
| [Google Cloud : comparaison avec AWS et Azure](https://docs.cloud.google.com/docs/get-started/aws-azure-gcp-service-comparison) | Documentation officielle (Google) | Les équivalences avec GCP |
| [Documentation LocalStack](https://docs.localstack.cloud/) | Documentation officielle | L'outil utilisé pour l'atelier |

**Critère de sélection :** des sources primaires (le fournisseur lui-même ou un organisme de normalisation), récentes et maintenues. Les blogues et les résumés servent seulement à trouver ces sources.

## 6. Suivre l'évolution de la technologie

| Source | Type | Intérêt |
|---|---|---|
| [AWS News Blog](https://aws.amazon.com/blogs/aws/) | Blogue officiel | Les annonces de nouveaux services |
| [AWS Events (YouTube)](https://www.youtube.com/@AWSEventsChannel) | Chaîne YouTube | Les conférences re:Invent, avec beaucoup de présentations techniques détaillées |
| [Last Week in AWS](https://www.lastweekinaws.com/) | Infolettre indépendante | Un regard critique, et souvent drôle, sur AWS et ses coûts (Corey Quinn) |
| [r/aws](https://www.reddit.com/r/aws/) | Communauté Reddit | Les questions et problèmes réels des utilisateurs |
| [AWS re:Post](https://repost.aws/) | Forum officiel | Les questions et réponses techniques |
| [FinOps Foundation (YouTube)](https://www.youtube.com/@FinOpsFoundation) | Chaîne YouTube | La gestion des coûts du cloud |

**État de la communauté :** À COMPLÉTER (communauté très active, conférence annuelle re:Invent, nombreuses certifications ; à commenter avec des observations personnelles).
