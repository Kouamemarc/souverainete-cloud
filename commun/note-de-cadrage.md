# Note de cadrage — Souveraineté Cloud

As-of : 2026-12-02

## 1. Contexte et commanditaire

Le projet place le consultant en gouvernance numérique face à deux organisations aux contraintes opposées, chacune devant arbitrer entre conformité, coût et dépendance technologique autour de la contradiction Cloud Act / RGPD.

- **Cas 1 — Administration publique** : migration de plus de 50 applications critiques (calcul fiscal, bases de citoyens, paiement en ligne) d'AWS vers un cloud souverain français, pour se conformer à la doctrine « Cloud au centre ».
- **Cas 2 — EuroTech Corporation** : équipementier automobile, 15 pays, 4 fournisseurs cloud, données de R&D, clients et production ; gouvernance multi-cloud à harmoniser.

Le commanditaire est joué par les formateurs, qui tranchent les questions de périmètre et d'arbitrage, pas de méthode. Les deux organisations sont fictives : leur cartographie, leurs flux et leur inventaire applicatif sont modélisés à partir de l'énoncé.

## 2. Périmètre et objectifs

**Dans le périmètre** : audit documentaire des deux cas, cartographie et classification des données, évaluation des offres souveraines, analyse coût / bénéfice / risque chiffrée, plan de migration par phases (cas 1), politique de gouvernance et contrôles de conformité (cas 2).

**Partie optionnelle — décision à J3** : contrôles automatisés de conformité en Rego (Open Policy Agent + Conftest) pour le cas 2. Retenue seulement si l'avancement de l'obligatoire le permet ; elle ne conditionne pas la validation.

**Hors périmètre** : tout déploiement réel d'infrastructure, VM ou conteneur — le sujet est purement documentaire et analytique.

**Objectifs** : produire des livrables qui tranchent. Les trois critères de réussite, tirés des écueils signalés dans l'énoncé :

1. Trancher et assumer le coût du choix, sans conclure que « tout dépend du contexte ».
2. Démontrer plutôt qu'affirmer : ni « le cloud américain est inacceptable », ni « incontournable » sans analyse.
3. Chiffrer toute recommandation : coût, délai et responsable.

## 3. Méthode retenue

Démarche documentaire et analytique, sans infrastructure, structurée en quatre temps réutilisables sur les deux cas :

1. **Veille réglementaire et contractuelle** — sources publiques uniquement : contrats types et DPA d'AWS et Microsoft, décisions et mises en demeure de la CNIL (Légifrance), référentiel SecNumCloud et liste des prestataires qualifiés (ANSSI), doctrine « Cloud au centre » (DINUM), RGPD et décisions d'adéquation (EUR-Lex).
2. **Cartographie et analyse de risques** — méthode EBIOS Risk Manager (ANSSI) pour schématiser le SI et évaluer les risques, cohérente avec le contexte souveraineté.
3. **Classification des données** par sensibilité, puis confrontation des offres souveraines à leurs qualifications réelles au regard des besoins.
4. **Analyse comparative chiffrée** coût / bénéfice / risque, aboutissant à une recommandation unique et tranchée par cas.

Les contrats sont lus clause par clause, en ciblant la localisation, la sous-traitance et les conditions d'accès — là où se joue l'exposition au droit extraterritorial.

## 4. Organisation et jalons (5 jours)

Projet mené en solo : le découpage usuel par personne devient un découpage par blocs de travail séquencés sur les 5 jours (35 h), une première moitié de semaine pour le cas 1, la seconde pour le cas 2, restitutions comprises.

| Jour | Focus | Travaux principaux | Jalon / livrable |
| --- | --- | --- | --- |
| J1 | Cadrage + démarrage cas 1 | Note de cadrage ; veille réglementaire ; lecture des contrats AWS et DPA | **Note de cadrage rendue (fin J1)** |
| J2 | Cas 1 — migration | Cartographie des flux et localisation, classification des données, évaluation des offres souveraines | Cartographie cas 1, grille d'audit des contrats |
| J3 | Cas 1 — fin + bascule cas 2 | Analyse coût/bénéfice/risque, plan de migration par phases, cahier des charges technique ; **décision partie Rego** | Rapport cas 1, cahier des charges, note d'impact environnemental |
| J4 | Cas 2 — gouvernance | Exigences par pays et type de données, politique multi-cloud, contrôles et audit continu, tableau de bord | Politique de gouvernance, dashboard cas 2 ; (option) politiques Rego + tests |
| J5 | Consolidation + restitutions | Finalisation des rapports PDF, dépôt Git, préparation des deux présentations de 20 min | Dépôt souverainete-cloud complet, 2 présentations |

## 5. Livrables attendus

Tout est regroupé dans un dépôt Git nommé `souverainete-cloud`.

**Par cas (1 et 2)**

- Rapport d'analyse (PDF) : synthèse exécutive et recommandations, analyse des enjeux et des risques, solutions justifiées, plan de mise en œuvre avec calendrier et budget.
- Cartographie des données et des flux, avec localisation physique et logique de chaque donnée.
- Tableau de bord de pilotage, avec ses indicateurs et leur mode de calcul.
- Grilles d'audit et d'évaluation complétées, et politiques ou procédures proposées.

**Pour l'ensemble du projet**

- Note de cadrage (2 pages, fin J1).
- Cahier des charges technique (6 à 8 pages) pour la cible du cas 1 : spécifications, exigences RGPD et accessibilité PSH (RGAA), chaque exigence assortie d'un critère d'acceptation vérifiable.
- Note d'impact environnemental (2 pages) sur la migration du cas 1.
- Une présentation de 20 minutes par cas, devant un jury jouant la direction.

**Optionnel (décision J3)** : politiques de conformité du cas 2 écrites en Rego, exécutables avec Conftest, accompagnées de leurs jeux de tests.

## 6. Risques et points d'arbitrage

**Risques projet**

- Charge solo sur un sujet calibré pour 2 à 3 personnes : priorité absolue à l'obligatoire, Rego traité en option selon l'avancement à J3.
- Volume documentaire élevé (contrats, référentiels) : risque de dispersion — s'en tenir aux clauses de localisation, de sous-traitance et d'accès.
- Tentation de ne pas trancher : chaque rapport se conclut par une recommandation unique et chiffrée (coût, délai, responsable).

**Points d'arbitrage à remonter au commanditaire (formateurs)**

- Cas 1 : niveau de sensibilité et référentiel attendus pour la classification, et périmètre exact des 50+ applications.
- Cas 1 : offre(s) souveraine(s) à considérer en priorité, ou libre évaluation.
- Cas 2 : liste des 15 pays et des 4 fournisseurs à retenir pour la cartographie des exigences.
- Validité d'un rendu solo au regard des attendus de restitution prévus en équipe.
