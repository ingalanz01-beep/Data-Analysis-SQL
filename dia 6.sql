-- consultas recursivas (Common Tabla Expression) CTE
WITH ListaEpisodios AS (
SELECT serie_id, episodio_id, titulo FROM episodios
),

ListaSeries AS (
SELECT serie_id, descripcion FROM series
)
-- dos CTEs
-- SELECT * FROM ListaEpisodios;
 -- generar un JOIN entre las dos CTE
SELECT * FROM ListaEpisodios
LEFT JOIN ListaSeries
ON ListaEpisodios.serie_id = ListaSeries.serie_id;

SELECT * FROM Episodios;

-- 
-- PRACICA 1

WITH CTE1 AS (
SELECT serie_id, MIN(fecha_estreno) AS 'Fecha del Primer Episodio' 
FROM Episodios
GROUP BY serie_id
)
SELECT S.titulo AS 'Título de la Serie', C.`Fecha del Primer Episodio`
FROM CTE1 C
INNER JOIN Series S
ON C.serie_id = S.serie_id
ORDER BY C.`Fecha del Primer Episodio` ASC;


-- PRACTICA 2
SELECT * FROM episodios;
SELECT * FROM series;

WITH CTE2 AS (
SELECT año_lanzamiento, COUNT(serie_id) AS 'total_series', genero
FROM series
GROUP BY serie_id
HAVING genero = 'Ciencia ficción'
ORDER BY año_lanzamiento
)
SELECT año_lanzamiento, `total_series` FROM CTE2;


-- ROW_NUMBER -------------
SELECT
titulo,
año_lanzamiento,
ROW_NUMBER() OVER (ORDER BY año_lanzamiento ASC) AS orden_lanzamiento
FROM series;

-- ejemplo 2 ROW_NUMBER
-- top 3 de series mas recientes

WITH OrdenSeries AS (
SELECT
titulo,
año_lanzamiento,
ROW_NUMBER() OVER (ORDER BY año_lanzamiento DESC) AS orden_lanzamiento
FROM series)

SELECT * FROM OrdenSeries
WHERE orden_lanzamiento IN (1,2,3);

-- Ejercicio

SELECT 
titulo,
año_lanzamiento,
ROW_NUMBER() OVER (ORDER BY año_lanzamiento DESC) AS clasificacion_global
FROM series;

-- PARTITION BY

SELECT
	titulo,
	genero,
    año_lanzamiento,
    ROW_NUMBER() OVER (PARTITION BY genero ORDER BY año_lanzamiento DESC) AS ranking_por_genero
    FROM series;

-- ejercicio

SELECT 
    temporada,
    titulo,
    fecha_estreno,
    ROW_NUMBER() OVER (PARTITION BY temporada ORDER BY fecha_estreno DESC) AS ranking_temporada
    FROM Episodios;
-- ejercicio
-- bloques por temporada-> ordenado por rating_imdb DESC-> Stranger Things -> ordenado por temporada y el rankingIMDB 
SELECT 
    temporada,
    titulo,
    rating_imdb,
    ROW_NUMBER() OVER (PARTITION BY temporada ORDER BY rating_imdb DESC) AS 'Ranking IMDb'
    FROM Episodios
	WHERE serie_id = 2
    ORDER BY temporada, 'Ranking IMDb';

-- funcion de ventana RANK() es como el hermano mayor de ROW_NUMBER

SELECT 
    titulo,
    rating_imdb,
    RANK() OVER (ORDER BY rating_imdb DESC) AS 'ranking_imdb'
    FROM Episodios;
    
-- DENSE_RANK(), es similar a RANK()
-- ES para cuando necesitamos una secuencia continua de rangos
-- funcionde ventana: asigna rangos a las filas, dentro de na determinada particion
-- DENSE_RANK(), no deja espacios en los valores ed clasificaion
-- RANK(), si deja espacios, y se salta valores del ranking
   -- en DENSE_RANK() simrpe sera continua y no se brincara numeros
   
   SELECT 
    titulo,
    rating_imdb,
    DENSE_RANK() OVER (ORDER BY rating_imdb DESC) AS ranking_imdb
    FROM Episodios;
    
-- ejercicio
SELECT 
    titulo,
    duracion,
    DENSE_RANK() OVER (ORDER BY duracion DESC) AS ranking_por_duracion
    FROM Episodios;

-- Expresiones regulares RegExp
-- Las expresiones regulares son patrones utilizados para 
-- encontrar una determinada combinacion de caracteres dentro de una cadena de texto
-- secuencia de caracteres que forman un patorn de busqueda

-- encontar todas als series que contiene la palabra "más" en su descripcion
SELECT titulo, descripcion
FROM Series
WHERE descripcion REGEXP '(?i)más';

SELECT titulo, descripcion
FROM Series
WHERE descripcion REGEXP '(?i)londres';

-- Proyecto dia 6
-- identificar las series mas exitosas en la base de datos NetflixDB
	-- numero de episodios, ratingimdb
-- series mas exitosas se definene por cantidad de episodios y rating promedio de IMDB
-- sew tiene que mostrar de forma eficiente
	-- una tabla con tres columnas: Titulo de la serie, cantidad de episodios y rating promedio de imdb
		-- rating promedio de la serie, por todos sus episodios
-- usando cte
-- titulo_serie, total_episodios, promedio_imdb(calificaciones)

-- series mas exitosas en funcion de la cantidad de episodios de cada serie

-- actores, actuaciones, episodios, series
SELECT * FROM actores;
SELECT * FROM actuaciones;
SELECT * FROM episodios;--  F -> serie_id, episodio_id, 
SELECT * FROM series; -- serie_id, titulo(serie), 
-- contar episodios
-- sacar promedio_imdb (calificaciones)
-- unir las tablas CTs -> consulta principal
WITH EpisodiosRecientes AS (
	SELECT
		serie_id,
        COUNT(episodio_id) AS num_episodios
	FROM Episodios
    GROUP BY serie_id        
),

Calificaciones AS (
	SELECT 
	serie_id,
    AVG(rating_imdb) AS promedio_imdb
    FROM Episodios
    GROUP BY serie_id
)

SELECT 
	s.titulo,
    er.num_episodios,
    c.promedio_imdb
FROM Series s
JOIN EpisodiosRecientes er ON s.serie_id = er.serie_id
JOIN Calificaciones c ON s.serie_id = c.serie_id
ORDER BY c.promedio_imdb DESC, er.num_episodios DESC;



 


    
    

