# Cas 1 — Note d'impact environnemental

As-of : 2026-12-04

La migration d'AWS vers OVHcloud améliore surtout l'empreinte eau et l'empreinte matérielle, et bénéficie d'un mix électrique français bas carbone ; l'efficacité énergétique (PUE) reste comparable entre les deux. La migration a aussi un **coût carbone ponctuel** (double run, provisionnement de matériel) à amortir sur la durée. Au bilan, le critère environnemental **conforte** la recommandation OVHcloud sans en être, à lui seul, le facteur décisif : c'est la conformité qui tranche, l'environnement qui renforce.

## 1. Périmètre et méthode

Quatre indicateurs sont retenus : l'efficacité énergétique du datacenter (PUE), l'efficacité de la consommation d'eau (WUE), l'empreinte matérielle (fabrication et fin de vie, scope 3) et le mix électrique.

Avertissement : les chiffres d'OVHcloud sont publics et audités (PUE calculé sur 12 mois, périmètre de 88 % des datacenters, conforme ISO 30134). Ceux des hyperscalers ne sont pas publiés au même niveau de détail par service et par région : la comparaison reste donc indicative, et porte sur des ordres de grandeur et des modèles d'exploitation, pas sur des mesures strictement équivalentes.

## 2. Ce que la migration change

| Indicateur | OVHcloud (publié) | Effet attendu de la migration |
| --- | --- | --- |
| PUE | ~1,26 sur 12 mois | Comparable aux meilleurs datacenters AWS : pas de gain net franc |
| WUE | ~0,30 L/kWh, watercooling sans climatisation | Gain net : refroidissement par eau, consommation d'eau très basse |
| Empreinte matérielle | Serveurs fabriqués en propre, 100 % démontés en fin de vie, 20-30 % de composants réemployés/an, durée de vie >= 5 ans | Gain net : circularité et allongement de la durée de vie du matériel |
| Mix électrique | ~91 % d'énergie bas carbone, datacenters FR sur réseau à faible intensité carbone | Gain : électricité française peu carbonée |

Ces gains sont à mettre en regard d'un **coût ponctuel** : pendant la migration, le double run fait tourner deux environnements en parallèle, et la cible nécessite du matériel provisionné. Ce surcoût carbone de transition s'amortit en général en quelques mois d'exploitation sur la cible plus sobre.

## 3. Leviers d'éco-conception et poids dans la recommandation

La migration est l'occasion d'appliquer des leviers d'éco-conception qui réduisent l'empreinte au-delà du seul changement de fournisseur :

- **Right-sizing** : dimensionner au plus juste, supprimer les ressources sur-provisionnées héritées d'AWS.
- **Élasticité sur les pics** : monter en charge pour les périodes déclaratives, redescendre ensuite, plutôt que dimensionner en permanence pour le pic.
- **Allongement de la durée de vie** : tirer parti du réemploi matériel et de la durée de vie >= 5 ans de la cible.
- **Sobriété applicative** : profiter de la migration pour décommissionner les applications et données obsolètes.

**Poids dans la recommandation** : l'environnement conforte le choix d'OVHcloud (eau, matériel, électricité bas carbone), mais il n'est pas le critère décisif — ce rôle revient à la conformité et à l'immunité juridique. Il ajoute un argument cohérent avec les obligations d'éco-conception d'une administration publique, sans renverser la hiérarchie des critères.

## 4. Sources

- [OVHcloud — Cloud durable (indicateurs PUE, WUE, mix énergétique)](https://www.ovhcloud.com/fr/about-us/sustainable-cloud/)
- [OVHcloud — press kit sustainability](https://corporate.ovhcloud.com/en/newsroom/press-kit/sustainability/)
- [OVHcloud — environment (PUE audité sur 12 mois, ISO 30134)](https://corporate.ovhcloud.com/en/sustainability/environment/)

Les chiffres varient légèrement selon les publications d'OVHcloud (PUE ~1,24 à 1,29, WUE ~0,30 à 0,37) ; ils sont donnés ici en ordre de grandeur.
