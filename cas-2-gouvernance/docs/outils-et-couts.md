# Cas 2 — Outils de mise en œuvre et coûts

As-of : 2026-12-06

La pile outillée privilégie l'**open source**, le commercial étant réservé aux besoins que l'échelle rend difficiles à tenir en interne. Deux scénarios chiffrés : un **socle open source** à environ 230 k€/an et un **scénario renforcé** à environ 430 k€/an. L'enseignement clé : le vrai coût est l'ingénierie et l'exploitation, pas les licences — les briques de contrôle sont gratuites, les faire tourner ne l'est pas.

## 1. Besoins à outiller

La politique et les contrôles supposent huit fonctions techniques :

- **Classification et catalogue** : rattacher chaque donnée à sa classe et savoir où elle est.
- **Policy-as-code** : évaluer les charges contre les règles (les contrôles Rego).
- **Posture multi-cloud (CSPM)** : scanner en continu AWS, Azure, Google Cloud, OVHcloud.
- **Gestion des clés et HSM** : maîtriser les clés côté client.
- **SIEM et journalisation** : collecter et corréler les événements.
- **Registre des flux** : tracer les transferts transfrontaliers.
- **Dashboard et reporting** : consolider pour la direction.
- **Infrastructure-as-code** : appliquer les règles de manière reproductible.

## 2. Pile recommandée

| Besoin | Outil open source | Alternative commerciale | Rôle |
| --- | --- | --- | --- |
| Policy-as-code | OPA + Conftest + Gatekeeper | (incluses dans les plateformes CSPM) | Évaluer les charges contre les règles |
| Posture multi-cloud (CSPM) | Prowler | Wiz, Prisma Cloud | Scanner AWS, Azure, GCP, OVHcloud en continu |
| Classification et catalogue | OpenMetadata | Collibra | Rattacher chaque donnée à sa classe |
| SIEM et journalisation | Wazuh ou Elastic | Splunk, Sentinel | Collecter et corréler les événements |
| Clés et HSM | KMS cloud + HSM souverain | HSM managé dédié | Maîtriser les clés côté client |
| Dashboard et reporting | Grafana ou le dashboard Data | Power BI, Tableau | Consolider pour la direction |
| Infrastructure-as-code | Terraform + OPA | Terraform Cloud | Appliquer les règles de façon reproductible |

Les briques de contrôle (OPA, Conftest, Prowler, Terraform) sont gratuites et multi-cloud : elles couvrent le cœur du besoin sans licence.

## 3. Coûts indicatifs

Coûts annuels modélisés, en ordres de grandeur (hors négociation éditeur).

| Poste | Socle OSS | Renforcé |
| --- | --- | --- |
| Policy-as-code (OPA / Conftest / Gatekeeper) | 0 | 0 |
| CSPM multi-cloud (Prowler / Wiz-like) | 0 | 120 000 € |
| Catalogue et classification (OpenMetadata / Collibra) | 0 | 80 000 € |
| SIEM et journalisation (Wazuh / Elastic self-hosted) | 40 000 € | 40 000 € |
| Clés et HSM souverain | 30 000 € | 30 000 € |
| Dashboard et reporting (Grafana / dashboard Data) | 0 | 0 |
| Ingénierie et exploitation (1,5 ETP DevSecOps) | 160 000 € | 160 000 € |
| **Total par an** | **230 000 €** | **430 000 €** |

La différence entre les deux scénarios tient entièrement aux licences CSPM et catalogue ; l'ingénierie, poste le plus lourd, est la même.

## 4. Recommandation et séquencement

**Commencer par le socle open source** (~230 k€/an), mesurer ce qu'il couvre réellement sur les 15 pays, puis renforcer en commercial là où l'échelle le justifie (CSPM et catalogue à l'échelle, support 24/7).

Ordre de déploiement :

1. **Classification et policy-as-code** : la grille de classes et les contrôles Rego, sans quoi rien n'est mesurable.
2. **Maîtrise des clés** : HSM souverain, prolongement direct de la leçon du cas 1.
3. **CSPM et SIEM** : la détection continue sur les quatre fournisseurs.
4. **Dashboard et registre** : la consolidation pour la direction et l'audit.

Le passage au scénario renforcé se décide sur preuve : si le socle open source ne tient pas la charge des 15 pays, le surcoût de 200 k€/an s'arbitre contre le coût d'un écart non détecté.
