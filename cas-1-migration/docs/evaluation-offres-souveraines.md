# Cas 1 — Évaluation des offres souveraines

As-of : 2026-12-04

Évaluation des offres cloud souveraines qualifiées SecNumCloud, confrontées aux besoins de l'ANFP (cas 1) : 51 applications critiques, 99,9 % de disponibilité, pics déclaratifs, budget contraint.

**Avertissement méthodologique** : la qualification SecNumCloud porte sur un **service nommé**, pas sur une entreprise. L'ANSSI délivre le Visa à une offre précise (par exemple « Hosted Private Cloud powered by VMware » d'OVHcloud), dans des datacenters donnés. Toute présélection doit être vérifiée sur le [catalogue officiel de l'ANSSI](https://cyber.gouv.fr/prestataires-de-services-dinformatique-en-nuage-secnumcloud), et non sur une plaquette commerciale. Les statuts ci-dessous sont arrêtés au 6 décembre 2026.

## 1. Panorama du marché souverain

Au 19 mars 2026, un rapport parlementaire recensait 17 prestataires qualifiés SecNumCloud, contre une poignée deux ans plus tôt. La qualification est valable 3 ans, avec un audit de surveillance tous les 18 mois.

| Offre | Actionnariat | Statut SecNumCloud | Type | Techno sous-jacente |
| --- | --- | --- | --- | --- |
| 3DS Outscale | Dassault Systèmes | Qualifié | IaaS (+ GPU) | Propre, française |
| OVHcloud | Français (coté) | Qualifié (VMware, Bare Metal Pod, SNC Cloud Platform depuis sept. 2026) | IaaS / PaaS | Propre, française |
| Cloud Temple | Français | Qualifié | IaaS / PaaS | Propre, française |
| Numspot | Docaposte, Bpifrance, Dassault, Bouygues Telecom | Qualifié (IaaS, sept. 2026) | IaaS | Base techno Outscale |
| S3NS | Thales + Google | Qualifié (IaaS, déc. 2025) | IaaS | Techno Google sous licence, structure immunisée |
| Worldline / Oodrive / Whaller / Cegedim | Français | Qualifiés | IaaS / SaaS spécialisés | Propre |
| Bleu | Capgemini + Orange (techno Microsoft) | En cours (vise fin 2026) | IaaS / PaaS / CaaS | Techno Microsoft sous licence |
| Scaleway, Orange Business, SFR | Français | En cours | IaaS | Propre |

Point d'attention : Numspot, S3NS et Bleu reposent sur des briques d'autres fournisseurs (Outscale, Google, Microsoft). Pour S3NS et Bleu, c'est une structure censée immuniser la techno américaine ; la qualification ANSSI, quand elle est obtenue, est ce qui valide cette immunité.

## 2. Grille d'évaluation face aux besoins du cas 1

Évaluation des offres qualifiées les plus pertinentes, au regard des besoins de l'ANFP (étendue applicative, pics, immunité, maturité).

| Offre | Qualification | Étendue IaaS / PaaS | Scalabilité / pics | Immunité (techno) | Adéquation cas 1 |
| --- | --- | --- | --- | --- | --- |
| OVHcloud | Qualifié (3 offres) | Large : IaaS, PaaS, GPU | Élevée (SNC Cloud Platform type cloud public) | Forte (techno propre FR) | Élevée |
| 3DS Outscale | Qualifié | IaaS + GPU | Bonne | Forte (techno propre FR) | Élevée |
| Cloud Temple | Qualifié | IaaS / PaaS | Moyenne à bonne | Forte (techno propre FR) | Moyenne à élevée |
| Numspot | Qualifié (IaaS) | IaaS, PaaS en montée | À vérifier (offre jeune) | Forte (base Outscale FR) | Moyenne |
| S3NS | Qualifié (IaaS) | IaaS, services Google | Élevée (techno Google) | Sous licence Google, immunité validée par la qualif | Moyenne (dépendance techno US à peser) |

Lecture : pour un SI de 51 applications avec des besoins PaaS (calcul, datamining) et de forts pics, l'étendue de services et la scalabilité départagent autant que la qualification elle-même, acquise pour toutes ces lignes.

## 3. Présélection pour le chiffrage

**Shortlist à instruire dans l'analyse comparative** (2 offres principales + 1 challenger) :

1. **OVHcloud** — l'étendue de services (IaaS, PaaS, GPU), la scalabilité de SNC Cloud Platform et la maturité en font le candidat le plus complet pour un SI de 51 applications avec pics.
2. **3DS Outscale** — techno française, qualifié de longue date, GPU SecNumCloud ; solide alternative, surtout sur l'IaaS et le calcul.
3. **Cloud Temple** (challenger) — IaaS/PaaS qualifié, à chiffrer pour pression concurrentielle sur le prix.

**À écarter ou surveiller** :

- **S3NS** : techniquement riche mais dépendance à la techno Google ; à ne retenir que si l'immunité par qualification est jugée suffisante par le commanditaire.
- **Numspot** : offre jeune, étendue PaaS en construction ; à reconsidérer si le besoin se limite à l'IaaS.
- **Bleu** : en cours de qualification (visée fin 2026) ; ne peut pas être retenu tant que le Visa n'est pas délivré, car la doctrine Cloud au centre exige la qualification effective.

Prochaine étape : chiffrer OVHcloud et Outscale (et Cloud Temple en comparaison) dans l'analyse coût / bénéfice / risque, face au maintien sur AWS.

## 4. Sources

- [ANSSI — prestataires qualifiés SecNumCloud](https://cyber.gouv.fr/prestataires-de-services-dinformatique-en-nuage-secnumcloud)
- [ANSSI — solutions en cours de qualification](https://cyber.gouv.fr/offre-de-service/solutions-certifiees-et-qualifiees/services-de-securite-evalue/solutions-en-cours-de-qualification/prestataires-secnumcloud/)
- [OVHcloud — offres qualifiées SecNumCloud](https://www.ovhcloud.com/fr/secnumcloud/)
- [Legiscope — SecNumCloud, prestataires qualifiés 2026](https://www.legiscope.com/blog/certification-secnumcloud-anssi.html)
- [Qovery — comparatif Numspot / OVHcloud / Scaleway / Outscale (oct. 2026)](https://www.qovery.com/blog/numspot-ovhcloud-scaleway-secnumcloud-sovereign-cloud-comparison)
- [Leto — Bleu vise une qualification fin 2026](https://www.leto.legal/news/bleu-secnumcloud-qualification-reportee-fin-2026)
- [Journal du Net — comparatif clouds souverains IA](https://www.journaldunet.com/cloud/1541471-comparatif-des-clouds-souverains-dans-l-ia-ovhcloud-se-demarque/)
