# AramisAuto Analytics Dashboard
## Projet Data Mining · M1 MAS · Université Rennes 2 · 2025-2026

**Auteurs :** SANOU Hafiz · FALL Bouh · SECK Ndeye Fama

---

## Prérequis

- R version ≥ 4.2.0
- RStudio (recommandé)

---

## Installation des packages

Ouvrir RStudio et exécuter dans la console :
```r
packages <- c(
  "shiny", "shinydashboard", "dplyr", "tidyr",
  "lubridate", "stringr", "scales", "plotly",
  "ggplot2", "DT", "cluster", "htmltools"
)
install.packages(packages)
```

---

## Structure du projet
```
aramisauto-datamining-shiny/
├── app.R                   ← point d'entrée unique
├── global.R                ← chargement données + fonctions
├── ui.R                    ← interface utilisateur
├── server.R                ← logique serveur
├── modules/
│   ├── accueil.R           ← onglet présentation données
│   ├── hypothese1.R        ← H1 : Profil démographique & véhicule
│   ├── hypothese2.R        ← H2 : Navigation web & achat
│   └── hypothese3.R        ← H3 : Géographie & segmentation K-Means
├── data/                   ← placer les 6 fichiers CSV ici
│   ├── table_client.csv
│   ├── table_commande_reprise.csv
│   ├── table_vehicule.csv
│   ├── table_financement.csv
│   ├── table_navigation_web.csv
│   └── table_nearest_agency.csv
├── www/
│   └── style.css           ← design custom
└── requirements.txt
```

---

## Données requises

Placer les **6 fichiers CSV** fournis dans le dossier `data/` :

| Fichier | Lignes | Description |
|---|---|---|
| `table_client.csv` | 5 661 | Profil démographique clients |
| `table_commande_reprise.csv` | 5 561 | Achats et reprises véhicules |
| `table_vehicule.csv` | 4 217 | Caractéristiques véhicules |
| `table_financement.csv` | 1 638 | Type de financement (LOA/Crédit) |
| `table_navigation_web.csv` | 361 252 | Logs de navigation web |
| `table_nearest_agency.csv` | 6 014 | Proximité agences par code postal |

---

## Lancement de l'application

**Méthode recommandée :**

1. Ouvrir le fichier `app.R` dans RStudio
2. Cliquer sur le bouton **"Run App"** en haut à droite
3. L'application s'ouvre dans le navigateur à `http://127.0.0.1:XXXX`

**Méthode alternative (console R) :**
```r
setwd("chemin/vers/aramisauto-datamining-shiny")
source("app.R")
```

---

## Contenu du Dashboard

### 🏠 Onglet Accueil
Présentation des 6 tables de données avec statistiques globales,
distributions clés et plan des 3 hypothèses analysées.

### 📊 H1 · Profil & Véhicule
**Hypothèse :** Le profil démographique influence-t-il le type et le prix
du véhicule acheté ?

- Impact de l'âge et du genre sur le panier moyen
- Préférences véhicule par tranche d'âge (catégorie, énergie)
- Comportement de reprise et financement selon l'âge
- Tests statistiques : ANOVA (F=53.44, p<2e-16) + Kruskal-Wallis (χ²=217.24)
- **Verdict : ✓ Confirmée**

### 🌐 H2 · Navigation & Achat
**Hypothèse :** Le comportement de navigation web influence-t-il le type
de financement et le montant du panier ?

- Segmentation en 4 profils d'engagement digital
- Analyse LOA vs Crédit selon comportement web
- Corrélation pages vues ~ panier (Spearman ρ=0.053, p<7e-05)
- Impact de la demande de devis sur la conversion
- **Verdict : ◎ Partiellement confirmée**

### 📍 H3 · Géographie & Segmentation
**Hypothèse :** La proximité géographique influence-t-elle le mode de
livraison et le panier d'achat ?

- Distance agence → choix de livraison (Test Wilcoxon p<2.2e-16)
- Analyse des 15 principales agences (volume + panier)
- Segmentation K-Means en 4 clusters (silhouette=0.207)
- 4 profils clients : Autonomes Agence · Comparateurs Premium ·
  Financés Agence · Digitaux Distants
- **Verdict : ✓ Confirmée**

---

## Technologies utilisées

| Domaine | Outils |
|---|---|
| Langage | R 4.2+ |
| Application | Shiny · shinydashboard |
| Visualisation | Plotly · ggplot2 |
| Manipulation | dplyr · tidyr · lubridate |
| Machine Learning | K-Means (cluster) · ACP |
| Tests statistiques | ANOVA · Kruskal-Wallis · Wilcoxon · Spearman |
| Interface | CSS custom · HTML |

---

## Notes importantes

- Le chargement initial peut prendre **15-30 secondes** en raison des
  361 252 lignes de navigation web à traiter
- La segmentation K-Means est recalculée à chaque lancement
  (seed fixée à 42 pour la reproductibilité)
- Les données ne sont **pas incluses** dans le dépôt GitHub
  pour des raisons de confidentialité

---

*Dashboard développé dans le cadre du module Data Mining,
Master 1 MAS — Science des Données et IA,
Université Rennes 2, 2025-2026*