# Cas 2 — Cartographie des exigences de souveraineté

As-of : 2026-12-06

EuroTech Corporation (fictive), équipementier automobile européen, opère sur 15 pays à dominante Afrique de l'Ouest, avec quatre fournisseurs cloud hérités des choix de chaque filiale. Ce document cartographie les exigences de souveraineté selon deux axes : par pays et par type de données.

Le constat central : il n'y a pas une exigence, mais une mosaïque. Les régimes vont du RGPD européen au régime restrictif du Nigeria, en passant par des lois nationales africaines d'application inégale. C'est cette **hétérogénéité**, et le risque de non-conformité que personne ne mesure, qui justifie une politique de gouvernance harmonisée.

## 1. EuroTech et le périmètre modélisé

**Profil** : équipementier automobile, siège et R&D en Europe, usines et marchés répartis sur 15 pays. Données de R&D stratégiques, données clients, données de production industrielle.

**15 pays retenus** (hypothèse de modélisation) :

- Afrique de l'Ouest (11) : Côte d'Ivoire, Sénégal, Nigeria, Ghana, Bénin, Togo, Burkina Faso, Mali, Niger, Guinée, Cap-Vert.
- Europe (2) : France (siège), Allemagne (R&D).
- Autres (2) : Maroc (hub industriel, Tanger), Cameroun (marché Afrique centrale).

**4 fournisseurs cloud** (multi-cloud hérité) : AWS, Microsoft Azure, Google Cloud, OVHcloud.

**4 familles de données** : R&D stratégique, données clients, production industrielle, RH et finance.

## 2. Cadre régional et international

Trois niveaux de règles se superposent :

- **CEDEAO** : l'[Acte additionnel A/SA.1/01/10 du 16 février 2010](https://www.ecowas.int/wp-content/uploads/2024/08/2010-vol.-56-FR-FEBURARY-2010.pdf) harmonise la protection des données dans l'espace ouest-africain et fixe les obligations des responsables de traitement.
- **Union africaine** : la [Convention de Malabo](https://au.int/sites/default/files/treaties/29560-sl-AFRICAN_UNION_CONVENTION_ON_CYBER_SECURITY_AND_PERSONAL_DATA_PROTECTION.pdf) (27 juin 2014), entrée en vigueur le 8 juin 2023, est le seul traité régional contraignant en matière de protection des données sur le continent.
- **Union européenne** : le RGPD s'applique au siège et à la R&D, et encadre les transferts sortants.

Point décisif : la plupart des pays africains ne bénéficient pas d'une décision d'adéquation de l'UE, et réciproquement. Les flux Europe-Afrique et inter-pays doivent donc s'appuyer sur des outils de transfert (clauses contractuelles types, garanties appropriées), au cas par cas.

## 3. Exigences par pays

| Pays | Cadre national | Autorité | Transfert transfrontalier | Exigence |
| --- | --- | --- | --- | --- |
| France | RGPD + loi Informatique et Libertés | CNIL | Libre dans l'UE/EEE, encadré hors UE | Élevée |
| Allemagne | RGPD + BDSG | BfDI et Länder | Idem UE | Élevée |
| Nigeria | NDPA 2023 + GAID 2025 | NDPC | Restrictif : CBDTI/SCC, pas d'adéquation US | Très élevée |
| Maroc | Loi 09-08 | CNDP | Autorisation préalable de la CNDP | Élevée |
| Côte d'Ivoire | Loi 2013-450 | ARTCI | Protection adéquate ou autorisation | Moyenne à élevée |
| Bénin | Code du numérique (loi 2017-20) | APDP | Encadré | Moyenne à élevée |
| Sénégal | Loi 2008-12 | CDP | Encadré | Moyenne |
| Ghana | Data Protection Act 2012 | Data Protection Commission | Encadré | Moyenne |
| Togo | Loi du 29 octobre 2019 | Instance de protection des données | Encadré | Moyenne |
| Burkina Faso | Loi 2004 | CIL | Encadré | Moyenne |
| Cap-Vert | Loi de protection des données | CNPD | Encadré | Moyenne |
| Mali | Loi de protection des données | APDP Mali | Encadré, application variable | Faible à moyenne |
| Niger | Loi de protection des données | Autorité nationale | Encadré, application variable | Faible à moyenne |
| Guinée | Loi de protection des données | Autorité nationale | Encadré, application variable | Faible à moyenne |
| Cameroun | Cadre cybersécurité, PDP naissante | ANTIC | Peu encadré | Faible |

## 4. Exigences par type de données

| Type de données | Sensibilité | Localisation et transfert | Exigence |
| --- | --- | --- | --- |
| R&D stratégique (plans, brevets, CAO) | Stratégique (secret des affaires) | Localisation UE au siège, accès restreint, pas de diffusion vers les filiales | Très élevée |
| Données clients (concessionnaires, particuliers) | Personnelle | Régie par la loi du pays du client ; transfert encadré | Variable selon le pays |
| Production industrielle (usines, IoT, qualité) | Opérationnelle | Localisation proche de l'usine pour la latence et la disponibilité | Moyenne |
| RH et salariés | Personnelle, parfois sensible | Loi du pays d'emploi ; données conservées localement | Moyenne à élevée |
| Financier et paiement | Sensible | Règles sectorielles (banques centrales) en plus de la loi données | Élevée |

Le croisement pays x type donne la véritable exigence : une donnée client nigériane cumule le régime restrictif du NDPA et la sensibilité des données personnelles ; une donnée de R&D reste gouvernée par le siège européen où qu'elle soit traitée.

## 5. Synthèse

Trois enseignements pour la gouvernance :

- **Les régimes sont hétérogènes.** De l'application stricte (RGPD, Nigeria) à l'application variable (Mali, Niger, Guinée, Cameroun), avec un socle régional commun (CEDEAO, Malabo) inégalement transposé.
- **Les points durs structurent la règle.** Le Nigeria (NDPA restrictif), le RGPD et la R&D stratégique fixent le plancher d'exigence le plus haut.
- **Gérer pays par pays ne tient pas à l'échelle de 15 pays.** La bonne réponse est une politique harmonisée alignée sur le plus exigeant, puis assouplie là où c'est permis, plutôt que 15 régimes parallèles.

## 6. Sources

- [CEDEAO — Acte additionnel A/SA.1/01/10 (Journal officiel, février 2010)](https://www.ecowas.int/wp-content/uploads/2024/08/2010-vol.-56-FR-FEBURARY-2010.pdf)
- [Union africaine — Convention de Malabo (texte et état des ratifications)](https://au.int/sites/default/files/treaties/29560-sl-AFRICAN_UNION_CONVENTION_ON_CYBER_SECURITY_AND_PERSONAL_DATA_PROTECTION.pdf)
- [Nigeria Data Protection Act 2023 et transferts transfrontaliers (ITIF)](https://itif.org/publications/2025/06/09/nigeria-cross-border-data-transfer-regulation/)
- [Côte d'Ivoire — loi 2013-450 et ARTCI (DLA Piper)](https://www.dlapiperdataprotection.com/index.html?c=CI&t=law)
- [Sénégal — loi 2008-12 (WIPO Lex)](https://www.wipo.int/wipolex/fr/legislation/details/6229)
