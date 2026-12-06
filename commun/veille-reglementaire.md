# Cahier de veille réglementaire — Souveraineté Cloud

As-of : 2026-12-02

Une donnée hébergée en Europe n'est pas une donnée protégée : si le fournisseur est soumis au droit américain, les autorités des États-Unis peuvent en exiger l'accès quelle que soit la localisation des serveurs. Cette contradiction entre le CLOUD Act et le RGPD n'est pas résolue ; elle structure tout l'arbitrage entre conformité, coût et dépendance technologique des deux cas. Ce cahier réunit les textes, référentiels et décisions publics qui cadrent le sujet, à jour au 2 décembre 2026. Il sert de socle commun aux cas 1 (migration) et 2 (gouvernance).

## 1. Le CLOUD Act et l'extraterritorialité américaine

Le **CLOUD Act** (Clarifying Lawful Overseas Use of Data Act), promulgué le 23 mars 2018, modifie le Stored Communications Act de 1986. Il autorise les autorités judiciaires et de renseignement américaines à exiger d'une entreprise soumise à la juridiction des États-Unis l'accès aux données qu'elle détient, contrôle ou possède, y compris lorsqu'elles sont stockées hors du territoire américain. Les grands fournisseurs cloud américains (AWS, Microsoft, Google) sont directement visés : leurs datacenters européens restent théoriquement accessibles à une réquisition américaine.

Côté renseignement, deux autres fondements complètent le risque : l'article **702 du FISA** et l'**Executive Order 12333**. Le FISA 702 n'a pas de visée extraterritoriale en soi, mais si une entreprise opérant aux États-Unis peut accéder à distance à des serveurs situés dans l'EEE, les données qui y sont stockées peuvent être saisies à ce titre.

Une clause de non-divulgation interdit souvent au fournisseur d'informer son client de la demande, ce qui entre frontalement en conflit avec les obligations de transparence du RGPD. La localisation des serveurs en Europe ne neutralise donc pas, à elle seule, cette exposition.

## 2. RGPD, Schrems II et Data Privacy Framework

Le **RGPD** (règlement (UE) 2016/679) interdit en principe les transferts de données personnelles hors de l'UE sans garanties appropriées. Le 16 juillet 2020, l'arrêt **Schrems II** de la CJUE (C-311/18) a invalidé le Privacy Shield, jugeant que la surveillance américaine ne garantissait pas un niveau de protection équivalent.

Le 10 juillet 2023, la Commission européenne a adopté une nouvelle **décision d'adéquation** fondant le **Data Privacy Framework** (DPF), destiné à remplacer le Privacy Shield. Il repose sur un décret présidentiel américain du 7 octobre 2022 et crée une Data Protection Review Court pour les recours des Européens. C'est un mécanisme d'auto-certification : seules les entreprises américaines inscrites sur la liste du DPF en bénéficient.

Le DPF reste fragile. Le Tribunal de l'UE a rejeté, début décembre 2025, un premier recours en annulation, mais une remise en cause de l'indépendance de la FTC aux États-Unis fait peser un risque structurel sur la décision d'adéquation. Un transfert couvert par le DPF aujourd'hui pourrait ne plus l'être demain, comme l'ont montré les annulations successives du Safe Harbor puis du Privacy Shield.

## 3. SecNumCloud (ANSSI)

**SecNumCloud** est la qualification de sécurité délivrée par l'ANSSI aux offres cloud (IaaS, PaaS, SaaS), matérialisée par un Visa de sécurité. La version en vigueur, le **référentiel 3.2 du 8 mars 2022**, compte près de 400 exigences réparties en 19 chapitres.

Son apport majeur en 3.2 est l'**immunité au droit extraterritorial** : des exigences juridiques tirées des conclusions de Schrems II imposent que le prestataire ne puisse être contraint par une législation extra-européenne de communiquer les données. La qualification n'interdit pas en soi les technologies américaines, mais elle les conditionne à une structure immunisée, par exemple une coentreprise de droit européen.

C'est le référentiel de référence pour les données sensibles en France, imposé par la doctrine Cloud au centre. Sa principale limite opérationnelle est le nombre encore restreint d'offres qualifiées et la lourdeur du processus de qualification.

## 4. La doctrine « Cloud au centre »

La doctrine **« Cloud au centre »**, posée par la circulaire n° 6282-SG du 5 juillet 2021 puis actualisée par la circulaire du **31 mai 2023**, fait du cloud le mode d'hébergement et de production par défaut des services numériques de l'État.

Pour les **données sensibles**, elle impose le recours à une offre qualifiée **SecNumCloud**. La circulaire de 2023 précise le périmètre de ces données : données personnelles des citoyens français, données économiques relatives aux entreprises françaises, applications métiers relatives aux agents publics.

Elle s'applique à tous les acteurs de l'État et aux organismes sous sa tutelle, et a été reprise dans la loi SREN. C'est le fondement direct de l'obligation de migration du cas 1, et un argument ciblable pour la R&D stratégique du cas 2.

## 5. EUCS : l'échelon européen en suspens

L'**EUCS** (European Cybersecurity Certification Scheme for Cloud Services), piloté par l'ENISA depuis 2020, vise à harmoniser la certification cloud dans l'UE. La France a longtemps plaidé pour que son niveau le plus élevé reprenne les exigences de souveraineté de SecNumCloud (niveau « High+ »).

La version de **mars 2024** a retiré cette exigence de souveraineté, laissant la question aux régulateurs nationaux. La **CNIL** (19 juillet 2024) puis la **CSNP** (avis du 4 septembre 2024) ont alerté : sans ce critère, le schéma ne protège plus les données sensibles contre l'accès d'autorités étrangères et renforce la dépendance aux acteurs américains, qui détiennent environ 65 à 70 % du marché cloud européen.

Le schéma n'est à ce jour **pas adopté**. Conséquence pratique : SecNumCloud reste, pour l'instant, le seul dispositif offrant la garantie d'immunité extraterritoriale.

## 6. Cas de référence : le Health Data Hub

Le **Health Data Hub** (HDH) illustre concrètement la contradiction et sert de point d'entrée au cas 1.

La CNIL a **autorisé le 21 décembre 2023** (délibération publiée au JO le 31 janvier 2024) l'hébergement de l'entrepôt EMC2 chez **Microsoft Azure** pour trois ans, tout en **déplorant** ce choix et en réaffirmant sa préférence pour un hébergeur européen qualifié SecNumCloud. Azure est certifié hébergeur de données de santé (HDS) avec des datacenters en France, mais reste soumis au CLOUD Act.

Saisi par le collectif SantéNathon, le **Conseil d'État a validé** l'autorisation, jugeant le traitement conforme au RGPD : seules des données de connexion, et non les données de santé elles-mêmes, seraient susceptibles d'être transférées, et le contrat prévoit des garanties. L'État a annoncé un appel d'offres pour sortir à terme de Microsoft.

**Enseignement** : la conformité juridique a été admise malgré le Cloud Act, mais au prix d'une dépendance assumée, de garanties contractuelles serrées et d'un engagement de réversibilité. C'est exactement l'arbitrage à trancher dans le cas 1.

## 7. Options de conformité pour les données sensibles

| Option | Protège du droit extraterritorial US ? | Base / garantie | Maturité de l'offre |
| --- | --- | --- | --- |
| SecNumCloud (ANSSI 3.2) | Oui — immunité exigée | Qualification ANSSI, Visa de sécurité | Offres FR qualifiées encore limitées |
| Cloud US + Data Privacy Framework | Non — transfert légalisé, pas d'immunité | Décision d'adéquation du 10/07/2023 | Mature mais juridiquement révocable |
| Cloud US « région UE » sans qualification | Non — juridiction US conservée | Engagements contractuels (DPA) | Mature, large catalogue |
| Cloud UE non qualifié SecNumCloud | Partiel — hors juridiction US, sans label | RGPD + localisation UE | Variable selon le prestataire |

Lecture : seule la première ligne offre une garantie d'immunité opposable ; les deux lignes US règlent la légalité du transfert sans supprimer l'exposition au Cloud Act.

## 8. Ce que la veille implique pour les deux cas

**Cas 1 — administration.** La doctrine Cloud au centre rend SecNumCloud obligatoire pour les données sensibles visées (calcul fiscal, bases de citoyens, paiement). Le DPF ne suffit pas pour ces données : l'évaluation des offres souveraines doit confronter la qualification SecNumCloud réelle aux exigences de disponibilité (99,9 %) et au budget contraint. Le précédent HDH fixe l'attendu : si une dépendance subsiste, elle s'accompagne de garanties contractuelles et d'un engagement de réversibilité chiffré.

**Cas 2 — EuroTech.** Entreprise privée sur 15 pays : SecNumCloud n'est pas une obligation générale, mais un levier ciblable pour la R&D stratégique. Les transferts peuvent s'appuyer sur le DPF, qui reste révocable : la politique de gouvernance doit donc intégrer des clauses de réversibilité, une cartographie des exigences par pays et par type de données, et des contrôles automatisés vérifiant la localisation et le régime juridique applicable à chaque flux.

Dans les deux cas, la recommandation finale devra trancher et chiffrer, sans se réfugier derrière l'incertitude juridique : celle-ci est une donnée d'entrée, pas une excuse.

## 9. Sources

Textes et référentiels officiels

- [ANSSI — référentiel SecNumCloud 3.2 (PDF)](https://cyber.gouv.fr/uploads/2014/12/secnumcloud-referentiel-exigences-v3.2.pdf)
- [Légifrance — circulaire « Cloud au centre » du 31 mai 2023](https://www.legifrance.gouv.fr/circulaire/id/45446)
- [CEPD / CNIL — FAQ Data Privacy Framework (PDF)](https://cnil.fr/sites/cnil/files/2024-07/cepd_dpf_faq_particuliers.pdf)
- [CNIL — risques de l'EUCS sur l'accès des autorités étrangères (19/07/2024)](https://www.cnil.fr/fr/cloud-les-risques-dune-certification-europeenne-permettant-lacces-des-autorites-etrangeres)
- [Conseil d'État — Health Data Hub conforme au RGPD](https://conseil-etat.fr/actualites/health-data-hub-le-traitement-automatise-des-donnees-de-sante-autorise-par-la-cnil-est-conforme-au-rgpd)

Analyses et presse spécialisée

- [CLUSIF — transferts vers les États-Unis (FISA 702, Cloud Act) (PDF)](https://clusif.fr/wp-content/uploads/2024/03/20240216-Transfert-vers-les-EU.pdf)
- [actu-juridique — décision d'adéquation DPF du 10/07/2023](https://www.actu-juridique.fr/international/international-etrangers/droits-europeen-ue/la-commission-europeenne-valide-les-conditions-de-ladequation-des-etats-unis-a-la-libre-circulation-des-donnees-personnelles-de-part-et-dautre-de-latlantique/)
- [Lefebvre-Dalloz — rejet du recours contre le DPF (déc. 2025)](https://open.lefebvre-dalloz.fr/actualites/droit-affaires/nouveau-cadre-transfert-donnees-personnelles-etats-unis-valide-juge_f97de649d-484d-4047-a43c-67c0658c843a)
- [Kiteworks — indépendance de la FTC et risque sur le DPF](https://www.kiteworks.com/fr/conformite-rgpd/cour-supreme-ftc-independance-rgpd/)
- [CMS — SecNumCloud, référentiel technico-juridique](https://cms.law/fr/fra/news-information/secnumcloud-un-referentiel-technico-juridique-desirable-bientot-incontournable)
- [Le Monde Informatique — SecNumCloud et EUCS](https://www.lemondeinformatique.fr/les-dossiers/lire-secnumcloud-bientot-remplace-par-l-eucset-8201-1454.html)
- [EUISS — EUCS et exigence de souveraineté](https://www.iss.europa.eu/node/3640)
- [Banque des Territoires — données sensibles et cloud certifié](https://www.banquedesterritoires.fr/letat-precise-la-notion-de-donnees-sensibles-heberger-dans-un-cloud-certifie)
- [Siècle Digital — CNIL valide le stockage des données de santé chez Microsoft](https://siecledigital.fr/2024/02/07/la-cnil-valide-le-stockage-des-donnees-de-sante-chez-microsoft/)
