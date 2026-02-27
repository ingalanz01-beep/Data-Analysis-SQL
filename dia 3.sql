SELECT * FROM usuarios; 

INSERT INTO usuarios (Nombre, Email, FechaRegistro) VALUES -- cabezales de valores a insertar en la tabla. al tener el autoincremental "AI" en primari key no es necesario agregar un dato para la llave en si
('Juan', 'juan.ejemplo@hotmail.com', '2024-06-01'); -- valores a insertar

SELECT * FROM usuarios;
SELECT * FROM comentarios;
SELECT * FROM publicaciones;


SELECT * FROM actores;
 
-- proyecto del dia 2 -
SELECT * from desarrolladores;


-- dia 3----
show tables;
-- SELECT * FROM episodios
-- SELECT episodio_id FROM episodios
SELECT episodio_id, titulo FROM episodios;

-- SELECT genero FROM series;
SELECT DISTINCT genero FROM series;

-- order by
SELECT titulo, duracion FROM episodios ORDER BY duracion DESC;

SELECT * FROM episodios LIMIT 5;
SELECT titulo, duracion FROM episodios ORDER BY duracion DESC LIMIT 5;

SELECT * FROM Series WHERE genero = 'Drama';
SELECT * FROM Series WHERE año_lanzamiento > 2010;


SELECT * FROM series WHERE año_lanzamiento < 2015;


SELECT titulo, duracion, rating_imdb FROM episodios
WHERE duracion > 45 AND rating_imdb >=9;

SELECT * FROM Series
WHERE genero = 'Comedia';

SELECT * FROM Series
WHERE (genero = 'Comedia' OR genero = 'Animacion');

-- <> diferente
-- todas las series que no sean de comedia
SELECT * FROM Series
WHERE genero <> 'Comedia';

-- usando NOT IN -> no incluir
SELECT * FROM Series
WHERE genero NOT IN ('Comedia');

SELECT * FROM Series
WHERE genero IN ('Comedia');
-- expandir
SELECT * FROM Series
WHERE genero IN ('Comedia', 'fantasia');

-- Clausula LIKE / series que contengan esa palabra en algun lugar del titulo / '%The%', (que comiencen)'The%' o que terminen '%The'
SELECT * FROM Series
WHERE titulo NOT LIKE '%The%';

-- funciones de agregado
-- SUM()----------
SELECT SUM(duracion) AS suma_duracion FROM Episodios;

SELECT SUM(duracion) AS suma_duracion FROM Episodios
WHERE serie_id = 5;
-- COUNT()-------------- 
SELECT COUNT(*) FROM Episodios
WHERE serie_id = 2 ;
-- MAX()--------------- valor maximo de una columna
SELECT MAX(duracion) FROM Episodios
WHERE serie_id = 2; 

-- MIN() -----------
SELECT MIN(duracion) FROM Episodios
WHERE serie_id = 2;
-- AVG()---------- promeidio
SELECT AVG(duracion) FROM Episodios
WHERE serie_id IN (1,2);

-- GROUP BY 
SELECT serie_id, AVG(duracion) AS promedio FROM Episodios
WHERE serie_id IN (1,2)
GROUP BY serie_id; --  agrupar los resultados por serie, como resultado: promedio de serie 1 y 2
-- puede funcionar sin funcioens de agregacion pero no es lo normal

SELECT serie_id, AVG(duracion) AS promedio, SUM(duracion) AS suma_duracion FROM Episodios
WHERE serie_id IN (1,2)
GROUP BY serie_id;

SELECT DISTINCT serie_id FROM Episodios;

SELECT serie_id FROM Episodios GROUP BY 1;

-- cuanto sepìdsodios por serie_id
SELECT serie_id, COUNT(episodio_id) AS count_episodios FROM Episodios GROUP BY serie_id;

SELECT serie_id, COUNT(episodio_id) AS count_episodios FROM Episodios GROUP BY 1; -- hace referencia a al pimer columna puesta en SELECT 

-- obtener el valor maximo de duracion de cada una de las series
SELECT serie_id, MAX(duracion) FROM Episodios GROUP BY 1;

-- 
SELECT año_lanzamiento, COUNT(serie_id) AS cantidad_de_series FROM Series
GROUP BY 1
ORDER BY año_lanzamiento ASC;

-- having
SELECT serie_id, COUNT(episodio_id) AS numero_episodios
FROM episodios
WHERE serie_id IN (2,12)
GROUP BY serie_id
HAVING COUNT(episodio_id) > 11;

SELECT serie_id, temporada, duracion FROM Episodios;

-- proyecto
-- ¿Quién es el actor o actriz que ha participado en la mayor cantidad de series?
SELECT actor_id, COUNT(serie_id) AS numero_de_series 
FROM actuaciones
GROUP BY actor_id;

-- ¿Cual es la serie con rating de imdb promedio mas alto?
SELECT serie_id, AVG(rating_imdb) AS rating_promedio
FROM episodios
GROUP BY serie_id
ORDER BY rating_promedio DESC;

-- ¿Cual es el episodio mas largo?
SELECT * FROM episodios
ORDER BY duracion DESC;


