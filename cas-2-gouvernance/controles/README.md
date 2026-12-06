# Contrôles automatisés de conformité — Cas 2 (EuroTech)

Policy-as-code en Rego, exécutable avec Conftest et OPA. Les règles traduisent la
politique de gouvernance multi-cloud : classification, chiffrement, maîtrise des clés,
localisation de la classe stratégique, et transferts transfrontaliers (dont CBDTI Nigeria).

## Arborescence

```
policy/souverainete.rego        # les 8 contrôles (deny)
policy/souverainete_test.rego   # jeux de tests unitaires
examples/conforme.json          # charge conforme (0 refus attendu)
examples/non_conforme.json      # charge non conforme (refus attendus)
```

## Modèle d'entrée (une charge / workload)

```json
{
  "id": "wl-rd-01",
  "data_class": "S|P|O|F",
  "country": "FR|NG|CI|...",
  "provider": "ovhcloud|aws|azure|gcp",
  "region": "fr-par|eu-west-1|us-east-1|...",
  "encryption": { "enabled": true, "keys": "group|zone|provider" },
  "cross_border": { "enabled": true, "instrument": "SCC|CBDTI", "destination": "FR" }
}
```

## Exécuter

Tests unitaires (OPA) :

```
opa test policy/ -v
```

Vérification des exemples (Conftest) :

```
conftest test examples/conforme.json -p policy/
conftest test examples/non_conforme.json -p policy/
```

Installation : binaires officiels OPA (`open-policy-agent/opa`) et Conftest
(`open-policy-agent/conftest`). Les règles utilisent `import rego.v1`
(compatibles OPA ≥ 0.59 et OPA 1.x).

## Résultat attendu

- `conforme.json` : aucun refus.
- `non_conforme.json` : refus sur les clés gérées par le fournisseur et sur le
  transfert hors Nigeria sans CBDTI.
