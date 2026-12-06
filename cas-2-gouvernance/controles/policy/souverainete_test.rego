package main

import rego.v1

# Jeux de tests des controles de conformite (executables avec `opa test` ou `conftest verify`)

workload_conforme := {
	"id": "wl-rd-01",
	"data_class": "S",
	"country": "FR",
	"provider": "ovhcloud",
	"region": "fr-par",
	"encryption": {"enabled": true, "keys": "group"},
	"cross_border": {"enabled": false},
}

test_charge_conforme_aucun_refus if {
	count(deny) == 0 with input as workload_conforme
}

test_classe_manquante_refusee if {
	some msg in deny with input as json.remove(workload_conforme, ["data_class"])
	contains(msg, "classe de donnees manquante")
}

test_cles_fournisseur_refusees if {
	wl := json.patch(workload_conforme, [{"op": "replace", "path": "/encryption/keys", "value": "provider"}])
	some msg in deny with input as wl
	contains(msg, "cles de chiffrement gerees par le fournisseur")
}

test_strategique_hors_ue_refusee if {
	wl := json.patch(workload_conforme, [{"op": "replace", "path": "/region", "value": "us-east-1"}])
	some msg in deny with input as wl
	contains(msg, "hors region UE")
}

test_strategique_fournisseur_non_souverain_refuse if {
	wl := json.patch(workload_conforme, [{"op": "replace", "path": "/provider", "value": "aws"}])
	some msg in deny with input as wl
	contains(msg, "fournisseur non souverain")
}

test_nigeria_sans_cbdti_refuse if {
	wl := {
		"id": "wl-cli-ng",
		"data_class": "P",
		"country": "NG",
		"provider": "aws",
		"region": "eu-west-1",
		"encryption": {"enabled": true, "keys": "zone"},
		"cross_border": {"enabled": true, "instrument": "SCC", "destination": "FR"},
	}
	some msg in deny with input as wl
	contains(msg, "sans CBDTI")
}

test_nigeria_avec_cbdti_accepte if {
	wl := {
		"id": "wl-cli-ng",
		"data_class": "P",
		"country": "NG",
		"provider": "aws",
		"region": "eu-west-1",
		"encryption": {"enabled": true, "keys": "zone"},
		"cross_border": {"enabled": true, "instrument": "CBDTI", "destination": "FR"},
	}
	count(deny) == 0 with input as wl
}
