-- Audit

-- Liste des employés avec le nom de leur service, trié par service puis par nom
SELECT e.nom, e.prenom, s.nom
FROM employe e
JOIN service s ON e.service_id = s.id
ORDER BY s.nom, e.nom;
