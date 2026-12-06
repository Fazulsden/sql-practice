-- 1. second highest salary
SELECT MAX(salary) AS second_highest
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- 2. top earner in each department
SELECT d.name AS department, e.name AS employee, e.salary
FROM employees e
JOIN departments d ON d.id = e.dept_id
WHERE e.salary = (SELECT MAX(salary) FROM employees WHERE dept_id = e.dept_id)
ORDER BY d.name;

-- 3. employees who earn more than their manager
SELECT e.name AS employee, e.salary, m.name AS manager, m.salary AS manager_salary
FROM employees e
JOIN employees m ON m.id = e.manager_id
WHERE e.salary > m.salary
ORDER BY e.name;

-- 4. average salary of departments with at least two people
SELECT d.name AS department, COUNT(*) AS people, ROUND(AVG(e.salary), 1) AS avg_salary
FROM employees e
JOIN departments d ON d.id = e.dept_id
GROUP BY d.id
HAVING COUNT(*) >= 2
ORDER BY avg_salary DESC;

-- 5. departments with nobody in them
SELECT d.name AS department
FROM departments d
LEFT JOIN employees e ON e.dept_id = d.id
WHERE e.id IS NULL;

-- 6. salary rank inside each department
SELECT d.name AS department, e.name AS employee, e.salary,
       DENSE_RANK() OVER (PARTITION BY e.dept_id ORDER BY e.salary DESC) AS rank_in_dept
FROM employees e
JOIN departments d ON d.id = e.dept_id
ORDER BY d.name, rank_in_dept;
