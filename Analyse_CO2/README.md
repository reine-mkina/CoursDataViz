# Une même donnée, plusieurs interprétations

## 1. Présentation du projet

Ce projet étudie les émissions de CO₂ dans le monde en 2023. L'objectif est de montrer qu'une même donnée peut conduire à des interprétations différentes selon l'indicateur choisi.

Pour cela, deux visualisations sont réalisées :
- Les émissions totales de CO₂ par pays et territoire.
- Les émissions de CO₂ par habitant.

## 2. Source et préparation des données

Les données proviennent de [Our World in Data](https://ourworldindata.org/co2-and-greenhouse-gas-emissions).

Le fichier utilisé est `owid-co2-data.csv`.

Les données ont été filtrées sur l'année 2023. Les agrégats géographiques ont été exclus et les lignes contenant des valeurs manquantes pour les variables étudiées ont été retirées.

La sélection finale contient 218 pays et territoires.

## 3. Présentation et interprétation des visualisations

### Graphique 1 : Émissions totales de CO₂
![](G1.png)
Ce graphique présente les 10 pays et territoires ayant les émissions totales les plus élevées en 2023.

La Chine arrive en première position avec 12 303,09 millions de tonnes de CO₂, devant les États-Unis et l'Inde.

Cette représentation met en évidence les pays qui contribuent le plus aux émissions mondiales en volume total.

### Graphique 2 : Émissions de CO₂ par habitant
![](G2.png)
Ce graphique présente les 10 pays et territoires ayant les émissions par habitant les plus élevées en 2023.

Le Qatar arrive en première position avec 32,84 tonnes de CO₂ par habitant, devant Bahreïn et Brunei.

Cette représentation permet de comparer les émissions moyennes rapportées à la population.

### Comparaison des deux visualisations

Les deux graphiques montrent que le choix de l'indicateur influence l'interprétation des résultats.

Les émissions totales mettent en avant les pays les plus émetteurs en volume, tandis que les émissions par habitant font ressortir ceux dont les émissions moyennes par personne sont les plus élevées.

Un pays peut donc être très émetteur au total sans être parmi les premiers en émissions par habitant.

## 4. Limites et risques de mauvaise interprétation

Cette analyse porte uniquement sur l'année 2023. Elle ne permet donc pas d'étudier l'évolution des émissions dans le temps.

Les émissions totales dépendent notamment de la taille de la population. À l'inverse, les émissions par habitant sont des moyennes qui ne montrent pas les différences entre les habitants d'un même pays.

Il faut donc éviter de comparer les pays à partir d'un seul indicateur et tenir compte de la question étudiée.

## 5. Règles GoldenViz mobilisées

Les visualisations respectent plusieurs principes GoldenViz :

- **Règle 1 – Titre clair :** les titres précisent l'indicateur et l'année étudiée.
- **Règle 2 – Étiquettes d'axes :** les axes indiquent les informations représentées.
- **Règle 3 – Clarté des unités et de l'échelle :** les unités sont précisées.
- **Règle 7 – Étiquettes et graduations lisibles :** les noms des pays et les valeurs sont lisibles.
- **Règle 12 – Trier les barres catégorielles :** les résultats sont classés par ordre décroissant.
- **Règle 17 – Échelle appropriée :** les axes commencent à zéro pour éviter d'exagérer les écarts.
- **Règle 18 – Type de graphique :** les barres horizontales facilitent la comparaison.
![](G1.1.png)
![](G2.2.png)

La version finale des graphiques comporte également l'ajout de la source des données afin d'identifier leur origine.

Référence : [GoldenViz – Les 25 règles d'or de la visualisation](https://goldenviz.org/fr/summary.html).

## 6. Conclusion

Ce travail montre que le choix de l'indicateur influence fortement la lecture des données. Les émissions totales et les émissions par habitant apportent deux informations complémentaires.

Il est donc important de choisir une visualisation adaptée à la question posée et de présenter les résultats de manière claire pour éviter les mauvaises interprétations.

## 7. Outils utilisés

- Python
- Jupyter Notebook
- Pandas
- Matplotlib
- Our World in Data
