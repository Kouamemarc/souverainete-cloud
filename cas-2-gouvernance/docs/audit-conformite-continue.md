# Cas 2 — Audit de conformité continue

As-of : 2026-12-06

L'audit de conformité est **continu**, pas annuel : une boucle qui détecte, corrige et prouve en permanence, alimentée par les contrôles automatisés, le registre des flux et le tableau de bord. L'objectif est que toute non-conformité soit visible et traitée sans attendre une revue périodique — c'est ce qui répond au risque de l'énoncé : une non-conformité que personne ne mesure.

## 1. Principe et objet

Sur 15 pays aux régimes mouvants, une revue annuelle laisse passer des mois de non-conformité. L'audit continu confronte en permanence l'état réel à la politique.

Son périmètre : les charges déployées (classe, localisation, chiffrement, clés), les flux transfrontaliers inscrits au registre, et les évolutions réglementaires (une loi nationale, une réforme CEDEAO ou Malabo qui change une règle). Il ne remplace pas l'audit externe périodique : il le prépare et réduit sa charge, parce que les écarts sont déjà tracés et corrigés.

## 2. Le cycle d'audit continu

> Diagramme (voir le document en ligne) : boucle de 5 étapes qui se referme sur elle-même.

Cinq étapes : **Collecter** (les charges) → **Évaluer** (via Rego) → **Détecter** (les écarts) → **Remédier** (et corriger) → **Prouver** (et reporter) → retour au début. La collecte alimente l'évaluation par les contrôles Rego, les écarts détectés déclenchent une remédiation, et la preuve remonte au tableau de bord avant que la boucle reprenne.

## 3. Cadence et responsabilités

| Activité | Fréquence | Responsable | Preuve produite |
| --- | --- | --- | --- |
| Contrôles automatisés (Rego) | À chaque déploiement + scan quotidien | Filiale | Journal des refus |
| Revue du registre des flux | Hebdomadaire | Zone | Registre à jour, écarts listés |
| Revue des écarts et remédiation | Hebdomadaire | Zone + Filiale | Plan d'action, tickets clos |
| Veille réglementaire | Mensuelle | Groupe | Note d'impact, politique mise à jour |
| Revue de conformité direction | Trimestrielle | Groupe | Tableau de bord commenté |
| Audit externe | Annuel | Groupe | Rapport d'audit |

## 4. Gestion des écarts

Un écart détecté est qualifié par gravité, puis traité dans un délai borné avec escalade si besoin.

| Gravité | Exemple | Délai de remédiation | Escalade |
| --- | --- | --- | --- |
| Critique | Donnée S hors UE, clés chez le fournisseur, transfert NG sans CBDTI | 48 h, gel possible de la charge | Groupe + direction |
| Majeure | Donnée P hors zone sans instrument, chiffrement absent | 10 jours | Zone |
| Mineure | Classe manquante, registre incomplet | 30 jours | Filiale |

Tant qu'un écart critique n'est pas corrigé, la charge concernée peut être suspendue. Chaque écart est tracé de la détection à la clôture, ce qui fournit la preuve attendue par l'audit.

## 5. Preuve et reporting

Les preuves vivent là où elles sont produites : journaux des contrôles automatisés, registre des flux, tickets de remédiation. Elles ne sont pas recopiées, mais tracées et horodatées, pour qu'un auditeur remonte à la source.

Le **tableau de bord de pilotage** consolide l'état pour la direction (conformité par pays et par classe, écarts ouverts, flux à risque). Les **contrôles automatisés** en sont le capteur de premier niveau, et la **politique de gouvernance** est révisée quand un écart récurrent ou une évolution réglementaire le justifie. La boucle se referme : la preuve d'aujourd'hui informe la règle de demain.
