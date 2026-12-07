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
