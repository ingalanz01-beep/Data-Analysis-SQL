-- DIA 5 -----------
-- SUBCONSULTAS
-- obtener todos los episodios de the office

 SELECT * FROM Episodios
 WHERE serie_id = (SELECT serie_id FROM Series
WHERE titulo = 'The Office');
 
 -- ejercicio subconsultas
 SELECT * FROM series; -- titulo
 SELECT * FROM episodios; -- rating_imdb
 -- Escribe una consulta SQL que genere una lista de titulo de series cuyos episodios 
 -- en promedio tienen un rating de IMDb mayor a 8.
-- Utiliza una subconsulta para seleccionar todos los serie_id que cumplen con esta condición.
 
 SELECT titulo
FROM Series
WHERE serie_id IN (SELECT serie_id
                    FROM episodios
                    GROUP BY serie_id
                    HAVING AVG(rating_imdb) > 8);
 
-- Condicionales
-- IF
-- episodios con altos y bajos rating de IMDB
-- categorizar los episodios basadso en tu rating 
SELECT titulo,
	rating_imdb,
    IF(rating_imdb >= 8, 'ALTO', 'Bajo') AS 'Categoria de Rating'
FROM episodios
ORDER BY rating_imdb DESC;

-- ejemplo
-- categorizar actores en funcion de la fecha de nacimiento
SELECT nombre,
	YEAR(fecha_nacimiento) AS 'Año de Nacimiento',
	IF (YEAR(fecha_nacimiento) > 2000, 'Young', 'Old') AS 'Categoria de Actores'
FROM actores
ORDER BY fecha_nacimiento;
	
-- ELSE
-- ejemplo
-- clasificar series de netflix segun su año de lanzamiento
-- clasificar entre: nuevas, clasicas o antiguas
SELECT titulo,
	año_lanzamiento,
	CASE
		WHEN año_lanzamiento >= 2020 THEN 'Nueva'
        WHEN año_lanzamiento >= 2010 AND año_lanzamiento <= 2019 THEN 'Clasica'
        ELSE 'Antigua'
        END AS categoria 
	FROM series
    ORDER BY categoria DESC;
    
    -- ejercicio
    
SELECT titulo,
	CASE 
        WHEN año_lanzamiento <= 2010 THEN 'Antigua'
        WHEN año_lanzamiento >= 2010 THEN 'Reciente'
        ELSE 'Otro'
    END AS 'Antigüedad'
    FROM Series;
    -- 
SELECT titulo,
    CASE 
        WHEN año_lanzamiento >= 2010 THEN 'Reciente'
        ELSE 'Antigua'
    END AS 'Antigüedad'
    FROM Series;

-- ejercicio

SELECT titulo, 
    CASE 
        WHEN genero = 'Drama' THEN 'Dramático'
        WHEN genero = 'Comedia' THEN 'Divertido'
        ELSE 'Otro'
	END AS 'Categoría de Género'
    FROM series;

-- CAST()
 describe episodios;
 
SELECT * FROM episodios
WHERE CAST(fecha_estreno AS DATE) > '2010-01-01';
-- UNSIGNED XXX
SELECT * FROM episodios
WHERE CAST(fecha_estreno AS UNSIGNED) > '2010-01-01';

-- ejercicio
describe series;
SELECT 
    titulo,
    CAST(año_lanzamiento AS CHAR) AS "Año de Lanzamiento"
FROM series;

-- campos de fecha

SELECT fecha_estreno, YEAR(fecha_estreno), 
MONTH(fecha_estreno)
FROM episodios;
-- DATE_ADD
-- agregar 30 dias a la fehcade estreno 
SELECT fecha_estreno,
DATE_ADD(fecha_estreno, INTERVAL -30 DAY)
FROM episodios;	

-- DATEDIF
-- cuantos dias pasaron del estreno al dia de hoy
SELECT *,
DATEDIFF(fecha_estreno, CURDATE()) AS diasdeestreno-- sacar la diferencia entre dos fechas
FROM episodios;
 
SELECT *,
DATEDIFF(CURDATE(), fecha_estreno) AS diasdeestreno-- sacar la diferencia entre dos fechas
FROM episodios;
 
 -- Funciones de manupulacion de texto
 SELECT UPPER(titulo) AS Titulo_Mayusculas FROM Series; -- convertir todas las letras de un campo en mayusculas
 SELECT LOWER(nombre) AS nombre_en_el_minisculas FROM Actores; -- todos los nombres en minusculas
 SELECT CONCAT(titulo, ' (', año_lanzamiento, ')') AS Titulo_Año FROM Series; -- concatenar todos los elementos dentro del parentesis, separados por comas 
 SELECT titulo, SUBSTRING(titulo, 1, 5) AS Extracto_Titulo FROM Episodios; -- extraer una parte espesifica de una cadena de texto / extrae primeros 5 caracteres de titulo ed cada episodio
 SELECT titulo, LENGTH(titulo) AS Longitud_Titulo FROM series; -- sacar la cantidad de caracteres de la cadena de texto
 
 -- LEFT Y RIGHT // tomar caracteres desde derecha o desde izquierda
 SELECT 
	titulo,
    LEFT(titulo, 3) AS Inicio_Titulo,
    RIGHT(titulo, 3) AS Fin_Titulo
FROM Series;
 -- ejercicio
 SELECT SUBSTR(titulo,1,5) AS primeros_cinco_caracteres FROM Episodios;
 
 -- Funciones matematicas
 -- Redondear un resultad
 SELECT titulo, duracion/60.0 AS Horas_Completa, ROUND(duracion/60.0, 0) AS Horas_Completa_Redondeado FROM Episodios;
-- derondea numero hacia arriba, hacia el entero mas cercano. redondea 1 si esta cerca de 60 y si se pasa redondea otro
SELECT titulo, duracion, CEILING(duracion/60.0) AS Horas_Completas FROM Episodios;
-- lo contrario de CEILING redondea a un numero mas abajo hasta el entero mas cercano
SELECT titulo, duracion, FLOOR(duracion/60) AS Horas_Completas FROM Episodios;

-- ejercicio
SELECT * FROM episodios;
-- redodnear el rating_imdb a 1
SELECT CEILING(rating_imdb) AS rating_redondeado FROM Episodios;
 
 -- Proyecto del dia 5
 -- utiliza una subconsulta para identificar los tres géneros mas populares (en función de la cantidad de series) (3)
-- para cada genero, identifica titulo de la serie, año de lanzamiento y rating de imdb promedio (0)

-- recomendaciones:
-- utilizar una subconsulta que seleccione los géneros y cuente la cantidad de series en cada genero (2)
-- ordena lso resultados por cantidad de serie de manera descendente y limita los resultados a tres
-- en la consulta principal filtrar las series que correspondan a dichos tres géneros utilizando la clausula IN.
-- Puedes unir la tabla Series con la tabla Episodios para obtener el ranking de imdb promedio (1)
-- titulo, año_lanzamiento, genero 

-- identificar los tres géneros mas populares en netflix según la cantidad de series que los géneros tengas
-- mostrar series mas populares dentro de estos géneros top (3)
 
SELECT * FROM episodios; -- raiting_imdb
SELECT * FROM series; -- genero, titulo de dal serie, año_lamzamiento, 
-- sacar el promedio del imdb

SELECT 
	Series.titulo AS 'Titulo de la Serie', 
	Series.año_lanzamiento AS 'Año de lanzamiento',
	Series.genero AS 'Genero',
	AVG(Episodios.rating_imdb) AS 'Rating Promeio IMDB'	
FROM Series
JOIN Episodios ON Series.serie_id = Episodios.serie_id
WHERE 
	Series.genero IN (SELECT genero FROM( 
						SELECT genero, COUNT(*) AS Cantidad_de_Series 
						FROM Series
						GROUP BY genero
                        ORDER BY Cantidad_de_Series DESC
						LIMIT 3) AS top3)
GROUP BY
	Series.serie_id
ORDER BY
	'Rating Promedio IMDB' DESC;