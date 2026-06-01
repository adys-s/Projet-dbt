# 🚕 Projet d'Analytics Engineering – NYC Taxi avec dbt & DuckDB

## 📖 Présentation

Ce projet a pour objectif de mettre en œuvre un workflow complet d'**Analytics Engineering** à l'aide de **dbt** et **DuckDB** sur les données de trajets des taxis jaunes de New York (NYC Yellow Taxi Trips).

L'objectif principal est de transformer des données brutes en un jeu de données fiable, documenté et prêt à être exploité pour des analyses décisionnelles et des tableaux de bord.

---

## 🎯 Objectifs du projet

* Explorer et comprendre les données brutes.
* Mettre en place un pipeline de transformation avec dbt.
* Nettoyer et standardiser les données.
* Appliquer des règles métier.
* Contrôler la qualité des données grâce à des tests automatisés.
* Générer une documentation technique.
* Préparer les données pour une future exploitation dans Power BI.

---

## 🛠️ Technologies utilisées

* dbt Core
* DuckDB
* SQL
* Parquet
* Git
* GitHub

---

## 📊 Source des données

📊 Source des données

Les données utilisées dans ce projet proviennent du New York City Taxi & Limousine Commission (TLC).

Données officielles : https://www.nyc.gov/site/tlc/about/tlc-trip-record-data.page

Dictionnaire des données : https://www.nyc.gov/assets/tlc/downloads/pdf/data_dictionary_trip_records_yellow.pdf

Dataset utilisé :

NYC Yellow Taxi Trip Records 2025

Les données sont stockées au format Parquet et interrogées via DuckDB avant transformation avec dbt.

---

## 🔍 Analyse exploratoire des données (EDA)

Avant la phase de transformation, une analyse exploratoire a été réalisée afin de comprendre la structure des données et d'identifier d'éventuelles anomalies.

Analyses effectuées :

* Nombre total de trajets
* Répartition des méthodes de paiement
* Répartition des fournisseurs (VendorID)
* Analyse des RateCodeID
* Analyse des zones de prise en charge et de dépose
* Détection des trajets avec des dates incohérentes
* Détection des distances négatives ou nulles
* Détection des montants négatifs
* Vérification des données manquantes

---

## ⚙️ Transformations réalisées

### Nettoyage des données

Suppression des enregistrements invalides :

* Nombre de passagers inférieur ou égal à 0
* Distance de trajet inférieure ou égale à 0
* Montant total inférieur ou égal à 0
* Date de prise en charge postérieure à la date de dépose
* Pourboires négatifs
* Méthodes de paiement non autorisées

### Enrichissement des données

Création de nouvelles informations :

* Conversion du type de paiement en libellé métier
* Calcul de la durée du trajet en minutes
* Standardisation des dates

### Mapping des méthodes de paiement

| Code | Libellé     |
| ---- | ----------- |
| 1    | Credit Card |
| 2    | Cash        |

---

## ✅ Contrôle qualité des données

Le projet utilise les tests natifs de dbt ainsi que le package **dbt-expectations**.

### Tests dbt

* not_null
* accepted_values

### Tests avancés

* passenger_count > 0
* passenger_count de type BIGINT
* Validation des méthodes de paiement

### Test personnalisé

* Vérification de la présence des mois attendus dans les données

---

## 📁 Structure du projet

```text
projet_pratique_dbt/
│
├── analyses/
│   └── analyse_exploratoire.sql
│
├── models/
│   └── taxi_trips/
│       ├── sources.yml
│       ├── schema.yml
│       └── transform.sql
│
├── tests/
│   └── test_passenger_count.sql
│
├── output/
│   └── transformed_data.db
│
├── dbt_project.yml
├── profiles.yml
├── packages.yml
└── README.md
```

---

## ▶️ Exécution du projet

### Installation des dépendances

```bash
dbt deps
```

### Exécution des transformations

```bash
dbt run
```

### Exécution des tests

```bash
dbt test
```

### Génération de la documentation

```bash
dbt docs generate
```

### Consultation de la documentation

```bash
dbt docs serve
```

---

## 📈 Évolutions prévues

### Phase 2 – Power BI

Ce projet servira de base à la création d'un tableau de bord Power BI comprenant :

* Analyse du chiffre d'affaires
* Analyse des trajets
* Analyse géographique
* Analyse des méthodes de paiement
* KPI opérationnels
* Storytelling métier

---

## 🎓 Compétences démontrées

* Analytics Engineering
* SQL
* Data Modeling
* Data Quality
* dbt
* DuckDB
* Git & GitHub
* Documentation de données
* Tests automatisés
* Transformation de données

---


## 📚 Référence

Projet réalisé dans le cadre d'un tutoriel pratique dbt & DuckDB afin d'apprendre les principes de l'Analytics Engineering, de la modélisation de données et des tests de qualité de données.

Le projet a ensuite été exécuté, adapté et validé localement afin de mieux comprendre le fonctionnement de dbt, DuckDB et des pipelines de transformation de données.

---

## 👤 Auteur : Yawa Silvere ADODO-DAHOUE


Projet réalisé dans le cadre d'un apprentissage pratique de l'Analytics Engineering avec dbt et DuckDB.

Une extension du projet avec Power BI est prévue afin de construire une solution décisionnelle de bout en bout.
