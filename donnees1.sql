-- 1 - Afficher l’id, first_name, last_name des employés qui n’ont pas d’équipe. 

SELECT id, first_name, last_name
FROM Employee
WHERE team_id IS NULL;

-- 2 - Afficher l’id, first_name, last_name des employés qui n’ont jamais pris de congé de leur vie.

SELECT id, first_name, last_name
FROM Employee
WHERE Employee.id NOT IN (
    SELECT employee_id
    FROM Leave
)
