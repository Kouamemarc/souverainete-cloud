# Souveraineté Cloud

Projet La Plateforme — Mastère cybersécurité. Gouvernance et conformité cloud face à la
contradiction CLOUD Act / RGPD, traitée sur deux cas.

- **Cas 1 — Migration** : une administration fiscale fictive (ANFP) migre 51 applications
  critiques d'AWS vers un cloud souverain qualifié SecNumCloud.
- **Cas 2 — Gouvernance** : un équipementier automobile fictif (EuroTech), 15 pays à
  dominante Afrique de l'Ouest et 4 fournisseurs cloud, se dote d'une politique de
  gouvernance multi-cloud harmonisée.

Toutes les organisations sont fictives ; les montants et volumes sont des hypothèses de
modélisation.

## Arborescence

```
souverainete-cloud/
├── README.md
├── commun/
│   ├── note-de-cadrage.md
│   ├── veille-reglementaire.md
│   ├── rapport-de-suivi.md
│   └── LIENS-livrables.md          # liens vers les versions en ligne (source)
├── cas-1-migration/
│   ├── rapports/
│   │   └── cas1-rapport-analyse.pdf   # rendu officiel (PDF)
│   ├── docs/
│   │   ├── cartographie-classification.md
│   │   ├── grille-audit-aws.md
│   │   ├── evaluation-offres-souveraines.md
│   │   ├── analyse-comparative.md
│   │   ├── plan-de-migration.md
│   │   ├── cahier-des-charges-technique.md
│   │   └── note-impact-environnemental.md
│   └── LIENS.md
├── cas-2-gouvernance/
│   ├── rapports/
│   │   └── cas2-rapport-analyse.pdf   # rendu officiel (PDF)
│   ├── docs/
│   │   ├── cartographie-exigences.md
│   │   ├── politique-gouvernance.md
│   │   ├── controles-automatises.md
│   │   ├── audit-conformite-continue.md
│   │   └── outils-et-couts.md
│   ├── controles/                  # policy-as-code (Rego) + tests + exemples
│   │   ├── policy/
│   │   ├── examples/
│   │   └── README.md
│   ├── dashboard/
│   │   ├── data/                   # données modélisées du tableau de bord (JSON)
│   │   └── README.md
│   └── LIENS.md
└── presentation/
    └── souverainete-cloud-presentation.pptx
```

## Formats

- **Markdown (`docs/`, `commun/`)** : versions versionnables et lisibles directement sur
  GitHub de tous les documents. C'est la source de travail.
- **PDF (`rapports/`)** : les deux rapports d'analyse, rendus officiels demandés par
  l'énoncé, à conserver pour leur mise en page.
- **Code et données** : contrôles en `.rego`, jeux de tests, données du dashboard en `.json`.
- **Présentation** : `.pptx` (une présentation unique couvrant les deux cas).

Les fichiers Markdown reflètent les documents rédigés ; les liens des versions en ligne
(source) sont dans les fichiers `LIENS.md`. Les diagrammes (flux, feuille de route,
gouvernance, cycle d'audit) ne sont pas reproduits dans le Markdown : ils figurent dans les
documents en ligne et dans la présentation.

## Exécuter les contrôles (cas 2)

```
cd cas-2-gouvernance/controles
opa test policy/ -v
conftest test examples/non_conforme.json -p policy/
```

## Démarrer le dépôt Git

```
cd souverainete-cloud
git init
git add .
git commit -m "Projet Souveraineté Cloud : cas 1 (migration) et cas 2 (gouvernance)"
```

## Livrables par cas

- **Cas 1** : rapport d'analyse (PDF), cartographie et classification des données, grille
  d'audit des contrats AWS, évaluation des offres souveraines, analyse comparative
  coût/bénéfice/risque, plan de migration par phases, cahier des charges technique, note
  d'impact environnemental.
- **Cas 2** : rapport d'analyse (PDF), cartographie des exigences, politique de gouvernance
  multi-cloud, contrôles automatisés (Rego), audit de conformité continue, tableau de bord
  de pilotage, outils de mise en œuvre et coûts.
- **Commun** : note de cadrage, rapport de suivi, présentation (couvre les deux cas).
