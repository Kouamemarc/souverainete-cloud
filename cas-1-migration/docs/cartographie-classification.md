# Cas 1 — Cartographie et classification des données

As-of : 2026-12-02

**Hypothèse de modélisation.** L'énoncé cite le calcul fiscal, les bases de données de citoyens et le paiement en ligne : on modélise donc une **administration fiscale fictive**, l'Agence nationale des finances publiques (ANFP), qui recouvre l'impôt des particuliers et des entreprises. Cette hypothèse structure tout le cas ; elle est à confirmer avec le commanditaire (formateurs).

Ce document cartographie l'existant avant la migration d'AWS vers un cloud souverain : inventaire applicatif, classification des données par sensibilité, flux, et localisation physique et logique de chaque donnée. Il répond à la règle de l'énoncé : on ne migre pas ce qu'on n'a pas cartographié.

## 1. L'organisation modélisée

L'**ANFP** (fictive) gère la déclaration, le calcul, le recouvrement et le contrôle de l'impôt pour les particuliers et les entreprises. Son SI compte **51 applications critiques**, aujourd'hui hébergées chez AWS (région Paris, eu-west-3), à migrer vers une offre souveraine.

Volumétrie et contraintes retenues pour le modèle :

- **Usagers** : environ 40 millions de foyers fiscaux et 5 millions d'entreprises.
- **Disponibilité** : 99,9 % exigée, soit au plus ~8,8 h d'indisponibilité par an.
- **Pics de charge** : périodes déclaratives (avril-juin) et échéances de paiement.
- **Interruption de service** : aucune tolérée sur les téléservices usagers.
- **Sécurité** : niveau au moins équivalent après migration ; budget contraint.

Ces paramètres sont des hypothèses de travail, dimensionnées pour rester crédibles sans préjuger des chiffres réels d'une administration existante.

## 2. Inventaire applicatif

Les 51 applications sont regroupées en six domaines fonctionnels. La criticité combine sensibilité des données et exigence de disponibilité.

| Domaine | Applis | Exemples | Données traitées | Criticité |
| --- | --- | --- | --- | --- |
| Déclaratif en ligne | 8 | Portail particuliers, espace pro, authentification, messagerie sécurisée, dépôt de pièces | Identifiants, déclarations, pièces jointes | Haute (exposition Internet, pics) |
| Calcul et liquidation | 10 | Moteurs IR, IS, TVA, taxes foncières, simulateurs, contrôle de cohérence | Revenus, patrimoine, barèmes | Haute |
| Recouvrement et paiement | 8 | Paiement CB, prélèvement SEPA, échéanciers, remboursements, interface bancaire | Coordonnées bancaires, transactions | Très haute (flux financiers) |
| Référentiels et bases citoyens | 7 | Référentiel particuliers, entreprises (SIREN), comptes fiscaux, historique | Identité, adresses, comptes fiscaux | Très haute (données pivots) |
| Contrôle fiscal et décisionnel | 6 | Datamining de ciblage, détection de fraude, échanges internationaux (CRS/FATCA), entrepôt décisionnel | Données de masse croisées, scores de risque | Très haute (régalien) |
| Socle transverse | 12 | IAM, GED, signature, API gateway, SIEM, sauvegarde, éditique, ordonnancement | Journaux, secrets, métadonnées | Haute (support de tout le SI) |

Total : 51 applications. Les deux domaines les plus sensibles, paiement et contrôle fiscal, concentrent le risque juridique et conditionnent le choix d'hébergement.

## 3. Classification des données par sensibilité

Quatre niveaux, alignés sur la doctrine Cloud au centre : dès le niveau C3, l'hébergement qualifié SecNumCloud devient requis.

| Niveau | Catégorie | Exemples | Régime applicable | Hébergement cible |
| --- | --- | --- | --- | --- |
| C1 | Publique / ouverte | Barèmes, formulaires vierges, données open data | Aucune contrainte spécifique | Indifférent |
| C2 | Interne / restreinte | Journaux techniques anonymisés, documentation interne | Sécurité standard, RGPD si indirect | Cloud UE |
| C3 | Sensible | Identité et revenus des citoyens, données économiques des entreprises, coordonnées bancaires | RGPD + doctrine Cloud au centre | SecNumCloud requis |
| C4 | Hautement sensible / régalien | Scores de ciblage, détection de fraude, échanges internationaux, données croisées de masse | RGPD + Cloud au centre + cloisonnement renforcé | SecNumCloud + isolation |

La majorité des applications des domaines référentiels, paiement et contrôle traitent des données C3 ou C4 : elles tombent sous l'obligation SecNumCloud. Seuls l'open data et quelques journaux anonymisés échappent à cette exigence.

## 4. Cartographie des flux

> Diagramme (voir le document en ligne) : cartographie des flux en 4 couches. Tous les flux externes (usagers, entreprises, banques via DSP2, administrations partenaires) entrent par le portail et l'API gateway en DMZ, puis descendent vers les applicatifs métier (calcul & liquidation, recouvrement & paiement, contrôle fiscal & décisionnel), qui s'appuient tous sur les référentiels et bases citoyens. Un socle transverse (IAM, SIEM, GED, sauvegarde, API gateway) soutient l'ensemble. Le périmètre est hébergé sur AWS eu-west-3 aujourd'hui, cible : cloud souverain SecNumCloud.

Ce noyau de données pivots, classé C3/C4, est le point le plus sensible de la migration.

## 5. Localisation physique et logique

La localisation physique est l'emplacement géographique et juridique de l'hébergement ; la localisation logique est la zone réseau et le cloisonnement. La reprise des clés de chiffrement côté client est la condition pour que la localisation n'expose pas au droit extraterritorial.

| Entrepôt / donnée | Niveau | Physique (actuel → cible) | Logique (zone) | Clés de chiffrement |
| --- | --- | --- | --- | --- |
| Référentiels et comptes fiscaux | C3 | AWS eu-west-3 → SecNumCloud (FR) | Zone données interne | HSM souverain, clés reprises côté client |
| Données de paiement et bancaires | C3 | AWS eu-west-3 → SecNumCloud | Zone paiement cloisonnée | Chiffrement + tokenisation, clés client |
| Contrôle fiscal et datamining | C4 | AWS eu-west-3 → SecNumCloud isolé | Zone décisionnel isolée | HSM dédié, accès restreint |
| Déclarations et pièces usagers | C3 | AWS eu-west-3 → SecNumCloud | Zone applicative / stockage objet | Chiffrement au repos et en transit |
| Journaux et SIEM | C2 | AWS eu-west-3 → cloud UE / SecNumCloud | Zone supervision | Chiffrement, rétention conforme |
| Open data et barèmes | C1 | AWS / CDN → indifférent | Zone publique | Non requis |

Point clé : tant que les clés sont gérées par le fournisseur, la localisation en France ne suffit pas ; la maîtrise des clés côté client est un prérequis d'immunité.

## 6. Ce que la cartographie impose à la migration

- **SecNumCloud sur le cœur du SI.** La quasi-totalité des applications traite des données C3 ou C4 : la cible doit être qualifiée SecNumCloud.
- **Maîtrise des clés.** Reprendre les clés de chiffrement côté client (HSM souverain) est un prérequis.
- **Flux à zéro interruption.** Le portail déclaratif et la chaîne de paiement (DSP2) ne tolèrent aucune coupure : bascule progressive, trafic dédoublé et réversibilité testée.
- **Noyau pivot en point dur.** Les référentiels et bases citoyens alimentent tous les métiers : leur migration est la plus risquée et doit être préparée en dernier.
- **Socle transverse d'abord.** IAM, SIEM, API gateway et sauvegarde conditionnent tout le reste.
