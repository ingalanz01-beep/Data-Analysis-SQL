-- dia 4

SELECT * FROM actores;
SELECT * FROM actuaciones;
SELECT * FROM episodios;
SELECT * FROM series; 

-- JOINS
-- INNER JOIN unir tabla series y tabla actuaciones
SELECT * FROM Series
INNER JOIN Actuaciones -- unir a que tabla
ON Series.serie_id = Actuaciones.serie_id;-- definir sobre que clave se uniran las tablas
-- 
SELECT
Series.titulo, 
Actuaciones.personaje 
FROM Series
INNER JOIN Actuaciones -- unir a que tabla
ON Series.serie_id = Actuaciones.serie_id;
--
SELECT
s.titulo, 
a.personaje 
FROM Series AS s
INNER JOIN Actuaciones AS a-- unir a que tabla
ON s.serie_id = a.serie_id;
--
SELECT
s.titulo, 
a.personaje 
FROM Series AS s
INNER JOIN Actuaciones AS a-- unir a que tabla
ON s.serie_id = a.serie_id
WHERE s.serie_id = 1;

-- ejercicio

SELECT * FROM episodios;
SELECT * FROM series;  
-- unir series y episodios con serie_id
SELECT * FROM Series AS S
INNER JOIN Episodios AS E
ON S.serie_id = E.serie_id
limit 10;

-- ejercicio
SELECT * FROM episodios; --  tituloepisodio (titulo) duracion (duracion)
SELECT * FROM series;  --  titulolserie (titulo)

SELECT S.titulo AS titulo_serie, E.titulo AS titulo_episodio, E.duracion
FROM Series AS S
INNER JOIN Episodios AS E
ON S.serie_id = E.serie_id
WHERE S.titulo = 'Stranger Things';

-- LEFT JOIN
-- todas las series y cualquier episodio asociado a esas series, incluyendo series que aun no tiene eposodios
SELECT * FROM series;
SELECT * FROM episodios;

-- ejercicio
SELECT series.titulo AS 'Titulo de la Serie ',
	episodios.titulo AS 'Titulo de Episodios'
FROM series 
LEFT JOIN episodios 
ON series.serie_id = episodios.serie_id
ORDER BY series.titulo;

--  ejercicio 
SELECT * FROM series; -- titulo de la serie (titulo), 
SELECT * FROM episodios; -- titulo del episodio (titulo), rating IMDB (rating_imdb)

SELECT Series.titulo AS 'Título de la Serie',
	Episodios.titulo AS 'Título del Episodio',
    Episodios.rating_imdb AS 'Rating IMDB' 
    FROM series
    LEFT JOIN episodios
    ON Series.serie_id = Episodios.serie_id
    ORDER BY Series.titulo ASC;
 
 -- ejercicio

 SELECT Series.titulo AS 'Título de la Serie',
    Episodios.titulo AS 'Título del Episodio',
    Episodios.rating_imdb AS 'Rating IMDB'
FROM Series
LEFT JOIN Episodios
ON Series.serie_id = Episodios.serie_id
WHERE Series.titulo = 'Stranger Things'
ORDER BY Episodios.rating_imdb DESC;
 
 -- RIGHT JOIN 
 -- todas las series tendran un episodio asignado
 -- incluir todas las series sin importar si estan asociadas algun apisodio de la tabla episodios
 SELECT series.titulo AS 'Titulo de la Serie',
    episodios.titulo AS 'Titulo del Episodio'
    FROM episodios -- tabla de la derecha
    RIGHT JOIN series
    ON episodios.serie_id = series.serie_id
    ORDER BY series.titulo;
    
-- ejercicio
SELECT Series.titulo AS 'Título de la Serie',
    Episodios.titulo AS 'Título del Episodio Duración',
    Episodios.duracion AS 'Duración'
FROM episodios
RIGHT JOIN series
ON episodios.serie_id = series.serie_id
WHERE Episodios.duracion > 30 
ORDER BY Series.titulo;
    
-- UNION ALL
-- enlistar todas las series de ciencia ficcion y series de drama

SELECT * FROM series
WHERE genero = 'Ciencia ficcion'
UNION ALL
SELECT * FROM series
WHERE genero = 'Drama'
UNION ALL
SELECT * FROM series
WHERE genero = 'Drama';

-- UNION
SELECT * FROM series
WHERE genero = 'Ciencia ficcion'
UNION
SELECT * FROM series
WHERE genero = 'Drama';

SELECT * FROM episodios;

-- ejercicio
SELECT titulo FROM episodios
WHERE duracion > 20
UNION
SELECT titulo FROM episodios
WHERE rating_imdb > 9;
    
-- proyecto dia 4

-- ¿Qué géneros son más prevalentes en la tabla series?
-- Genera una lista de los diferentes géneros, junto con la 
-- cantidad de series de cada uno

SELECT genero, COUNT(*) AS cantidad_de_series
FROM series
GROUP BY genero
ORDER BY cantidad_de_series DESC;

-- ¿Cuáles son las tres series con mayor rating promedio 
-- de IMDB y cuantos episodios tiene cada una?
-- considera utilizar un JOIN para combinar los datos 
-- de la tabla de series con la de episodios
-- contar cuantos episodios tiene cada serie
SELECT * FROM episodios;
SELECT * FROM series;
-- 
SELECT Series.titulo, COUNT(Episodios.episodio_id) AS numero_de_episodios, AVG(episodios.rating_imdb) AS promedio_imdb -- titulo y cada episodio // 3 filas por mejor promedio
FROM Series 
INNER JOIN Episodios ON Series.serie_id = Episodios.serie_id
GROUP BY Series.serie_id
ORDER BY promedio_imdb DESC
LIMIT 3; 

-- ¿Cuál es la duración total de todos los episodios de la serie ‘Stranger Things’? //1 numero total
-- recomendaciones:
-- utilizar funciones de agregación como COUNT(),
-- junto con la clausula GROUP BY para contar series (agrupar series por genero o cuantas series hay por cada genero)
SELECT SUM(Episodios.duracion) AS duracion_total
FROM Series
INNER JOIN Episodios ON Series.serie_id = Episodios.serie_id
WHERE Series.titulo = 'Stranger Things';
-- ==
SELECT SUM(duracion) AS duracion_total
FROM Episodios
WHERE serie_id = 2;



        


















