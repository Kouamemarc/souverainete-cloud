# Cas 1 — Cahier des charges technique

As-of : 2026-12-04

Ce cahier des charges spécifie la solution cible de la migration du cas 1 (ANFP vers un cloud souverain qualifié SecNumCloud, cible retenue OVHcloud). Chaque exigence porte un **identifiant** et un **critère d'acceptation vérifiable** : elle n'est réputée satisfaite que si le critère associé est prouvé à la recette. Les exigences couvrent l'architecture, la sécurité et la souveraineté, le RGPD, l'accessibilité PSH, la performance et la réversibilité.

## 1. Contexte et solution cible

La solution cible héberge les 51 applications critiques de l'ANFP, dont le cœur traite des données de niveau C3 et C4, sur une offre qualifiée SecNumCloud (cible retenue : OVHcloud, SNC Cloud Platform et Hosted Private Cloud VMware pour le legacy).

Les identifiants d'exigences suivent une convention par domaine : EF (fonctionnel et architecture), SEC (sécurité et souveraineté), RGPD, ACC (accessibilité), PERF (performance et disponibilité), REV (réversibilité et exploitation).

## 2. Exigences fonctionnelles et d'architecture

| ID | Exigence | Critère d'acceptation vérifiable |
| --- | --- | --- |
| EF-01 | Héberger les 51 applications sur la cible qualifiée | 100 % des applications C3/C4 déployées sur un service inscrit au catalogue ANSSI |
| EF-02 | Couvrir les besoins IaaS et PaaS des 6 domaines | Calcul, stockage, conteneurs et base de données managée fournis sans recourir à un service non souverain |
| EF-03 | Interconnecter les partenaires (banques DSP2, administrations) | Flux via passerelle API en DMZ, chiffrés TLS 1.3 ; tests d'interconnexion réussis |
| EF-04 | Cloisonner le réseau en zones (DMZ, applicatif, données, décisionnel isolé) | Segmentation prouvée par revue d'architecture et tests de non-franchissement |
| EF-05 | Fournir un environnement d'intégration iso-production | Environnement de recette disponible et conforme avant chaque bascule |

## 3. Exigences de sécurité et de souveraineté

| ID | Exigence | Critère d'acceptation vérifiable |
| --- | --- | --- |
| SEC-01 | Services cible qualifiés SecNumCloud 3.2 | Visa ANSSI en cours de validité pour chaque service au moment de la bascule |
| SEC-02 | Immunité au droit extraterritorial | Entité opératrice et hébergement non soumis à une législation extra-UE, attesté par la qualification |
| SEC-03 | Clés de chiffrement maîtrisées côté client | Le fournisseur n'a aucun accès aux clés (HSM souverain) ; rotation et révocation testées |
| SEC-04 | Chiffrement au repos et en transit | AES-256 au repos, TLS 1.3 en transit ; scan de conformité sans écart |
| SEC-05 | Journalisation et SIEM souverains | 100 % des événements de sécurité collectés, rétention conforme, alertes testées |
| SEC-06 | Gestion des accès et des identités | Authentification forte des agents, moindre privilège, revue des droits tracée |

## 4. Exigences RGPD

| ID | Exigence | Critère d'acceptation vérifiable |
| --- | --- | --- |
| RGPD-01 | Rôles sous-traitant / responsable et instructions documentées | DPA signé, registre des traitements à jour |
| RGPD-02 | Localisation des données en UE / France | Aucune donnée C3/C4 hors UE, vérifié par la cartographie des flux |
| RGPD-03 | Minimisation et durées de conservation | Politique de rétention appliquée, purge automatique testée |
| RGPD-04 | Droits des personnes (accès, rectification, effacement) | Procédures outillées, délai de réponse inférieur à un mois |
| RGPD-05 | Notification de violation | Procédure déclenchable en moins de 72 h, test d'incident réalisé |
| RGPD-06 | Sous-traitants ultérieurs maîtrisés | Liste validée, tous en UE, droit d'objection exerçable |

## 5. Exigences d'accessibilité PSH (RGAA)

Le référentiel applicable en France est le RGAA. Les exigences couvrent les interfaces usagers (portail) et les interfaces agents (écrans métier).

| ID | Exigence | Critère d'acceptation vérifiable |
| --- | --- | --- |
| ACC-01 | Conformité RGAA du portail usagers | Taux de conformité RGAA au moins égal à 95 %, audit RGAA fourni |
| ACC-02 | Conformité RGAA des interfaces agents | Même seuil, audit sur les écrans métier |
| ACC-03 | Navigation clavier complète | Tous les parcours réalisables au clavier, sans piège au focus, testé |
| ACC-04 | Compatibilité lecteurs d'écran | Parcours clés utilisables avec un lecteur d'écran (NVDA ou VoiceOver) |
| ACC-05 | Contrastes et redimensionnement | Contraste au moins 4,5:1, zoom à 200 % sans perte d'information ni de fonction |
| ACC-06 | Déclaration d'accessibilité | Page de déclaration conforme au modèle RGAA publiée en ligne |

## 6. Exigences de performance et de disponibilité

| ID | Exigence | Critère d'acceptation vérifiable |
| --- | --- | --- |
| PERF-01 | Disponibilité des téléservices | Mesure mensuelle au moins égale à 99,9 %, inscrite au SLA contractuel |
| PERF-02 | Absorption des pics déclaratifs | Tenue d'au moins 5 fois la charge nominale lors d'un test de charge |
| PERF-03 | Temps de réponse | p95 sous le seuil défini par service, mesuré en recette et en production |
| PERF-04 | Plan de reprise et de continuité (PRA/PCA) | RTO et RPO définis par criticité et testés par une bascule de secours réussie |

## 7. Exigences de réversibilité et d'exploitation

| ID | Exigence | Critère d'acceptation vérifiable |
| --- | --- | --- |
| REV-01 | Réversibilité contractuelle | Formats d'export standard et délais de restitution garantis au contrat ; test de sortie réalisé |
| REV-02 | Portabilité des données et des configurations | Export puis réimport validé sur un périmètre pilote |
| REV-03 | Documentation d'exploitation | Runbooks et plans d'exploitation fournis, à jour et revus |
| REV-04 | Transfert de compétences | Équipes formées et autonomes sur la cible, évalué en fin de P1 |

## 8. Modalités de recette

Chaque critère d'acceptation est vérifié par un moyen de preuve précis : audit (RGAA, SecNumCloud), test de charge (PERF), scan de conformité (chiffrement, segmentation), revue d'architecture, ou test documenté (réversibilité, PRA).

La recette est adossée aux jalons du plan de migration : les exigences SEC et RGPD sont contrôlées dès G1-G2, les exigences fonctionnelles et de performance à G3-G4, les exigences de réversibilité à G5. Une exigence dont le critère n'est pas prouvé bloque le passage du jalon concerné.
