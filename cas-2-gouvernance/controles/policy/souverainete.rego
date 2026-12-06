package main

import rego.v1

# Controles automatises de conformite - Politique de gouvernance multi-cloud EuroTech
# Chaque charge (workload) est decrite par un document JSON/YAML :
#   id, data_class (S|P|O|F), country, provider, region,
#   encryption {enabled, keys}, cross_border {enabled, instrument, destination}
# Les regles ci-dessous refusent (deny) toute charge non conforme a la politique.

# Regions considerees comme UE (eligibles classe S)
eu_regions := {"eu-west-1", "eu-west-3", "eu-central-1", "fr-par", "de-fra"}

# Fournisseurs souverains qualifies (classe S)
sovereign_providers := {"ovhcloud"}

# C1 - toute charge doit porter une classe de donnees
deny contains msg if {
	not input.data_class
	msg := sprintf("%s : classe de donnees manquante (tag data_class requis)", [input.id])
}

# C2 - le chiffrement doit etre active
deny contains msg if {
	not input.encryption.enabled
	msg := sprintf("%s : chiffrement non active", [input.id])
}

# C3 - les cles ne doivent jamais etre gerees par le fournisseur
deny contains msg if {
	input.encryption.keys == "provider"
	msg := sprintf("%s : cles de chiffrement gerees par le fournisseur (interdit)", [input.id])
}

# C4 - une donnee strategique (S) doit etre hebergee en UE
deny contains msg if {
	input.data_class == "S"
	not eu_regions[input.region]
	msg := sprintf("%s : donnee strategique (S) hors region UE (%s)", [input.id, input.region])
}

# C5 - une donnee strategique (S) doit etre chez un fournisseur souverain
deny contains msg if {
	input.data_class == "S"
	not sovereign_providers[input.provider]
	msg := sprintf("%s : donnee strategique (S) chez un fournisseur non souverain (%s)", [input.id, input.provider])
}

# C6 - une donnee strategique (S) ne peut pas sortir de l'UE
deny contains msg if {
	input.data_class == "S"
	input.cross_border.enabled
	msg := sprintf("%s : donnee strategique (S) ne peut pas faire l'objet d'un transfert transfrontalier", [input.id])
}

# C7 - tout transfert transfrontalier exige un instrument juridique
deny contains msg if {
	input.cross_border.enabled
	not input.cross_border.instrument
	msg := sprintf("%s : transfert transfrontalier sans instrument juridique", [input.id])
}

# C8 - au Nigeria, un transfert sortant exige un CBDTI approuve par la NDPC
deny contains msg if {
	input.country == "NG"
	input.cross_border.enabled
	input.cross_border.instrument != "CBDTI"
	msg := sprintf("%s : transfert hors Nigeria sans CBDTI (NDPC)", [input.id])
}
