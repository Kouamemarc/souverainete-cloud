# Cas 2 — Gouvernance : liens des livrables détaillés

Le rapport d'analyse (rendu officiel) est dans
[rapports/cas2-rapport-analyse.pdf](rapports/cas2-rapport-analyse.pdf). Chaque livrable
détaillé existe en version Markdown dans le dépôt et en version en ligne (source, avec les
diagrammes).

| Livrable | Version Markdown (dépôt) | Version en ligne (source) |
| --- | --- | --- |
| Cartographie des exigences de souveraineté | [docs/cartographie-exigences.md](docs/cartographie-exigences.md) | [Ouvrir](https://claude.ai/artifact/B6Uy31p9ZwxUEqPSJziMyh) |
| Politique de gouvernance multi-cloud | [docs/politique-gouvernance.md](docs/politique-gouvernance.md) | [Ouvrir](https://claude.ai/artifact/93Xgta7B95xS4R7g2dGXsZ) |
| Contrôles automatisés de conformité | [docs/controles-automatises.md](docs/controles-automatises.md) | [Ouvrir](https://claude.ai/artifact/YQPWubhfxShhthbBPwt8bf) |
| Audit de conformité continue | [docs/audit-conformite-continue.md](docs/audit-conformite-continue.md) | [Ouvrir](https://claude.ai/artifact/7Rt42vqmCdXkkFrmiNGPQ1) |
| Tableau de bord de pilotage | [dashboard/README.md](dashboard/README.md) | [Ouvrir](https://claude.ai/artifact/URqYTboyt6Y3HJnhmC734i) |
| Outils de mise en œuvre et coûts | [docs/outils-et-couts.md](docs/outils-et-couts.md) | [Ouvrir](https://claude.ai/artifact/1WTzFWz3oNs2i8Fxy2PFAd) |

## Code et données

- Contrôles policy-as-code (Rego) : [controles/](controles/) — règles dans
  [controles/policy/souverainete.rego](controles/policy/souverainete.rego), tests dans
  [controles/policy/souverainete_test.rego](controles/policy/souverainete_test.rego),
  exemples dans [controles/examples/](controles/examples/), mode d'emploi dans
  [controles/README.md](controles/README.md).
- Données du tableau de bord (JSON) : [dashboard/data/](dashboard/data/) —
  [conformite_pays.json](dashboard/data/conformite_pays.json),
  [conformite_classe.json](dashboard/data/conformite_classe.json),
  [flux.json](dashboard/data/flux.json).

Les documents transverses (note de cadrage, veille réglementaire, rapport de suivi) sont
listés dans [../commun/LIENS-livrables.md](../commun/LIENS-livrables.md).
