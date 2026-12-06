# Cas 1 — Analyse comparative coût / bénéfice / risque

As-of : 2026-12-04

**Recommandation : migrer vers OVHcloud.** Sur 5 ans, le surcoût par rapport au maintien sur AWS est marginal, de l'ordre de +2 M€ soit +3,3 %, alors que rester sur AWS expose à un risque de non-conformité bloquant au titre de la doctrine Cloud au centre. Le coût de la souveraineté est ici faible au regard de ce qu'il évite.

Les montants ci-dessous sont des **hypothèses de modélisation** pour l'ANFP (organisation fictive) : des ordres de grandeur destinés à éclairer la décision, pas des devis.

## 1. Hypothèses de chiffrage

- **Run annuel** : coût d'exploitation (compute, stockage, réseau, support) d'un SI de 51 applications critiques. Référence AWS actuelle estimée à 12 M€/an.
- **Écarts de run** par fournisseur : tarifs compute souvent compétitifs chez OVHcloud, légèrement supérieurs chez Outscale ; ajustés pour la reconstruction de services managés absents.
- **Migration (one-off)** : ré-architecture, reprise des clés de chiffrement, tests, double run, accompagnement des équipes, étalés sur 18 mois.
- **Horizon** : 5 ans, TCO = migration + 5 × run annuel.
- **Non chiffré ici** : le coût du risque de non-conformité (sanction, perte de confiance, injonction de sortie), qui pèse défavorablement sur le statu quo AWS.

## 2. Coûts comparés sur 5 ans

| Option | Run / an | Migration | TCO 5 ans | Conformité | Surcoût vs AWS |
| --- | --- | --- | --- | --- | --- |
| AWS (statu quo) | 12,0 M€ | 0 | 60,0 M€ | Non conforme | référence |
| OVHcloud | 10,8 M€ | 8,0 M€ | 62,0 M€ | Conforme | +2,0 M€ (+3,3 %) |
| Cloud Temple | 11,5 M€ | 8,5 M€ | 66,0 M€ | Conforme | +6,0 M€ (+10,0 %) |
| 3DS Outscale | 12,6 M€ | 7,5 M€ | 70,5 M€ | Conforme | +10,5 M€ (+17,5 %) |

Trajectoire cumulée (M€), migration comprise dès l'année 0 :

| Année | AWS | OVHcloud | Cloud Temple | Outscale |
| --- | --- | --- | --- | --- |
| 0 | 0,0 | 8,0 | 8,5 | 7,5 |
| 1 | 12,0 | 18,8 | 20,0 | 20,1 |
| 2 | 24,0 | 29,6 | 31,5 | 32,7 |
| 3 | 36,0 | 40,4 | 43,0 | 45,3 |
| 4 | 48,0 | 51,2 | 54,5 | 57,9 |
| 5 | 60,0 | 62,0 | 66,0 | 70,5 |

AWS reste nominalement le moins cher, mais c'est la seule option non conforme. OVHcloud est la solution conforme la moins chère, à 2 M€ du statu quo sur 5 ans.

## 3. Bénéfices : ce que le coût achète

Le surcoût de 2 M€ sur 5 ans n'achète pas une simple relocalisation : il lève le risque et change le régime juridique du SI.

- **Conformité à la doctrine Cloud au centre** : obligation levée pour les données C3/C4, plus de dérogation à justifier.
- **Immunité au droit extraterritorial** : la qualification SecNumCloud garantit que le prestataire ne peut être contraint par une loi extra-européenne.
- **Maîtrise des clés** : reprise des clés côté client, condition d'immunité déjà identifiée à la cartographie.
- **Réversibilité et indépendance** : sortie de la dépendance à un acteur unique soumis à une juridiction étrangère.
- **Bénéfice indirect** : soutien à la filière cloud française et européenne, cohérent avec la mission d'une administration publique.

Côté statu quo AWS, le seul bénéfice réel est l'économie nominale de 2 à 10 M€ et l'absence de projet de migration — au prix d'un risque réglementaire non résolu.

## 4. Risques comparés

Échelle : Faible, Moyen, Élevé (plus c'est élevé, plus le risque est défavorable).

| Critère | AWS (statu quo) | OVHcloud | 3DS Outscale |
| --- | --- | --- | --- |
| Juridique / conformité | Élevé (bloquant) | Faible | Faible |
| Dépendance / lock-in | Élevé | Moyen | Moyen |
| Exécution de la migration | Nul (pas de migration) | Moyen à élevé | Moyen à élevé |
| Maturité / disponibilité | Faible | Faible à moyen | Faible à moyen |
| Budgétaire | Faible | Faible | Moyen |

Le risque décisif est le risque juridique : il est élevé et **bloquant** pour AWS, faible pour les deux options souveraines. Le risque d'exécution de la migration, réel, se maîtrise par le plan par phases (socle d'abord, noyau pivot en dernier) et le double run.

## 5. Recommandation

**Migrer vers OVHcloud** (SNC Cloud Platform pour les services modernes, Hosted Private Cloud VMware pour le legacy).

- **Coût** : ~62 M€ sur 5 ans, dont 8 M€ de migration ; surcoût de 2 M€ (+3,3 %) par rapport au maintien sur AWS.
- **Délai** : 18 mois, migration par phases (socle transverse d'abord, noyau pivot référentiels/paiement en dernier).
- **Responsable** : DSI de l'ANFP, pilotée par un chef de projet migration dédié.

**Pourquoi trancher ainsi** : OVHcloud est la solution conforme la moins chère, la plus large en services (IaaS, PaaS, GPU) et la plus mature pour absorber les pics déclaratifs. Le surcoût est marginal au regard du risque juridique bloquant du statu quo.

**Second choix** : 3DS Outscale, à retenir soit comme alternative, soit comme second fournisseur sur le calcul et le GPU dans une logique multi-cloud souverain. **À ne pas retenir** : rester sur AWS (non conforme) et Bleu (qualification non encore délivrée).

## 6. Méthode

TCO = coût de migration (one-off) + 5 × run annuel, sur des hypothèses de run et de migration posées pour l'ANFP fictive. Les montants sont des ordres de grandeur de modélisation, à remplacer par des devis réels lors d'une consultation.
