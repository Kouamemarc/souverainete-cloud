# Cas 1 — Grille d'audit des contrats AWS

As-of : 2026-12-02

Audit clause par clause des contrats AWS en vigueur, en vue de la migration du cas 1. Documents publics audités : [AWS Customer Agreement](https://aws.amazon.com/agreement/), [AWS GDPR Data Processing Addendum](https://aws.amazon.com/compliance/gdpr), [AWS Service Terms](https://aws.amazon.com/service-terms/), [liste des sous-traitants](https://aws.amazon.com/compliance/sub-processors/) et [page CLOUD Act d'AWS](https://aws.amazon.com/compliance/cloud-act).

**Échelle de conformité** : Conforme (répond à l'exigence) · Partiel (répond au RGPD mais pas à l'exigence de souveraineté) · Non conforme (incompatible avec l'exigence d'immunité extraterritoriale).

**Verdict d'ensemble** : les contrats AWS sont solides au regard du RGPD, mais ne peuvent pas satisfaire l'exigence d'immunité au droit extraterritorial pour les données C3/C4, car AWS reste soumis à la juridiction américaine.

## 1. Grille d'audit clause par clause

| Thème / clause | Ce que prévoit AWS | Exigence | Conformité | Risque et action |
| --- | --- | --- | --- | --- |
| Rôles et instructions (DPA §1) | AWS agit comme sous-traitant et ne traite les données que selon les instructions documentées du client | RGPD art. 28 | Conforme | RAS |
| Localisation des données (région, Service Terms §96) | Le client choisit sa région ; AWS ne déplace pas le contenu hors région sauf accord, ou si nécessaire pour se conformer à la loi ou à un ordre d'une autorité | Données maintenues en France | Partiel | L'exception d'ordre légal rouvre l'accès ; à compléter par le chiffrement et la maîtrise des clés |
| Sous-traitance ultérieure (DPA §6.1) | Autorisation générale aux sous-traitants ; liste publiée, certains hors UE (USA, Inde) | Sous-traitants maîtrisés et dans l'UE | Partiel | Exiger la restriction UE ; surveiller la liste ; droit d'objection |
| Transferts hors UE (SCC, DPA) | AWS fournit les clauses contractuelles types et un addendum post-Schrems II | RGPD chap. V | Partiel | Les SCC légalisent le transfert mais ne neutralisent pas le Cloud Act (Schrems II) |
| Accès gouvernemental / Cloud Act | AWS conteste les demandes abusives, divulgue le minimum, affirme n'avoir divulgué aucune donnée entreprise/gouvernement hors US depuis 2020 | Immunité au droit extraterritorial | Non conforme | Engagement unilatéral, non opposable ; AWS reste soumis à la juridiction US. Bloquant pour C3/C4 |
| Chiffrement et clés (KMS, Nitro §96) | Chiffrement via KMS recommandé ; le système Nitro n'a aucun mécanisme d'accès AWS aux données | Clés hors de portée du fournisseur | Partiel | Si les clés restent dans KMS, l'exposition demeure ; exiger des clés client via HSM externe |
| Confidentialité du personnel (DPA §4) | AWS restreint l'accès de son personnel aux données | Accès limité et tracé | Partiel | Personnel hors UE possible hors offre souveraine |
| Réversibilité / sortie (Customer Agreement) | Le client peut récupérer son contenu ; délais et formats à préciser | Portabilité et réversibilité | Partiel | Formaliser délais, formats et assistance de sortie avant bascule |
| Disponibilité / SLA (Service Terms) | SLA par service avec crédits en cas d'indisponibilité | 99,9 % exigé | À vérifier | Confronter chaque SLA au seuil 99,9 % et aux pénalités |
| Entité contractante (Customer Agreement §12) | AWS Europe SARL (Luxembourg) pour les clients UE | Droit applicable UE | Partiel | L'entité est européenne mais la maison mère US entraîne l'applicabilité du Cloud Act |

## 2. Constats bloquants

Trois constats interdisent de maintenir AWS pour les données C3/C4, même en région française :

1. **Soumission à la juridiction américaine.** Quelle que soit l'entité contractante européenne, l'appartenance d'AWS au groupe Amazon le place sous le Cloud Act. C'est le point qui disqualifie l'offre standard au regard de la doctrine Cloud au centre.
2. **Exception d'accès légal.** La garantie de localisation comporte une exception explicite pour se conformer à la loi ou à un ordre d'une autorité : la localisation en France ne vaut donc pas immunité.
3. **Autorisation générale de sous-traitance.** Le client autorise par avance des sous-traitants, dont certains hors UE, sans validation au cas par cas.

Ce qui est acceptable et transposable : le rôle de sous-traitant encadré par instructions, les SCC pour la légalité des transferts, le chiffrement Nitro/KMS, et les SLA (sous réserve de vérifier le seuil de 99,9 %). Les engagements d'AWS sur le Cloud Act (contestation des demandes, divulgation minimale) atténuent le risque mais ne le suppriment pas : ils sont unilatéraux et non opposables.

## 3. L'option AWS European Sovereign Cloud

AWS propose depuis peu l'[AWS European Sovereign Cloud](https://aws.amazon.com/blogs/aws/opening-the-aws-european-sovereign-cloud/), avec un addendum dédié ([ESCA](https://aws.eu/esca)). Sa première région est en Allemagne (Brandebourg), opérée de façon indépendante.

Ce qu'elle apporte : exploitation assurée exclusivement par des résidents puis citoyens de l'UE situés dans l'UE, personnel hors UE sans accès au contenu ni aux métadonnées, métadonnées conservées dans l'UE, facturation et supervision séparées, entité contractante AWS Europe et conseil consultatif de citoyens UE.

Sa limite décisive pour le cas 1 : cette offre répond à la résidence et à l'autonomie opérationnelle, mais elle **n'est pas qualifiée SecNumCloud** et ne fournit pas de garantie juridique d'immunité équivalente — Amazon demeure une société de droit américain. Pour des données C3/C4 relevant de la doctrine Cloud au centre, elle ne suffit donc pas à elle seule ; elle reste à évaluer comme solution de repli ou de transition.

## 4. Sources

- [AWS Customer Agreement](https://aws.amazon.com/agreement/)
- [AWS GDPR Data Processing Addendum — centre RGPD](https://aws.amazon.com/compliance/gdpr)
- [AWS Service Terms](https://aws.amazon.com/service-terms/)
- [AWS — liste des sous-traitants](https://aws.amazon.com/compliance/sub-processors/)
- [AWS — CLOUD Act](https://aws.amazon.com/compliance/cloud-act)
- [AWS — protection des données des clients européens](https://aws.amazon.com/compliance/eu-data-protection/)
- [AWS European Sovereign Cloud — annonce](https://aws.amazon.com/blogs/aws/opening-the-aws-european-sovereign-cloud/)
- [AWS European Sovereign Cloud Addendum (ESCA)](https://aws.eu/esca)
