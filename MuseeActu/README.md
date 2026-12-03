# MuséeActu – Analyse de la fréquentation des musées en France

## Présentation du projet

MuséeActu est un tableau de bord interactif développé avec R et Shiny dans le cadre du BUT Sciences des Données.

Le projet porte sur l'évolution de la fréquentation des musées en France et les différences observées entre les établissements.

**Problématique :**

Comment la fréquentation des musées a-t-elle évolué et quelles différences observe-t-on entre les établissements ?

L'objectif est d'explorer les données de fréquentation entre 2014 et 2024, de comparer les établissements et d'étudier les disparités territoriales.

Application en ligne : https://reine-mkina.shinyapps.io/Musee/

---

# Partie 1 – Intégrité des visualisations

Cette partie s'appuie sur le support pédagogique [Les 25 règles d'or de la visualisation de données – GoldenViz](https://goldenviz.org/fr/integrity.html).

Les règles 17 à 25 permettent d'identifier les représentations graphiques susceptibles de déformer les données ou d'induire une mauvaise interprétation.

## Règle 17 – Échelle appropriée

**Problème de représentation :**

Utiliser une échelle tronquée dans un graphique en barres, c'est-à-dire ne pas faire commencer l'axe à zéro.

**Conséquences sur l'interprétation :**

Les différences entre les valeurs peuvent paraître beaucoup plus importantes qu'elles ne le sont réellement. Le lecteur risque ainsi de surestimer les écarts.

**Corrections possibles :**

Faire commencer les graphiques en barres à zéro et choisir une échelle adaptée aux valeurs représentées.

## Règle 18 – Type de graphique

**Problème de représentation :**

Choisir un graphique qui ne correspond pas à la nature des données ou à l'objectif de l'analyse.

**Conséquences sur l'interprétation :**

La représentation peut rendre les informations difficiles à comprendre ou donner une mauvaise lecture des données.

**Corrections possibles :**

Adapter le graphique à la question étudiée :
- Courbes pour représenter une évolution dans le temps.
- Barres pour comparer des catégories.
- Nuages de points pour étudier des relations.
- Histogrammes pour représenter une distribution.

## Règle 19 – Qualité de la palette continue

**Problème de représentation :**

Utiliser une palette de couleurs continues inadaptée, notamment une palette arc-en-ciel qui crée des ruptures visuelles artificielles.

**Conséquences sur l'interprétation :**

Certaines valeurs peuvent sembler plus importantes ou former des catégories qui n'existent pas réellement dans les données.

**Corrections possibles :**

Privilégier des palettes séquentielles ou divergentes adaptées aux valeurs représentées et éviter les changements de couleurs injustifiés.

## Règle 20 – Éviter les doubles axes

**Problème de représentation :**

Afficher deux variables avec des échelles différentes sur un même graphique à l'aide de deux axes verticaux.

**Conséquences sur l'interprétation :**

Les courbes peuvent sembler liées ou présenter des évolutions similaires alors que les variables ne sont pas nécessairement comparables.

**Corrections possibles :**

Privilégier des graphiques séparés lorsque les unités ou les échelles sont différentes.

## Règle 21 – Base des aires

**Problème de représentation :**

Utiliser une base tronquée dans un graphique en aires.

**Conséquences sur l'interprétation :**

La surface remplie peut amplifier visuellement les variations et exagérer leur importance.

**Corrections possibles :**

Faire commencer la surface à zéro lorsque cela est pertinent et veiller à conserver une échelle cohérente.

## Règle 22 – Rapport hauteur/largeur cohérent

**Problème de représentation :**

Choisir des proportions inadaptées entre la hauteur et la largeur d'un graphique.

**Conséquences sur l'interprétation :**

Un graphique trop large peut aplatir les variations, tandis qu'un graphique trop haut peut accentuer artificiellement les pentes.

**Corrections possibles :**

Choisir des dimensions équilibrées afin de faciliter la lecture des tendances et des variations.

## Règle 23 – Qualité des classes d'histogramme

**Problème de représentation :**

Choisir un nombre ou une largeur de classes inadaptés dans un histogramme.

**Conséquences sur l'interprétation :**

Un nombre trop faible de classes peut masquer la forme de la distribution. À l'inverse, un nombre trop élevé peut faire apparaître des variations aléatoires comme des phénomènes significatifs.

**Corrections possibles :**

Adapter le nombre et la largeur des classes à la distribution étudiée et vérifier que le découpage permet une lecture pertinente.

## Règle 24 – Cohérence des couleurs catégorielles

**Problème de représentation :**

Attribuer des couleurs différentes à une même catégorie d'un graphique à l'autre sans justification.

**Conséquences sur l'interprétation :**

Le lecteur peut confondre les catégories ou croire à des différences qui n'existent pas.

**Corrections possibles :**

Conserver une couleur stable pour chaque catégorie dans l'ensemble des visualisations et expliquer les éventuelles mises en évidence.

## Règle 25 – Référence zéro pour les valeurs divergentes

**Problème de représentation :**

Ne pas rendre visible la référence zéro dans un graphique présentant des valeurs positives et négatives.

**Conséquences sur l'interprétation :**

Il devient plus difficile de distinguer les augmentations des diminutions et de comparer leur importance.

**Corrections possibles :**

Afficher clairement une référence zéro afin de distinguer les valeurs positives et négatives.

---

# Partie 2 – Développement du tableau de bord interactif

## 1. Source et présentation des données

Le projet utilise le jeu de données public « Fréquentation des musées de France », publié par le ministère de la Culture sur la plateforme data.gouv.fr.

Source : https://www.data.gouv.fr/datasets/frequentation-des-musees-de-france-1

La base contient notamment :
- Le nom des musées.
- Leur région et leur département.
- L'année de fréquentation.
- Le nombre total d'entrées.
- Le nombre d'entrées payantes et gratuites.

La période étudiée s'étend de 2014 à 2024.

## 2. Méthodologie

Le projet a été réalisé en plusieurs étapes :

1. Importation du fichier CSV dans R.
2. Exploration de la structure du jeu de données et des variables disponibles.
3. Préparation et regroupement des données par musée et par année.
4. Prise en compte des valeurs manquantes et des éventuelles incohérences.
5. Calcul des indicateurs nécessaires à l'analyse.
6. Création des visualisations et développement de l'application avec Shiny.

Une attention particulière a été portée aux valeurs manquantes. Une valeur absente n'est pas automatiquement considérée comme égale à zéro, car elle peut correspondre à une information non renseignée.

## 3. Présentation du tableau de bord

L'application est organisée en sept onglets complémentaires.

### Accueil

Présentation du projet, de la problématique, de la source des données et de la période étudiée.

### Vue d'ensemble

Cette page présente les principaux indicateurs :
- Nombre total d'entrées enregistrées.
- Nombre de musées recensés.
- Nombre moyen d'entrées par musée et par année.
- Évolution générale de la fréquentation.

### Évolution

Cette partie permet d'observer l'évolution de la fréquentation entre 2014 et 2024 à l'aide d'un graphique en courbes et de suivre le nombre de musées recensés chaque année.

### Types d'entrées

Comparaison de l'évolution des entrées payantes et gratuites afin d'observer les différences entre ces deux catégories.

### Comparaison

Identification des musées les plus fréquentés à partir de leur fréquentation annuelle moyenne et comparaison de leur évolution entre 2014 et 2024.

### Territoires

Comparaison de la fréquentation annuelle moyenne entre les régions afin de mettre en évidence les différences territoriales.

### Concentration

Analyse du poids des dix musées les plus fréquentés dans la fréquentation moyenne cumulée des établissements étudiés.

Des filtres permettent de sélectionner une période et une région afin d'explorer les données selon différents périmètres.

## 4. Résultats et interprétation

L'exploration des données fait ressortir plusieurs résultats intéressants.

**Une forte rupture en 2020**

La fréquentation totale enregistrée connaît une baisse très importante en 2020. Cette rupture est suivie d'une reprise progressive à partir de 2021.

**Une reprise de la fréquentation**

En 2024, le total des entrées enregistrées dépasse celui de 2019. Cette évolution doit toutefois être interprétée avec prudence, car le nombre de musées recensés varie selon les années.

**Des différences importantes entre les établissements**

Les résultats montrent une forte disparité entre les musées. Le musée du Louvre et le musée national des châteaux de Versailles et de Trianon figurent parmi les établissements ayant les fréquentations annuelles moyennes les plus élevées.

**Une concentration de la fréquentation**

Les dix premiers musées représentent 42,6 % de l'indicateur de fréquentation moyenne cumulée utilisé dans l'application. Cela met en évidence le poids important des établissements les plus fréquentés dans l'ensemble étudié.

**Des disparités territoriales**

La fréquentation annuelle moyenne varie fortement selon les régions. L'Île-de-France se distingue notamment par un volume de fréquentation enregistré nettement supérieur à celui des autres régions.

### Limites de l'analyse

Plusieurs précautions sont nécessaires pour interpréter les résultats :

- Le nombre de musées recensés varie d'une année à l'autre.
- Les totaux annuels ne correspondent donc pas nécessairement à un ensemble identique d'établissements.
- Les valeurs manquantes peuvent limiter certaines comparaisons.
- Les résultats régionaux correspondent à des volumes de fréquentation enregistrés et ne tiennent pas compte de la population de chaque région.
- La comparaison entre 2014 et 2024 porte uniquement sur les musées renseignés aux deux dates.

Ces limites doivent être prises en compte avant de tirer des conclusions générales sur l'évolution de la fréquentation.

## 5. Règles d'intégrité graphique appliquées

Plusieurs règles étudiées dans la première partie ont été prises en compte lors de la conception du tableau de bord.

| Règle | Application dans MuséeActu |
|---|---|
| 17 – Échelle appropriée | Les graphiques en barres commencent à zéro afin de ne pas exagérer les écarts. |
| 18 – Type de graphique | Les courbes représentent les évolutions temporelles et les barres permettent de comparer les musées et les régions. |
| 20 – Éviter les doubles axes | Les graphiques ne superposent pas deux variables sur des axes différents. |
| 21 – Base des aires | Le graphique en aires de l'évolution générale utilise une base à zéro. |
| 24 – Cohérence des couleurs catégorielles | Les entrées payantes et gratuites conservent chacune leur couleur dans le graphique comparatif. |
| 25 – Référence zéro | Le graphique des différences entre 2014 et 2024 permet de distinguer les hausses et les baisses par rapport à zéro. |

Les règles 19 et 23 ont été étudiées dans la première partie, mais ne sont pas directement mobilisées dans l'application : celle-ci ne comporte ni palette continue ni histogramme statistique.

## 6. Technologies utilisées

- **R :** préparation et analyse des données.
- **R Shiny :** développement de l'application interactive.
- **Tidyverse :** manipulation et transformation des données.
- **ggplot2 :** création des visualisations.
- **Plotly et DT :** exploration interactive et affichage des données.

## 7. Accéder à l'application

L'application est publiée sur shinyapps.io :

https://reine-mkina.shinyapps.io/Musee/

## 8. Instructions pour exécuter l'application

Pour lancer le projet localement :

1. Télécharger le dossier du projet depuis GitHub.
2. Ouvrir le dossier dans RStudio.
3. Vérifier que les fichiers `app.R` et `data.csv` sont présents dans le même dossier.
4. Installer les packages nécessaires :

```r
install.packages(c("shiny", "tidyverse", "plotly", "DT", "bslib"))
```

5. Lancer l'application avec :

```r
shiny::runApp()
```

---

**Projet réalisé individuellement dans le cadre du BUT Sciences des Données.**
