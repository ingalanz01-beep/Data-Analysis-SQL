
-- employes // world
-- AVG, GROUP BY, HAVING, JOIN
-- Obtén el salario promedio por departamento, solo de aquellos departamentos cuyo salario promedio sea mayor a 60,000.

SELECT * FROM employes

 SELECT-> análisis de datos
select * from city;
select Name from city;
select Name, Population, ID from city;
select * from country;
select Name, Region from country;

-- Alias 
select Name as Nombre, Region as "Nombre de Region" from  country;

SELECT DISTINC -> valores sin repetir (FILAS)
select distinct CountryCode as "codigo pais" from city;
select distinct CountryCode as "codigo pais", Name, ID from city;

-- Operadores Aritméticos
select Name, (Population / SurfaceArea) as "Habitantes por km2" from country;

-- cláusula Where -> imponer condición respect a SELECT
select * from salaries WHERE emp_no = 10006;
select * from salaries WHERE salary = 40000;

-- Operadores de comparación
-- operadores
select 4 < 5;
select 4 <= 5;
select 7 > 2;
select 7 >= 2;
select 8 != 8;
select 8 = 8;

select * from salaries where salary = 40000;
select * from salaries where salary > 100000;

-- Operadores Lógicos
AND
NOT
OR
select * from employees where gender = "M" and last_name = "facello";
select * from employees where gender = "M" or last_name = "facello";

-- Diferencias y similitudes entre NOT y != != comparación
NOT cambia el valor
select * from employees where not gender ='M';
select * from employees where gender != 'M';

-- Operador BETWEEN -> tomar un rango
select * from employees where emp_no between 10001 and 10005;
select * from employees where emp_no not between 10001 and 10005;
select * from employees where emp_no >= 10001 and emp_no <= 10005;
select * from employees where birth_date between "1953-01-01" and "1953-12-31";

-- Operador LIKE
-- comodín % y carácter
SELECT * FROM employees where first_name like "Ge%";
SELECT * FROM employees where first_name like "_e%"; -- cualquier letra, segunda e
SELECT * FROM employees where birth_date like "1953%"; 
SELECT * FROM employees where birth_date like "%09___"; -- filtrar mes septiembre
SELECT * FROM employees where first_name like "%o"; -- todo nombre que acaba en o
SELECT * FROM employees where first_name like "p%o"; -- terminar en o y empezar en p

-- Operador IN-> tuplas
select * from employees;
select * from employees where first_name = "Parto" OR first_name = "Georgi";
select * from employees where first_name in ("Parto", "Georgi","Chirstian");

-- ejercicios

-- 1. Encontrar los Empleados Contratados Luego de una Determinada fecha
select * from employees 
where hire_date > "1995-12-31" and gender = "F";
-- 2. Encontrar los empleados varones que tienen una edad actual de 60 años.
select first_name, last_name, datediff("2025-06-29", birth_date)/365 as Edad 
from employees 
where datediff("2025-06-29", birth_date)/365 >= 60 and datediff("2025-06-29", birth_date)/365 < 61 ;

-- ORDER BY-> ordenar datos obtenidos de una consulta
-- ordena los datos después consultarlos:
select Name as Ciudad, Population as Habitantes 
from city 
where Population <1000 
order by Population;
IS NULL, IS NOT NULL-> filtros
select * from estudiantes order by seccion_id;
select * from estudiantes where not seccion_id is null order by seccion_id;

-- Ordenamiento ascendente y descendente
select Name as Ciudad, Population as habitantes 
from city
 order by habitantes desc;
RAND()-> datos aleatorios
select Name as Ciudad, Population as habitantes from city 
order by rand();
select * from city order by rand();

-- LIMIT dos parámetros (dos números)
-- obtener el top 5 de ciudades según sus habitantes
select Name, Population from city order by Population desc limit 5;
-- obtener 5 ciudades de forma aleatoria
select Name from city order by rand() limit 5;
-- Paginación
select * from city limit 20,5; –> 21 a 25
select * from city order by ID desc limit 0,5; → ultimos 5 ID

-- cheat sheet -----------------------------------------------------------------------------------------------------------------------------
-- Ejercicios prácticos Limitación y Ordenamiento

-- 1. Consulta para obtener los cinco paises mas pequeños 
-- en área de la tabla "country"
select * from country;
select Name, SurfaceArea 
from country 
order by SurfaceArea 
limit 5;

--2. Consulta para obtener los cinco empleados más jóvenes de la tabla "employees"
select first_name, last_name, birth_date 
from employees 
order by birth_date desc 
limit 5;

--3. Consulta para obtener los cinco departamentos con los nombres más largos de la 
-- tabla "departments"
select * from departments;
select dept_name 
from departments 
order by length(dept_name) desc
limit 5;

--4. Consulta para obtener los 20 países con la mayor población de la tabla "country"
select * from country;
select Name, Population from country
order by Population desc
limit 20;


--Funciones de Agregación -> extraer información de una columna
COUNT, SUM, AVG, MAX, MIN
select * from country;
select count(*) as 'Total paises', -- contar el total
sum(SurfaceArea) as 'Area total', -- sumar cada numero
avg(LifeExpectancy) as 'Promedio Area', -- calcular promerio
min(LifeExpectancy) as 'Minima Esperanza de Vida', -- sacar el minimo
max(LifeExpectancy) as 'Minima Esperanza de Vida' from country; -- sacar maximo

# Enconar un intervalo típico para la esperanza de vida

select * from country;
opciones
select avg(LifeExpectancy) as 'media' from country; # sacar el promedio

select avg(LifeExpectancy) as 'media', 
stddev(LifeExpectancy) as 'Desviacion Estandar' 
from country; # desviacion estandar

#sacar el intervalo, limite inferior (redondear)
select round(avg(LifeExpectancy) - stddev(LifeExpectancy)) as 'LimI',  #sacar el intervalo, limite superior
round(avg(LifeExpectancy) + stddev(LifeExpectancy)) as 'Lsup' 
from country; 

GROUP BY -> Agrupar datos para aplicarles alguna función de agregación
select * from country;
-- Encontrar la superficie total de cada contente (se tiene que sumar todas las superficies de los continentes)
select Continent,sum(SurfaceArea) as 'Area total' from country
group by Continent;

-- Encontrar la ezperanza de vida media para cada continente
select Continent,avg(LifeExpectancy) as 'Esperanza de vida media' from country
group by Continent
order by avg(LifeExpectancy) desc;

HAVING-> es como where pero para datos agrupados, compara función de agregación de una columna aplicada sobre algo . group by -> having -> order by

-- Mostrar los continentes con una esperanza de vida media mayor a 70 años
select Continent, avg(LifeExpectancy) as 'Esperanza de vida' 
from country 
group by Continent 
having avg(LifeExpectancy) > 70 
order by avg(LifeExpectancy);

-- Funciones de agregación
-- funciones de agregación usando la tabla numpidb

-- 1. obtener el indice de masa corporal promedio para las mujeres y para los hombres
select * from imc;
select sexo, round(avg(imc),3) as IMG_AVG from imc group by sexo;

-- 2. Calcular la edad promedio de los estudiantes
select * from imc;
select round(avg(edad)) as "Edad promedio" from estudiantes;
-- 3. obtener el maximo indice de masa corporal para cada edad 
SELECT edad,min(imc) as "IMC minimo",
round (avg(imc)) as "IMC Promedio",
 max(imc) as "IMC maximo" 
 FROM imc GROUP BY edad;
 
 -- ejercicio erróneo, sql no sabe qué hacer con las otras tablas si no se les aplicó una función de agregación o no están agrupadas.

SELECT * FROM imc GROUP BY edad;
SELECT @@sql_mode; comprobación, estándar sql activado


-- llaves Primarias y Foráneas
-- LLAVE PRIMARIA

-- La clave primaria se utiliza para identificar en forma unica cada linea en la tabla. No tiene valores nulos.

-- LLAVE FORANEA
-- Una llave foranea es una limitacion referencial entre dos tablas.
-- la clave foranea identifica un campo en una tabla (tabla hoja o referendo) que 
-- refiere a un campo de otra tabla (tabla padre o referenciada)

-- JOINS (INNER JOIN) -> Relacionar o combinar dos o mas tablas
-- toma elementos en comun

LEFT JOIN
Tomar los valores de la tabla de izquierda.
RIGHT JOIN
tomar valores de la tabla derecha.

INNER JOIN  (datos comunes entre ambas tablas)
-- INNER JOIN
select * from estudiantes;
select * from secciones;

select E.nombre as estudiante, S.id as seccion from estudiantes E -- tabla de izquierda
JOIN secciones S 
ON E.seccion_id = S.id;-- campos que queremos relacionar


LEFT JOIN (datos de izquierda) 
select * from estudiantes;
select * from secciones;

select * from estudiantes E 
left join secciones S
on E.seccion_id = S.id;

RIGHT JOIN (datos de la derecha)

select * from estudiantes;
select * from secciones;

select * from estudiantes E -- tabla de izquierda
right join secciones S
on E.seccion_id = S.id;

JOIN con múltiples tablas
select * from employees;  -- emp_no PK
select * from dept_emp;  -- emp_no PK, dept_no PK
select * from departments; -- dept_no PK
select * from salaries; -- emp_no
-- fucionar employees y emp_no
-- department, employees, emp_no
select 
E.first_name as Nombre, 
E.last_name as Apellido, 
S.salary as Salario,
D.dept_name as Departamento 
from employees E
join dept_emp DE
on E.emp_no = DE.emp_no -- columnas relacionadas
join departments D 
on DE.dept_no = DE.dept_no
join salaries S 
on S.emp_no = E.emp_no; -- columnas relacionadas 

ejercicio 1 joins
Determinar el salario promedio de cada departamento y ordenar los resultados de mayor a menor
-- 1 tabla con departamentos y salario promedio (nombre del departamento y salario promedio)
análisis
select * from employees;  -- emp_no PK
select * from dept_emp;  -- emp_no PK, dept_no PK
select * from departments; -- dept_no PK
select * from salaries; -- emp_no

select D.dept_name as Departamento, avg(S.salary) as "Salario Promedio" from departments D
join dept_emp DE 
on DE.dept_no = D.dept_no
join salaries S
on S.emp_no= DE.emp_no
group by D.dept_name
order by avg(S.salary) desc;
sección 16: P2.- Consultas avanzadas

Cláusula UNION Y UNION ALL
union all -> unir una tabal encima de la otra
Unir tablas con las mismas columnas
select * from country;
select Name, Continent from country where Population > 150000000
union all
select Name, Continent from country where SurfaceArea > 9000000;

union-> no repetir datos
union
select * from country;
select Name, Continent from country where Population > 150000000
union 
select Name, Continent from country where SurfaceArea > 9000000;

Subconsultas (extraer informacion)
consultas anidadas (el resultado de una consulta como entrada para otra consulta).

subconsultas select:
select columna, (select subconsulta) as alias from tabla;  nueva columna

usando where no hace una nuevo columna
select columna
from tabla
where columna in (select subconsulta);

usando having (es como where pero para datos agrupados)
select columna
from tabla
group by columna
having columna in (select subconsulta);

usando exists
*combinar tablas con subconsultas o joins


select columna
from tabla
where exists (select subconsulta);

subconsultas con exits—---------------------
-- existe una ciudad con un cierto número de habitantes

select name
from country
where exists ( -- booleano
	select * -- seleccionar todas las filas
    from city
    where city.CountryCode = country.Code -- ciudades con paises
    and city.Population > 8000000 -- que cumpla con la condición 
    )

subconsulta -> select—--------------------- por cada columna, una subconsulta, un solo resultado
-- SELECT column1, columna2, (subconnsulta) from tabla;
-- use world;

-- nombre country y lenguaje mas hablado
-- extraer el mayor poncentaje del Languaje

select 
	Name as Pais,
    (select Language from countrylanguage 
    where CountryCode = country.Code 
    order by Percentage desc
	limit 1) as Lenguaje,
	(select Percentage from countrylanguage 
    where CountryCode = country.Code 
    order by Percentage desc
	limit 1) as Porcentaje
from country;
subconsulta con select —-------------------------

select * from country;
select Name,Region,LifeExpectancy  from country; (la consulta se hace sobre la subconsulta que se extrajo antes, es decir sobre las misma tablas)

select Region, LifeExpectancy 
from (select Name,Region,LifeExpectancy  from country) as tb
where LifeExpectancy > 70;

subconsulta con where—------------------------------

select Name from country;
select * from countrylanguage where Language = "Spanish";
select Name 
from country
where Code in (
	select CountryCode
    from countrylanguage
    where Language = 'Spanish'); 


subconsulta having—-------------------------------------------

select * from countrylanguage where CountryCode = "COL";

select count(*)
from countrylanguage
where countrylanguage.CountryCode = "COL";

select Name 
from country
having (
	select count(*)
    from countrylanguage
    where countrylanguage.CountryCode = country.Code
	)>5;

Ejercicios Prácticos Subconsultas—--------------------------


-- 1. Consultaa para obtener los empleaos con salarios superiores al salario promedio
use employees;
select * from salaries;

select (select concat(first_name," ",last_name) from employees where emp_no = salaries.emp_no) as Empleado , salary
from salaries
where salary > (
	select avg (salary) from salaries
);

-- 2. Consulta para obtener los paises cuya poblacion es mayor que la poblacion promedio
use world;
select * from country;

select Name, Population
from country
where Population > (
	select avg(Population) from country
    );

-- 3. Consulta para obtener los paises que tienen un area superior al area promedio de todos los paises de su continente

select Name, SurfaceArea
from country c1
where SurfaceArea > (
	select avg(SurfaceArea) from country where Continent = c1.Continent
    );

Identificación de consultas lentas
sql.ini
slow query lows
	parámetro-> long_query_time 

checar consultas lentas en mysql workbench

uso de índices
tipos
●	B-tree index
●	full-test index
●	spatial index
●	hash index
crear indices, modificaciones en bases de datos

create index idx_country_name on country (Name);
    
-- colocar unindice enel indice del paris(para consultas recurrentees) 
create index idx_city_countrycode on city (CountryCode)

-- limitar la cantidad de resultados
select * from city limit 10;




query cache
cacha consultas -> query_cache_size = 128m
cache resultados -> variable del sistema optimizer_switch tenga result_cache = on
cache índices-> innodb_buffer_pool_size = 1G
