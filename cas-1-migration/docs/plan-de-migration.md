# Cas 1 — Plan de migration par phases

As-of : 2026-12-04

Migration du SI de l'ANFP d'AWS vers OVHcloud sur **18 mois, en 5 phases**. Principe directeur : migrer le socle transverse d'abord, le noyau pivot (référentiels et bases citoyens) en dernier, chaque bascule en double run avec réversibilité testée. Aucune interruption n'est tolérée sur les téléservices usagers, ce qui impose de basculer la chaîne déclarative hors période de déclaration.

## 1. Principes de migration

- **Reprise des clés d'abord.** La maîtrise des clés de chiffrement côté client (HSM souverain) est installée avant toute donnée : c'est le prérequis d'immunité.
- **Socle avant applications.** IAM, SIEM, API gateway et sauvegarde conditionnent tout le reste et migrent en premier.
- **Double run.** Chaque application tourne en parallèle sur AWS et sur la cible pendant une période de vérification, avant bascule définitive.
- **Bascule progressive, hors pics.** La chaîne déclarative et le paiement basculent hors période déclarative, par lots, jamais en big bang.
- **Noyau pivot en dernier.** Les référentiels et bases citoyens, dont dépendent tous les métiers, migrent une fois la cible éprouvée.
- **Réversibilité à chaque étape.** Tant qu'une phase n'est pas validée, le retour sur AWS reste possible.

## 2. Feuille de route par phases

> Diagramme (voir le document en ligne) : feuille de route des 5 phases sur 18 mois, chacune close par un jalon de passage G1 à G5. La phase P4 (noyau pivot + décommissionnement) est la plus risquée.

## 3. Détail des phases

| Phase | Période | Périmètre | Jalon de sortie |
| --- | --- | --- | --- |
| P0 — Préparation | M0-M3 | Landing zone souveraine, reprise des clés (HSM), environnements, formation des équipes | **G1** : zone cible validée et clés maîtrisées côté client |
| P1 — Socle transverse | M3-M6 | IAM, SIEM, API gateway, sauvegarde, GED | **G2** : socle opérationnel sur la cible |
| P2 — Métier non pivot | M6-M10 | Calcul et liquidation, contrôle fiscal et datamining (C4 isolable) | **G3** : métier basculé en double run validé |
| P3 — Déclaratif et paiement | M10-M14 | Portail déclaratif, recouvrement et paiement (zéro interruption, hors période déclarative) | **G4** : téléservices basculés sans coupure |
| P4 — Noyau pivot et sortie | M14-M18 | Référentiels et bases citoyens, puis décommissionnement d'AWS et bilan | **G5** : pivot basculé, AWS décommissionné, réversibilité testée |

## 4. Gestion des risques

| Risque | Probabilité | Impact | Mitigation |
| --- | --- | --- | --- |
| Perte ou corruption de données à la bascule | Faible | Critique | Double run, réconciliation avant bascule, sauvegardes réversibles |
| Interruption des téléservices | Moyenne | Critique | Bascule hors période déclarative, par lots, fenêtres planifiées |
| Dépassement de budget ou de délai | Moyenne | Élevé | Phasage, jalons go/no-go, périmètre figé par phase |
| Perte de compétences (équipes hors AWS) | Élevée | Élevé | Formation en P0, accompagnement, documentation cible |
| Performance insuffisante sur les pics | Moyenne | Élevé | Tests de charge avant G3 et G4, dimensionnement avec marge |
| Réversibilité non assurée | Faible | Élevé | Maintien d'AWS jusqu'à G5, test de retour arrière à chaque phase |

Les deux risques critiques (données, interruption) sont traités par le double run et le calendrier de bascule ; le risque de compétences, le plus probable, est anticipé dès la phase P0.

## 5. Critères de go/no-go et réversibilité

**Conditions de passage (go)** — une phase ne bascule définitivement que si :

- la réconciliation des données entre AWS et la cible est sans écart ;
- les tests fonctionnels et de charge (pour P3 et P4) sont au vert ;
- la supervision et les sauvegardes sont opérationnelles sur la cible ;
- aucun incident bloquant n'est ouvert sur le périmètre de la phase.

**En cas de no-go** : la phase reste en double run, le trafic retourne sur AWS, l'écart est corrigé, puis le jalon est repassé. Aucune donnée n'est supprimée côté AWS avant le jalon G5.

**Réversibilité** : AWS est maintenu en secours jusqu'au décommissionnement final (G5). Un test de retour arrière est exécuté à chaque phase pour garantir qu'un repli reste possible sans perte.
