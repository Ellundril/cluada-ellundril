-- Audit

-- Liste des employés avec le nom de leur service, trié par service puis par nom
SELECT e.nom, e.prenom, s.nom
FROM employe e
JOIN service s ON e.service_id = s.id
ORDER BY s.nom, e.nom;

-- 2. Le nombre d'employées par service
SELECT s.nom, count(e.id) AS nb_employees
FROM service s
JOIN employe e ON e.service_id = s.id
GROUP BY s.nom
ORDER BY s.nom;