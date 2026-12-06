# Cas 2 — Politique de gouvernance multi-cloud

As-of : 2026-12-06

Une politique unique, applicable aux 15 pays, remplace les 15 pratiques de filiales d'aujourd'hui. Le principe : **aligner sur le régime le plus exigeant** (RGPD, Nigeria, R&D stratégique), puis assouplir localement là où le droit le permet. Elle repose sur une classification commune des données, des règles d'hébergement multi-cloud par classe, et un modèle de gouvernance à trois niveaux (Groupe, Zone, Filiale).

## 1. Principes directeurs

- **Souveraineté by design** : la classe de donnée et son pays d'origine déterminent l'hébergement dès la conception, pas après coup.
- **Classification commune** : une seule grille de classes, partagée par les 15 filiales.
- **Alignement sur le plus exigeant** : la règle par défaut suit le régime le plus strict applicable ; les assouplissements locaux sont explicites et justifiés.
- **Minimisation des transferts** : une donnée ne quitte sa zone que si c'est nécessaire et autorisé.
- **Responsabilité partagée** : le Groupe fixe la règle, la Zone l'adapte, la Filiale l'applique et déclare aux autorités locales.
- **Traçabilité** : tout flux transfrontalier est inscrit dans un registre, condition de l'audit continu.

## 2. Classification commune des données

| Classe | Définition | Exemples | Localisation et transfert |
| --- | --- | --- | --- |
| S — Stratégique | Secret des affaires, avantage concurrentiel | Plans R&D, brevets, CAO | Hébergement UE, pas de sortie vers les filiales, accès restreint |
| P — Personnelle | Données relatives à des personnes | Clients, prospects, RH, salariés | Hébergement dans la zone du pays concerné ; transfert via outil autorisé |
| O — Opérationnelle | Données de fonctionnement non personnelles | Production, IoT usine, qualité, logistique | Proximité de l'usine, priorité à la disponibilité |
| F — Financière / réglementée | Données soumises à des règles sectorielles | Paiement, comptabilité, données bancaires | Localisation renforcée, règles sectorielles locales (ex. banque centrale) |

Chaque donnée reçoit une classe à la création. La classe, combinée au pays, détermine mécaniquement la règle d'hébergement de la section suivante.

## 3. Règles d'hébergement multi-cloud

Le multi-cloud n'est pas un empilement subi mais une répartition par sensibilité. Les quatre fournisseurs sont affectés selon la classe.

| Classe | Fournisseur privilégié | Localisation | Clés de chiffrement |
| --- | --- | --- | --- |
| S — Stratégique | OVHcloud (souverain UE) ou privé UE | Région UE (France) | HSM Groupe, aucune clé chez un tiers |
| P — Personnelle | Fournisseur disposant d'une région dans la zone | Région la plus proche conforme (UE ou Afrique) | Clés gérées par la Zone |
| O — Opérationnelle | AWS, Azure ou Google selon l'usine | Région proche de l'usine | Clés gérées par la Filiale |
| F — Financière | Fournisseur conforme aux règles sectorielles | Pays si la réglementation l'exige | Clés Groupe ou Zone, ségrégées |

Règle transversale : quelle que soit la classe, les clés restent maîtrisées par EuroTech, jamais par le fournisseur, pour neutraliser l'exposition au droit extraterritorial (leçon du cas 1).

## 4. Modèle de gouvernance

> Diagramme (voir le document en ligne) : modèle de gouvernance à trois niveaux.

Le **Groupe** (DPO Groupe et Comité souveraineté) porte la règle unique et arbitre ; la **Zone** (UE, Afrique de l'Ouest, Autres) traduit la règle dans le régime régional et pilote les fournisseurs ; la **Filiale** applique, déclare aux autorités locales et exécute les contrôles. La conformité remonte de la Filiale vers le Groupe via le tableau de bord.

## 5. Transferts transfrontaliers

- **Par défaut, pas de transfert.** Une donnée reste dans sa zone sauf besoin métier avéré et base légale valide.
- **Outils de transfert** : clauses contractuelles types pour les flux depuis l'UE ; pour le Nigeria, un instrument de transfert approuvé par la NDPC (CBDTI) est requis, aucune décision d'adéquation ne couvrant la plupart des partenaires.
- **Données de classe S** : interdites de sortie hors UE, sans exception opérationnelle.
- **Registre des flux** : chaque transfert transfrontalier est enregistré (origine, destination, classe, base légale), ce qui alimente directement l'audit continu.
- **Données financières** : les règles sectorielles locales (banques centrales) priment et peuvent imposer une localisation stricte.

## 6. Cycle de conformité

La politique n'a de valeur que si elle est contrôlée. Son application s'appuie sur trois dispositifs, détaillés dans les livrables suivants du cas 2 :

- **Contrôles automatisés** : des règles de conformité vérifient en continu la localisation, la classe et le chiffrement de chaque charge (principe démontré en Rego / policy-as-code).
- **Audit de conformité continue** : un processus récurrent qui confronte l'état réel au registre et à la politique.
- **Tableau de bord de pilotage** : une vue consolidée pour la direction, par pays et par classe.

La politique est révisée au moins une fois par an et à chaque évolution réglementaire majeure (par exemple une réforme de la Convention de Malabo ou du cadre CEDEAO).
