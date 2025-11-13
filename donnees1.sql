-- 1 - Afficher l’id, first_name, last_name des employés qui n’ont pas d’équipe. 

SELECT id, first_name, last_name
FROM Employee
WHERE id IS NULL;

-- 2 - Afficher l’id, first_name, last_name des employés qui n’ont jamais pris de congé de leur vie.

SELECT id, first_name, last_name
FROM Employee
WHERE Employee.id NOT IN (
    SELECT employee_id
    FROM Leave
);

-- 3 - Afficher les congés de tel sorte qu’on voie l’id du congé, le début du congé, la fin du congé, le nom & prénom de l’employé qui prend congé et le nom de son équipe.

SELECT L.id, 
       L.start_date,
       L.end_date,
       E.first_name,
       E.last_name,
       T.name
FROM Leave as L
INNER JOIN Team as T
ON E.team_id = T.id
INNER JOIN Employee as E
ON L.employee_id = E.id;

-- 4. Affichez par le nombre d’employés par contract_type, vous devez afficher le type de contrat, et le nombre d’employés associés.

SELECT contract_type, COUNT(*)
FROM Employee
GROUP BY contract_type;

-- 5. Afficher le nombre d’employés en congé aujourd'hui. La période de congé s'étend de start_date inclus jusqu’à end_date inclus.

SELECT COUNT(*)
FROM Leave
WHERE CURRENT_DATE >= start_date AND CURRENT_DATE  <= end_date;

-- 6. Afficher l’id, le nom, le prénom de tous les employés + le nom de leur équipe qui sont en congé aujourd’hui. Pour rappel, la end_date est incluse dans le congé, l’employé ne revient que le lendemain. 

SELECT E.id,
       E.first_name,
       E.last_name,
       T.name
FROM Employee as E
INNER JOIN Team as T ON E.team_id = T.id
INNER JOIN Leave as L ON L.employee_id = E.id
WHERE CURRENT_DATE >= start_date AND CURRENT_DATE  <= end_date; 