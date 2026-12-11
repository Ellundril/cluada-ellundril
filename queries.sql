-- Audit
-- 

-- 1. Liste des employés avec le nom de leur service, trié par service puis par nom
-- 35 employés - 7 services
SELECT e.nom, e.prenom, s.nom
FROM employe e
JOIN service s ON e.service_id = s.id
ORDER BY s.nom, e.nom;

-- 2. Le nombre d'employées par service
-- Le service conseil est celui qui contient le plus d'employés. 
SELECT s.nom, count(e.id) AS nb_employees
FROM service s
JOIN employe e ON e.service_id = s.id
GROUP BY s.nom
ORDER BY nb_employees DESC;

-- 3. Le chiffre d'affaires total de la machine à café sur la période, en euros.
-- chiffre d'affaires 904,60 €
SELECT ROUND(SUM(prix_centimes) / 100.0,2) AS chiffre_d_affaires
FROM transaction_cafe;

-- 4.  Le nombre de cafés tirés par boisson — quelle est la boisson la plus populaire chez Adakor ?
-- la boisson la plus populaire est l'espresso
SELECT boisson, count(boisson) AS nb_de_commandes
FROM transaction_cafe
GROUP BY boisson
ORDER BY nb_de_commandes DESC;

-- 5. Le montant dépensé en café par personne (nom, prénom, total en euros), du plus dépensier au moins dépensier.
-- Marc Petit se distingue avec un montant de plus de 140€ alors que les autres employés sont entre 20 et 30 € ... 
SELECT e.nom, e.prenom, ROUND(SUM(tc.prix_centimes)/100.0,2) AS montant_depense
FROM employe e
JOIN transaction_cafe tc ON tc.employe_id = e.id
GROUP BY e.nom, e.prenom
ORDER BY montant_depense DESC;

-- 6. Les personnes qui tirent en moyenne plus de 4 cafés par jour de présence. Quelque chose te surprend ? Note-le en commentaire… puis va voir la question 7 avant de conclure.
-- Un seul employé ressort de la requête : c'est Marc Petit qui a une moyenne a 9,03 cafés par jour. 
SELECT e.nom, e.prenom,  ROUND(count(tc.boisson)::numeric/(count(DISTINCT tc.horodatage::date)) ,2) AS consommation
FROM employe e
JOIN transaction_cafe tc ON tc.employe_id = e.id
GROUP BY e.nom,e.prenom
HAVING ROUND(count(tc.boisson)::numeric/(count(DISTINCT horodatage::date)) ,2) >= 4;

--7. Pour la personne repérée en 6 : à quelles heures tire-t-elle ses cafés ? Toutes les boissons sont-elles pour elle ? (Indice : personne ne boit 4 cappuccinos ET 3 chocolats ET 2 thés par jour. Hypothèse plausible : elle badge pour tout son open space. Une anomalie n'est pas une preuve.)
-- La personne repérée en 6 tire ses cafés à 8, 9, 10, 11, 14, 15 et 16 h. On peut supposer que toutes les boisssons ne sont pas pour cette seule et même personne. 
SELECT EXTRACT(hour FROM tc.horodatage) AS heure, count(tc.boisson) AS nb_boissons
FROM transaction_cafe tc
JOIN employe e ON tc.employe_id = e.id
WHERE e.nom = 'Petit' AND e.prenom = 'Marc'
GROUP BY heure 
ORDER BY heure;

-- Les choses qui clochent
--8. Tous les badgeages effectués après 21h, triés par date. Observe les sens : des sorties tardives, c'est normal. Et le reste ?
-- on remarque 3 entrees par la porte arriere avec le badge de l'employee avec l'ID 15
SELECT * 
FROM badgeage
WHERE horodatage::time > '21:00'
ORDER BY horodatage::date;

-- 9. Isole les entrées après 21h. Qui ? Quelle porte ? Quelles dates ?
-- 3 entrées par la porte arrière, employe_id = 15
SELECT b.employe_id, e.nom, e.prenom,  b.horodatage, b.sens, b.porte
FROM badgeage b
JOIN employe e ON e.id = b.employe_id
WHERE horodatage::time > '21:00' AND sens = 'entree'
ORDER BY horodatage::date;

-- 10. Cette personne était-elle censée être là ? Croise avec la table conge : liste les badgeages effectués par un·e employé·e pendant l'un de ses congés.
-- Cette personne était en congé durant ces 3 jours  ... Elle n'était donc pas censée être là. 
SELECT e.nom, e.prenom, e.id, c.date_debut AS date_debut_conge, c.date_fin AS date_fin_conge, b.horodatage AS date_heure_presence
FROM employe e
JOIN conge c ON c.employe_id = e.id
JOIN badgeage b ON b.employe_id = e.id
WHERE b.horodatage::date BETWEEN c.date_debut AND c.date_fin;



--11. Le badge a aussi servi à la machine à café ces soirs-là. Prouve-le.
-- Le badge a servi une fois chacun de ces soirs-là.
SELECT DISTINCT b.horodatage, b.employe_id, tc.boisson
FROM transaction_cafe tc
JOIN badgeage b ON b.employe_id = tc.employe_id AND tc.horodatage::date = b.horodatage::date
WHERE tc.horodatage::date BETWEEN '2026-06-16' AND '2026-06-18' AND tc.horodatage::time > '21:00';


--12. La question à 1 million : qui était physiquement présent·e ces soirs-là ? Le badge de la porte peut s'emprunter… mais on vient en voiture avec son propre badge de parking. Croise les accès parking avec les horaires des badgeages suspects.
-- le badge qui a ouvert la porte appartient à l'employee avec l'iD 15 alors que le badge du parking appratient à l'employee avec l'ID 16

SELECT p.horodatage AS horaire_parking, b.employe_id AS badge_employe, p.employe_id AS parking_employe
FROM badgeage b
JOIN acces_parking p ON p.horodatage::date = b.horodatage::date 
WHERE p.horodatage::time > '21:00' AND b.horodatage::time > '21:00' AND p.horodatage::date BETWEEN '2026-06-16' AND '2026-06-18';


--13.Vérifie ton hypothèse : la personne suspectée a-t-elle badgé à une porte avec son propre badge ces soirs-là ? Que faisait-elle les jours en question (ses badgeages en journée) ?
-- On remarque que l'employe avec l'ID 13 s'appelle Julien Weber,qu'il est venu au bureau matin et après-midi ces 3 jours là, probablememnt pour travailler. Il entre le matin, repart le midi et idem l'après-midi. Pas de badgeage le soir avec son badge. 

SELECT e.nom, e.prenom, b.porte, b.sens, b.horodatage
FROM employe e
JOIN badgeage b ON e.id = b.employe_id
WHERE e.id = 16 AND b.horodatage::date BETWEEN '2026-06-16' AND '2026-06-18';


--------------------------------------------------------------
---- Requêtes de vérification phase 3 -----------------------

-- 14. les visites avec le nom du/de la visiteur·se ET de l'employé·e qui reçoit

SELECT visite.dateVisite, visite.motif, v.nom AS nom_visiteur, v.prenom AS prenom_visiteur, e.nom AS nom_employe, e.prenom AS prenom_employe
FROM Visite
JOIN Visiteur v ON v.id = visite.idVisiteur 
JOIN employe e ON e.id = visite.idEmploye;

-- 15. le nombre de visites reçues par employé·e.
SELECT e.nom, e.prenom, count(Visite.id) AS nb_visites
FROM employe e
LEFT JOIN Visite ON Visite.idEmploye = e.id
GROUP BY e.nom, e.prenom
ORDER BY nb_visites DESC;
-- En enlevant le left devant join on peut n'avoir que les employés ayant reçu des visites. 