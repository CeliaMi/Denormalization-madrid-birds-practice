-- crear base de datos
CREATE DATABASE madrid_birds;
USE madrid_birds;
-- Parks table
CREATE TABLE parks (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    district TEXT
);

-- Birds table
CREATE TABLE birds (
    id INTEGER PRIMARY KEY,
    common_name TEXT NOT NULL,
    scientific_name TEXT,
    size_cm INTEGER
);

-- Sightings table
CREATE TABLE sightings (
    id INTEGER PRIMARY KEY,
    bird_id INTEGER,
    park_id INTEGER,
    date DATE,
    count INTEGER,
    FOREIGN KEY (bird_id) REFERENCES birds(id),
    FOREIGN KEY (park_id) REFERENCES parks(id)
);

-- Insert parks
INSERT INTO parks (id, name, district) VALUES
(1, 'Retiro', 'Retiro'),
(2, 'Casa de Campo', 'Moncloa-Aravaca'),
(3, 'Madrid Río', 'Arganzuela'),
(4, 'Quinta de los Molinos', 'San Blas'),
(5, 'Parque del Oeste', 'Moncloa-Aravaca');

-- Insert birds (8 species)
INSERT INTO birds (id, common_name, scientific_name, size_cm) VALUES
(1, 'Paloma bravía', 'Columba livia', 33),
(2, 'Gorrión común', 'Passer domesticus', 15),
(3, 'Urraca', 'Pica pica', 45),
(4, 'Carbonero común', 'Parus major', 14),
(5, 'Pato azulón', 'Anas platyrhynchos', 50),
(6, 'Pito real', 'Picus viridis', 32),
(7, 'Mirlo común', 'Turdus merula', 25),
(8, 'Cotorra argentina', 'Myiopsitta monachus', 28);

-- Insert sightings
INSERT INTO sightings (id, bird_id, park_id, date, count) VALUES
(1, 1, 1, '2025-01-10', 20),
(2, 2, 1, '2025-01-10', 15),
(3, 3, 2, '2025-01-11', 7),
(4, 5, 2, '2025-01-11', 12),
(5, 6, 3, '2025-01-12', 10),
(6, 7, 4, '2025-01-13', 5),
(7, 4, 1, '2025-01-14', 10),
(8, 2, 5, '2025-01-14', 18),
(9, 6, 1, '2025-01-15', 8),
(10, 3, 5, '2025-01-15', 8),
(11, 8, 1, '2025-01-12', 25),
(12, 8, 2, '2025-01-13', 40),
(13, 8, 3, '2025-01-15', 35);

-- primeras consultas
-- SELECT

-- SELECT TODO
SELECT * FROM birds;
SELECT * FROM sightings;


-- SELECT con columnas específicas:
SELECT common_name, size_cm FROM birds;

-- WHERE / filtros:
-- filtrar con el WHERE
SELECT common_name FROM birds WHERE id = 1;
SELECT * FROM birds WHERE size_cm > 30;

-- SELECT 
	-- Lo que QUIERO VER (las columnas o campos)
-- FROM
    -- De DÓNDE saco esos datos (las tablas)
-- WHERE
    -- Con qué CONDICIÓN (el filtrado)
    
    
  -- ORDER BY
  SELECT * FROM birds ORDER BY size_cm DESC;
  
  -- COUNT()
  -- ¿Cuántas observaciones de aves hay en total en todos los parques?
SELECT COUNT(*)
FROM sightings;

-- Para saber cuántas especies diferentes se han visto en total
SELECT COUNT(DISTINCT bird_id)
FROM sightings;


-- ¿Cuántos pájaros de cualquier especie se han visto en total en todas las observaciones?
SELECT SUM(count)
FROM sightings;

-- ¿Cuál fue la bandada más grande que se vio en una sola observación?
SELECT MAX(count)
FROM sightings;


-- AVG es para medias
SELECT AVG(size_cm)
FROM birds;

-- GROUP BY
-- Ejemplo Práctico: Total de Pájaros Vistos por Parque
SELECT park_id, SUM(count) AS TotalAvistado
FROM sightings
GROUP BY park_id;
-- Explicación: SQL te da una fila por cada park_id único y, en esa fila, te da la suma de los avistamientos solo para ese parque.


-- JOIN comando para juntar tablas
-- SELECT
    -- Columnas que quieres mostrar
-- FROM
    -- TablaA
-- JOIN
    -- TablaB ON TablaA.columna_llave = TablaB.columna_llave;



SELECT
    sightings.date,
    sightings.count,
    birds.common_name AS Especie,
    parks.name AS Parque,
    parks.district AS Distrito
FROM
    sightings
JOIN
    birds ON sightings.bird_id = birds.id
JOIN
    parks ON sightings.park_id = parks.id;
    
-- seguir trabajando con join

-- ¿Qué pájaro se vio en el avistamiento #11?
SELECT birds.common_name
FROM sightings
JOIN birds ON sightings.bird_id = birds.id
WHERE sightings.id = 11;
    
-- ¿En qué parque se vio la 'Urraca'?
SELECT parks.name
FROM sightings
JOIN birds ON sightings.bird_id = birds.id
JOIN parks ON sightings.park_id = parks.id
WHERE birds.common_name = 'Urraca';

-- Mostrar todos los avistamientos en el 'Retiro'
SELECT sightings.date, sightings.count, birds.common_name AS Especie
FROM sightings
JOIN birds ON sightings.bird_id = birds.id
JOIN parks ON sightings.park_id = parks.id
WHERE parks.name = 'Retiro';