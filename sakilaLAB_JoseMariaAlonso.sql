-- Utilice la base de datos Sakila.
use sakila;

-- Obtenga todos los datos de las tablas actor, film y custom
select *
from actor, film, customer;

-- Obtener títulos de películas.
select title
from film;

-- Obtén una lista única de idiomas de las películas bajo el alias language. Ten en cuenta que no te pedimos que obtengas el idioma de cada película, pero es un buen momento para pensar cómo podrías obtener esa información en el futuro.
 select distinct name as language
 from language;
 
-- 5.1 ¿Averigua cuántas tiendas tiene la empresa?
select count(store_id)
from store;

-- 5.2 ¿Averigua cuántos empleados tiene la empresa?
select count(staff_id)
from staff;

-- 5.3 ¿Devolver una lista solo con los nombres de los empleados?
select first_name
 from staff;

-- mas instrucciones

SELECT *
FROM actor
WHERE first_name = 'Scarlett';
SELECT *
FROM actor
WHERE last_name = 'Johansson';
SELECT COUNT(*) AS peliculas_disponibles
FROM inventory
WHERE inventory_id NOT IN (
    SELECT inventory_id
    FROM rental
    WHERE return_date IS NULL
);
SELECT COUNT(DISTINCT inventory_id) AS peliculas_alquiladas
FROM rental;
SELECT
    MIN(rental_duration) AS min_rental_period,
    MAX(rental_duration) AS max_rental_period
FROM film;
SELECT
    MIN(length) AS min_duration,
    MAX(length) AS max_duration
FROM film;
SELECT
    ROUND(AVG(length), 2) AS avg_duration
FROM film;
SELECT
    FLOOR(AVG(length) / 60) AS horas,
    MOD(ROUND(AVG(length)), 60) AS minutos
FROM film;
SELECT COUNT(*) AS peliculas_largas
FROM film
WHERE length > 180;
SELECT
    CONCAT(first_name, ' ', UPPER(last_name), ' - ', LOWER(email)) AS formatted_info
FROM customer;
SELECT MAX(LENGTH(title)) AS max_title_length
FROM film;







