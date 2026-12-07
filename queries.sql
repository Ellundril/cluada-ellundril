-- Audit

-- 1. Liste des employés avec le nom de leur service, trié par service puis par nom
SELECT e.nom, e.prenom, s.nom
FROM employe e
JOIN service s ON e.service_id = s.id
ORDER BY s.nom, e.nom;

-- 2. Le nombre d'employées par service
SELECT s.nom, count(e.id) AS nb_employees
FROM service s
JOIN employe e ON e.service_id = s.id
GROUP BY s.nom
ORDER BY nb_employees;
-- Il y a 7 services

-- 3. Le chiffre d'affaires total de la machine à café sur la période, en euros.
SELECT ROUND(SUM(prix_centimes) / 100.0,2) AS chiffre_d_affaires
FROM transaction_cafe;

-- chiffre d'affaires 904,60 €

-- 4.  Le nombre de cafés tirés par boisson — quelle est la boisson la plus populaire chez Adakor ?
SELECT boisson, count(boisson) AS nb_de_commandes
FROM transaction_cafe
GROUP BY boisson
ORDER BY nb_de_commandes DESC;
-- la boisson la plus populaire est l'espresso

-- 5. Le montant dépensé en café par personne (nom, prénom, total en euros), du plus dépensier au moins dépensier.
SELECT e.nom, e.prenom, ROUND(SUM(tc.prix_centimes)/100.0,2) AS montant_depense
FROM employe e
JOIN transaction_cafe tc ON tc.employe_id = e.id
GROUP BY e.nom, e.prenom
ORDER BY montant_depense DESC;

-- 6. Les personnes qui tirent en moyenne plus de 4 cafés par jour de présence. Quelque chose te surprend ? Note-le en commentaire… puis va voir la question 7 avant de conclure.
SELECT e.nom, e.prenom,  ROUND(count(tc.boisson)::numeric/(count(DISTINCT tc.horodatage::date)) ,2) AS consommation
FROM employe e
JOIN transaction_cafe tc ON tc.employe_id = e.id
GROUP BY e.nom,e.prenom
HAVING ROUND(count(tc.boisson)::numeric/(count(DISTINCT horodatage::date)) ,2) >= 4;
-- C'est Marc Petit qui a une moyenne a 9 cafés par jour. 

--7. Pour la personne repérée en 6 : à quelles heures tire-t-elle ses cafés ? Toutes les boissons sont-elles pour elle ? (Indice : personne ne boit 4 cappuccinos ET 3 chocolats ET 2 thés par jour. Hypothèse plausible : elle badge pour tout son open space. Une anomalie n'est pas une preuve.)
SELECT EXTRACT(hour FROM tc.horodatage) AS heure, count(tc.boisson) AS nb_boissons
FROM transaction_cafe tc
JOIN employe e ON tc.employe_id = e.id
WHERE e.nom = 'Petit' AND e.prenom = 'Marc'
GROUP BY heure 
ORDER BY heure;
-- Elle tire ses cafés à 8, 9, 10, 11, 14, 15 et 16 h. 