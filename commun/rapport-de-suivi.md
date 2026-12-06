# Rapport de suivi — Souveraineté Cloud

As-of : 2026-12-02

Le projet Souveraineté Cloud a terminé sa phase de cadrage et toute l'analyse amont du cas 1 (veille réglementaire, cartographie, classification, audit des contrats AWS). L'avancement est en avance sur le planning initial : l'essentiel du travail documentaire du cas 1 est fait. La prochaine étape est l'évaluation des offres souveraines, puis l'analyse comparative chiffrée.

> Note : à la clôture du projet, l'ensemble des livrables des deux cas a été produit. Ce rapport reflète l'état à mi-parcours ; l'état final est donné par le README du dépôt.

## 1. Avancement par livrable

| Livrable | Statut | 
| --- | --- |
| Note de cadrage | Terminé |
| Cahier de veille réglementaire | Terminé |
| Cas 1 — cartographie et classification des données | Terminé |
| Cas 1 — grille d'audit des contrats AWS | Terminé |
| Cas 1 — évaluation des offres souveraines | Terminé |
| Cas 1 — analyse comparative coût/bénéfice/risque | Terminé |
| Cas 1 — plan de migration par phases | Terminé |
| Cahier des charges technique | Terminé |
| Note d'impact environnemental | Terminé |
| Cas 2 — gouvernance multi-cloud (ensemble) | Terminé |
| Présentations (2 × 20 min) | Terminé (un seul .pptx) |

## 2. Décisions actées

- **Projet mené en solo** : découpage par blocs de travail, priorité à l'obligatoire.
- **Méthode d'analyse de risques** : EBIOS Risk Manager (ANSSI), cohérente avec le contexte souveraineté.
- **Hypothèse de modélisation du cas 1** : administration fiscale fictive (ANFP), 51 applications critiques — à confirmer avec les formateurs.
- **Partie optionnelle Rego (cas 2)** : réalisée (8 contrôles + jeux de tests).

## 3. Résultats clés

- **La localisation ne vaut pas protection.** Un fournisseur soumis au droit américain reste exposé au Cloud Act, même avec des serveurs en France.
- **Le Data Privacy Framework est révocable.** Il légalise les transferts mais ne garantit rien dans la durée.
- **Le cœur du SI du cas 1 est en C3/C4.** La quasi-totalité des applications sensibles tombe sous l'obligation SecNumCloud.
- **Les contrats AWS sont non conformes à l'immunité.** Solides au regard du RGPD, ils ne peuvent satisfaire l'exigence d'immunité extraterritoriale.
- **L'AWS European Sovereign Cloud ne suffit pas.** Il répond à la résidence des données, mais n'est pas qualifié SecNumCloud.
- **La maîtrise des clés est le vrai levier.** Reprendre les clés de chiffrement côté client est le prérequis qui conditionne toute solution.
