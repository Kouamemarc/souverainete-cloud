# Cas 2 — Contrôles automatisés de conformité

As-of : 2026-12-06

Les contrôles traduisent la politique de gouvernance en **policy-as-code** : 8 règles écrites en Rego, exécutables avec OPA et Conftest, qui refusent automatiquement toute charge non conforme (classe, chiffrement, clés, localisation, transferts). Le principe est démontré sur deux exemples : une charge conforme (aucun refus) et une charge non conforme (refus ciblés). C'est la partie optionnelle du sujet (Rego + Conftest + jeux de tests).

> Les fichiers exécutables sont dans `cas-2-gouvernance/controles/` (policy, tests, exemples, README).

## 1. Principe et insertion dans la chaîne

Chaque charge (workload) est décrite par un document : classe de donnée, pays, fournisseur, région, chiffrement, transfert. Les contrôles évaluent ce document et renvoient zéro ou plusieurs refus.

Ils s'exécutent à trois moments :

- **En CI/CD**, avant déploiement : un plan non conforme bloque la livraison.
- **À l'admission**, au déploiement sur la plateforme, comme garde-fou.
- **En scan périodique** de l'existant, pour détecter une dérive sur les charges déjà en production.

Mêmes règles aux trois moments : la politique est unique et vérifiable de bout en bout.

## 2. Les 8 contrôles

| ID | Contrôle | Règle appliquée | Cas concerné |
| --- | --- | --- | --- |
| C1 | Classe obligatoire | Toute charge porte un tag `data_class` | Toutes |
| C2 | Chiffrement actif | `encryption.enabled` doit être vrai | Toutes |
| C3 | Maîtrise des clés | Les clés ne sont jamais `provider` | Toutes |
| C4 | Localisation stratégique | Classe S hébergée en région UE | Classe S |
| C5 | Fournisseur souverain | Classe S chez un fournisseur souverain | Classe S |
| C6 | Pas de sortie de la classe S | Classe S interdite de transfert transfrontalier | Classe S |
| C7 | Instrument de transfert | Tout transfert exige un instrument juridique | Transferts |
| C8 | CBDTI Nigeria | Transfert hors Nigeria exige un CBDTI (NDPC) | Pays = NG |

Un refus bloque la charge et nomme la règle violée, ce qui rend chaque écart traçable et corrigible.

## 3. Démonstration

| Charge | Profil | Verdict |
| --- | --- | --- |
| `conforme.json` | Classe S, OVHcloud, région FR, clés Groupe, pas de transfert | Conforme : 0 refus |
| `non_conforme.json` | Classe P, Nigeria, AWS, clés fournisseur, transfert sous SCC | Non conforme : 2 refus |

Les deux refus sur la charge non conforme : clés de chiffrement gérées par le fournisseur (C3), et transfert hors Nigeria sans CBDTI (C8).

Précision d'honnêteté : la logique des règles a été validée sur ces deux exemples, mais le binaire Conftest/OPA n'a pas pu être exécuté dans l'environnement de rédaction (accès réseau restreint). L'exécution de référence se fait avec les commandes de la section suivante, côté poste de travail.

## 4. Livraison et exécution

Fichiers livrés (dossier `controles`) :

- `policy/souverainete.rego` : les 8 contrôles.
- `policy/souverainete_test.rego` : les jeux de tests unitaires.
- `examples/conforme.json` et `examples/non_conforme.json` : charges d'exemple.
- `README.md` : modèle d'entrée et commandes.

Commandes :

```
opa test policy/ -v
conftest test examples/non_conforme.json -p policy/
```

Extrait (contrôle C8, CBDTI Nigeria) :

```rego
deny contains msg if {
    input.country == "NG"
    input.cross_border.enabled
    input.cross_border.instrument != "CBDTI"
    msg := sprintf("%s : transfert hors Nigeria sans CBDTI (NDPC)", [input.id])
}
```

Ces contrôles alimentent l'audit de conformité continue et le tableau de bord de pilotage.
