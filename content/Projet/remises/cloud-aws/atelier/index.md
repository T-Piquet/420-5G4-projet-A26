+++
title = "Atelier"
weight = 3
+++

> [!note] Version de suivi
> Voici le plan de l'atelier. Les instructions détaillées, les captures d'écran et le corrigé suivront.

## Type d'atelier

Un laboratoire guidé en ligne de commande, avec l'**AWS CLI** et **LocalStack**. LocalStack est un émulateur d'AWS qui tourne dans Docker.

- **Aucun compte AWS ni carte de crédit** n'est nécessaire.
- Tout tourne localement : aucun risque de facture.
- Les commandes sont **identiques** à celles du vrai AWS. Seule l'adresse du service change, et elle est déjà configurée.
- **Durée visée :** de 2 à 3 h pour un étudiant qui découvre le cloud.

## Environnement fourni

Le dossier `labo/` contient tout le nécessaire :

| Fichier | Rôle |
|---|---|
| `docker-compose.yml` | Démarre LocalStack et un poste de travail préconfiguré |
| `Dockerfile` | Le poste de travail : AWS CLI, boto3 (SDK Python), jq |
| `site/index.html` | Un petit site web à héberger sur S3 |
| `donnees/reclamations.json` | Des données d'exemple (réclamations d'assurance fictives) |
| `lambda/handler.py` | Une fonction Lambda qui lit DynamoDB |

```bash
docker compose up -d --build
docker compose exec poste bash
```

> [!warning] LocalStack et les comptes
> Depuis mars 2026, les nouvelles images de LocalStack exigent un compte gratuit et un jeton (`LOCALSTACK_AUTH_TOKEN`). L'atelier utilise la version communautaire **4.4.0**, figée, qui fonctionne encore sans compte.

## Exercices prévus

| # | Exercice | Concepts touchés | Durée |
|---|---|---|---|
| 0 | **Installation** : démarrer l'environnement, faire `aws sts get-caller-identity` | Le point d'entrée d'AWS, les identifiants | 15 min |
| 1 | **S3** : créer un *bucket*, téléverser et lister des fichiers, télécharger un fichier | Le stockage d'objets, les régions | 25 min |
| 2 | **Site statique sur S3** : héberger `site/index.html` et l'ouvrir dans le navigateur | Un cas d'usage concret de S3 | 20 min |
| 3 | **DynamoDB** : créer la table `Reclamations`, y insérer les données, l'interroger | Les bases de données NoSQL gérées | 30 min |
| 4 | **IAM** : créer un rôle et une politique qui ne permet que la lecture de la table | Le moindre privilège | 25 min |
| 5 | **Lambda** : déployer `handler.py` avec le rôle, l'invoquer, lire le résultat | Le *serverless* | 30 min |
| 6 | **Réflexion sur les coûts** : estimer avec la calculatrice AWS ce que coûterait cette architecture sur le vrai AWS | La tarification à l'utilisation (FinOps) | 15 min |
| 7 | **Nettoyage** : supprimer les ressources, puis `docker compose down` | La bonne pratique d'éteindre ce qui ne sert plus | 5 min |
| | | **Total** | **≈ 2 h 45** |

**Bonus :** chaque exercice comprend un encadré « Et chez Azure / GCP ? » qui donne le service équivalent.

## Corrigé

Un corrigé complet (commandes et résultats attendus) sera fourni dans une section repliable à la fin de chaque exercice.
