use employees;

-- 1. Conteo General: ¿Cuántos empleados hay en total en la base de datos? 

SELECT COUNT(emp_no) FROM employees;

-- 2. Salarios Extremos: ¿Cuál es el salario más alto y el salario más bajo que se ha
-- pagado en la historia de la empresa?

SELECT MAX(Salary), MIN(Salary) FROM salaries ;


-- 3. Promedio Salarial: ¿Cuál es el salario promedio de todos los empleados? 

SELECT AVG(Salary) FROM salaries;

-- 4. Agrupación por Género: Genera un reporte que muestre cuántos empleados hay
-- de cada género (M y F).

SELECT gender, COUNT(emp_no) AS Genero_m_y_f
FROM employees
GROUP BY gender;

-- 5. Conteo de Cargos: ¿Cuántos empleados han ostentado cada cargo (title) a lo largo
-- del tiempo? Ordena los resultados del cargo más común al menos común. 

SELECT title, COUNT(emp_no) AS numero_de_empleados
FROM titles
GROUP BY title
ORDER BY emp_no DESC;

-- 6. Filtro de Grupos con HAVING: Muestra los cargos que han sido ocupados por más
-- de 75,000 personas.

SELECT title, COUNT(emp_no)
FROM titles
GROUP BY title
HAVING COUNT(emp_no) > 75000;

-- 7. Agrupación Múltiple: ¿Cuántos empleados masculinos y femeninos hay por cada
-- cargo?

SELECT T.title, E.gender, COUNT(*) AS numero_de_empleados
FROM employees AS E
JOIN titles AS T ON E.emp_no = T.emp_no
GROUP BY T.title, E.gender
ORDER BY T.title, E.gender;

-- 8. Nombres de Departamentos: Muestra una lista de todos los empleados (emp_no,
-- first_name) junto al nombre del departamento en el que trabajan actualmente.

SELECT e.emp_no,  e.first_name, d.dept_name
FROM employees e
LEFT JOIN dept_emp de ON e.emp_no = de.emp_no
LEFT JOIN departments d ON de.dept_no = d.dept_no
WHERE de.to_date = '9999-01-01';

-- 9. Empleados de un Departamento Específico: Obtén el nombre y apellido de todos
-- los empleados que trabajan en el departamento de "Marketing".

SELECT e.first_name, e.last_name 
FROM employees e
JOIN dept_emp de ON e.emp_no = de.emp_no
JOIN departments d ON de.dept_no = d.dept_no
WHERE d.dept_name = 'Marketing' 
AND de.to_date = '9999-01-01';

-- 10. Gerentes Actuales: Genera una lista de los gerentes de departamento
-- (managers) actuales, mostrando su número de empleado, nombre completo y el
-- nombre del departamento que dirigen.
    
SELECT dm.emp_no, e.first_name, e.last_name, d.dept_name
FROM dept_manager dm
JOIN employees e ON dm.emp_no = e.emp_no
JOIN departments d ON dm.dept_no = d.dept_no
WHERE dm.to_date = '9999-01-01'
ORDER BY   d.dept_name, e.last_name;  

-- 11. Salario por Departamento: Calcula el salario promedio actual para cada
-- departamento. El reporte debe mostrar el nombre del departamento y su salario
-- promedio.
    
SELECT dep.dept_name , AVG(sa.salary) AS salariopromedio FROM dept_emp de JOIN employees em ON de.emp_no=em.emp_no 
JOIN salaries sa ON sa.emp_no=em.emp_no JOIN departments dep ON dep.dept_no=de.dept_no GROUP BY dep.dept_name;

-- 12. Historial de Cargos de un Empleado: Muestra todos los cargos que ha tenido el
-- empleado número 10006, junto con las fechas de inicio y fin de cada cargo.

SELECT e.emp_no ,t.title,t.from_date,t.to_date 
FROM titles t
JOIN employees e ON e.emp_no=t.emp_no 
WHERE e.emp_no=10006;
   
-- 13.  Departamentos sin Empleados (LEFT JOIN): ¿Hay algún departamento que no
-- tenga empleados asignados? (Esta consulta teórica te ayudará a entender LEFT
-- JOIN).

SELECT dep.dept_name  
FROM departments dep  
LEFT JOIN  dept_emp  d ON d.dept_no=dep.dept_no  
LEFT JOIN employees e ON e.emp_no=d.emp_no
WHERE d.emp_no IS NULL  GROUP BY d.emp_no;

-- 14. Salario Actual del Empleado: Obtén el nombre, apellido y el salario actual de
-- todos los empleados.

SELECT e.first_name,e.last_name, s.salary 
FROM employees e 
JOIN salaries s ON e.emp_no=s.emp_no GROUP BY e.emp_no;

-- 15. Salarios por Encima del Promedio: Encuentra a todos los empleados cuyo salario
-- actual es mayor que el salario promedio de toda la empresa.

SELECT emp_no 
FROM salaries 
WHERE salary>(SELECT AVG(salaries.salary) AS salariopromedio FROM salaries) GROUP BY emp_no; 

-- 16. Nombres de los Gerentes: Usando una subconsulta con IN, muestra el nombre y
-- apellido de todas las personas que son o han sido gerentes de un departamento.

SELECT first_name,last_name 
FROM employees WHERE emp_no IN (SELECT emp_no FROM titles  WHERE title='manager');

-- 17. Empleados que no son Gerentes: Encuentra a todos los empleados que nunca
-- han sido gerentes de un departamento, usando NOT IN.

SELECT first_name,last_name 
FROM employees WHERE emp_no NOT IN (SELECT emp_no FROM titles  WHERE title='manager');

-- 18. Último Empleado Contratado: ¿Quién es el último empleado que fue contratado?
-- Muestra su nombre completo y fecha de contratación.

SELECT first_name,last_name,hire_date 
FROM employees 
ORDER BY hire_date DESC LIMIT 1;

--  19 Jefes del Departamento de "Development": Obtén los nombres de todos los
--  gerentes que han dirigido el departamento de "Development".

SELECT e.first_name FROM employees e  
JOIN titles t ON e.emp_no=t.emp_no
JOIN dept_manager dept ON t.emp_no=dept.emp_no 
JOIN departments dep ON dept.dept_no=dep.dept_no
WHERE dep.dept_name='development' GROUP BY t.emp_no; 

--  20. Empleados con el Salario Máximo: Encuentra al empleado (o empleados) que
-- tiene el salario más alto registrado en la tabla de salarios.
    
SELECT emp_no,salary 
FROM salaries
ORDER BY salary DESC;
    
-- 21. Nombres Completos: Muestra una lista de los primeros 100 empleados con su
-- nombre y apellido combinados en una sola columna llamada nombre_completo.

SELECT CONCAT(first_name, ' ', last_name) AS nombre_completo 
FROM employees LIMIT 100;

-- 22. Antigüedad del Empleado: Calcula la antigüedad en años de cada empleado
-- (desde hire_date hasta la fecha actual). Muestra el número de empleado y su
-- antigüedad.

SELECT emp_no,TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS antiguedad_en_años 
FROM employees;

-- 23. Categorización de Salarios con CASE: Clasifica los salarios actuales de los
-- empleados en tres categorías:
-- o 'Bajo': si es menor a 50,000.
-- o 'Medio': si está entre 50,000 y 90,000.
-- o 'Alto': si es mayor a 90,000.

SELECT employees.first_name,salaries.salary,
    CASE
        WHEN salaries.salary < 50000 THEN 'Bajo'
        WHEN salaries.salary BETWEEN 50000 AND 90000 THEN 'Medio'
        WHEN salaries.salary > 90000 THEN 'Alto'
        ELSE 'No especificado' -- Opcional: Para salarios que no cumplen ninguna condición
    END AS categoria_salario
FROM employees,salaries;

-- 24. Mes de Contratación: Genera un reporte que cuente cuántos empleados fueron
-- contratados en cada mes del año (independientemente del año).

SELECT MONTH(hire_date) AS mes_de_contratacion, COUNT(*) AS numero_de_empleados
FROM  employees
GROUP BY mes_de_contratacion
ORDER BY  mes_de_contratacion;
   

-- 25. Iniciales de Empleados: Crea una columna que muestre las iniciales de cada
-- empleado (por ejemplo, para 'Georgi Facello' sería 'G.F.').
   
SELECT first_name, last_name, CONCAT(SUBSTRING(first_name, 1, 1), SUBSTRING(last_name, 1, 1) ) AS Iniciales
FROM employees;

-- 26. Departamento con el Mejor Salario Promedio: ¿Qué departamento tiene el
-- salario promedio actual más alto?
    
SELECT d.dept_name, AVG(salary) AS salario_promedio
FROM	salaries s
JOIN dept_emp dd ON s.emp_no=dd.emp_no    
JOIN departments d ON dd.dept_no=d.dept_no
GROUP BY  d.dept_name 
ORDER BY salario_promedio DESC LIMIT 1;

-- 27. Gerente con Más Tiempo en el Cargo: Encuentra al gerente que ha estado en su
-- puesto por más tiempo. Muestra su nombre y el número de días en el cargo.
    
SELECT e.first_name, DATEDIFF(NOW(), e.birth_date) AS dias_en_cargo 
FROM employees e 
JOIN titles t ON e.emp_no = t.emp_no 
WHERE t.title = 'manager' 
AND t.emp_no = e.emp_no 
ORDER BY dias_en_cargo DESC LIMIT 1;



-- 28. Incremento Salarial por Empleado: Para el empleado 10001, calcula la diferencia
-- entre su primer salario y su salario actual.
    
SELECT (SELECT salary  AS salario_actual FROM salaries  WHERE emp_no=10001 ORDER BY to_date DESC LIMIT 1)-(SELECT salary  AS primer_salario FROM salaries WHERE emp_no=10001 ORDER BY  to_date ASC LIMIT  1) AS diferencia_salarial;
        
-- 29. Empleados Contratados el Mismo Día: Encuentra todos los pares de empleados
-- que fueron contratados en la misma fecha.

-- N/A 

-- 30. El Ingeniero Mejor Pagado: ¿Quién es el 'Senior Engineer' con el salario actual
-- más alto en toda la empresa? Muestra su nombre, apellido y salario.

    
SELECT e.emp_no, e.first_name,e.last_name ,max(s.salary) 
FROM employees e 
JOIN salaries s ON e.emp_no=s.emp_no 
JOIN titles t ON s.emp_no=t.emp_no 
WHERE t.title='senior engineer' 
ORDER BY e.emp_no, max(s.from_date);