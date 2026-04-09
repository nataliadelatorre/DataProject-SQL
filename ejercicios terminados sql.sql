-- ========================================
-- EJERCICIO 1
-- Crea el esquema de la BBDD.
-- ========================================


-- ========================================
-- EJERCICIO 2
-- Muestra los nombres de todas las películas con una clasificación por edades de ‘R’.
-- ========================================


select f.title ,f.release_year 
from film f 
where rating='R';

-- ========================================
-- EJERCICIO 3
-- Encuentra los nombres de los actores que tengan un “actor_id” entre 30 y 40.
-- ========================================


select actor_id,concat("first_name",' ',"last_name")as actor_name
from actor a 
where a.actor_id between 30 and 40 ;

-- ========================================
-- EJERCICIO 4
-- Obtén las películas cuyo idioma coincide con el idioma original.
-- ========================================


select f.title , f.language_id, f.original_language_id  
from film f 
where f.language_id =f.original_language_id ;

-- ========================================
-- EJERCICIO 5
-- Ordena las películas por duración de forma ascendente.
-- ========================================


select f.film_id ,f.title , f.rental_duration 
from film f 
order by f.length ASC;

-- ========================================
-- EJERCICIO 6
-- Encuentra el nombre y apellido de los actores que tengan ‘Allen’ en su apellido.
-- ========================================


select a.actor_id , a.first_name , a.last_name 
from actor a
where a.last_name ='ALLEN';

-- ========================================
-- EJERCICIO 7
-- Encuentra la cantidad total de películas en cada clasificación.
-- ========================================


SELECT rating AS clasificación, COUNT(*) AS cantidad_peliculas
FROM film
GROUP BY rating;

-- ========================================
-- EJERCICIO 8
-- Encuentra el título de películas ‘PG-13’ o duración mayor a 3 horas.
-- ========================================


SELECT title
FROM film
WHERE rating = 'PG-13'
   OR length > 180;

-- ========================================
-- EJERCICIO 9
-- Encuentra la variabilidad del coste de reemplazo.
-- ========================================


SELECT STDDEV(replacement_cost) AS variabilidad
FROM film;

-- ========================================
-- EJERCICIO 10
-- Encuentra la mayor y menor duración de una película.
-- ========================================


SELECT 
    MAX(length) AS mayor_duracion,
    MIN(length) AS menor_duracion
FROM film;

-- ========================================
-- EJERCICIO 11
-- Encuentra lo que costó el antepenúltimo alquiler ordenado por día.
-- ========================================


SELECT payment.amount, rental.rental_date
FROM payment
JOIN rental ON payment.rental_id = rental.rental_id
ORDER BY rental.rental_date desc
limit 1 offset 2;

-- ========================================
-- EJERCICIO 12
-- Encuentra películas que no sean ‘NC-17’ ni ‘G’.
-- ========================================


select title, rating  
FROM film
WHERE rating NOT IN ('NC-17', 'G');

-- ========================================
-- EJERCICIO 13
-- Promedio de duración por clasificación.
-- ========================================


SELECT rating, AVG(length) AS promedio_duracion
FROM film
GROUP BY rating;

-- ========================================
-- EJERCICIO 14
-- Películas con duración mayor a 180 minutos.
-- ========================================


SELECT title
FROM film
WHERE length > 180;

-- ========================================
-- EJERCICIO 15
-- ¿Cuánto dinero ha generado en total la empresa?
-- ========================================


SELECT SUM(amount) AS total_generado
FROM payment;

-- ========================================
-- EJERCICIO 16
-- Muestra los 10 clientes con mayor valor de id.
-- ========================================


select *
FROM customer
ORDER BY customer_id DESC
LIMIT 10;

-- ========================================
-- EJERCICIO 17
-- Actores que aparecen en ‘Egg Igby’.
-- ========================================


SELECT a.first_name, a.last_name
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
JOIN film f ON fa.film_id = f.film_id
WHERE f.title = 'Egg Igby';

-- ========================================
-- EJERCICIO 18
-- Selecciona todos los títulos únicos de películas.
-- ========================================


SELECT DISTINCT title
FROM film;

-- ========================================
-- EJERCICIO 19
-- Películas comedia con duración mayor a 180 minutos.
-- ========================================


SELECT f.title
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Comedy'
  AND f.length > 180;

-- ========================================
-- EJERCICIO 20
-- Categorías con promedio de duración superior a 110 minutos.
-- ========================================


SELECT c.name AS categoria, AVG(f.length) AS promedio_duracion
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
GROUP BY c.name
HAVING AVG(f.length) > 110;

-- ========================================
-- EJERCICIO 21
-- Media de duración del alquiler.
-- ========================================


select AVG(rental_duration )
from film;

-- ========================================
-- EJERCICIO 22
-- Crear columna con nombre completo de actores.
-- ========================================


SELECT CONCAT(first_name, ' ', last_name) AS nombre_completo
FROM actor;

-- ========================================
-- EJERCICIO 23
-- Número de alquileres por día.
-- ========================================


SELECT DATE(rental_date) AS fecha, COUNT(*) AS cantidad_alquileres
FROM rental
GROUP BY DATE(rental_date)
ORDER BY cantidad_alquileres desc;

-- ========================================
-- EJERCICIO 24
-- Películas con duración superior al promedio.
-- ========================================


sELECT title, length
FROM film
WHERE length > (SELECT AVG(length) FROM film);

-- ========================================
-- EJERCICIO 25
-- Número de alquileres por mes.
-- ========================================


SELECT 
  EXTRACT(YEAR FROM rental_date) AS año,
  EXTRACT(MONTH FROM rental_date) AS mes,
  COUNT(*) AS cantidad_alquileres
FROM rental
GROUP BY año, mes
ORDER BY año, mes;

-- ========================================
-- EJERCICIO 26
-- Promedio, desviación estándar y varianza del total pagado.
-- ========================================


SELECT 
  AVG(amount) AS promedio,
  STDDEV(amount) AS desviacion_estandar,
  VARIANCE(amount) AS varianza
FROM payment;

-- ========================================
-- EJERCICIO 27
-- Películas alquiladas por encima del precio medio.
-- ========================================


SELECT DISTINCT f.title
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE p.amount > (SELECT AVG(amount) FROM payment);

-- ========================================
-- EJERCICIO 28
-- Actores que han participado en más de 40 películas.
-- ========================================


SELECT actor_id
FROM film_actor
GROUP BY actor_id
HAVING COUNT(film_id) > 40;

-- ========================================
-- EJERCICIO 29
-- Películas y cantidad disponible en inventario.
-- ========================================


SELECT f.title,
       COUNT(i.inventory_id) AS cantidad_disponible
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
GROUP BY f.film_id, f.title
ORDER BY f.title;

-- ========================================
-- EJERCICIO 30
-- Actores y número de películas en las que han actuado.
-- ========================================


SELECT a.actor_id, concat(a.first_name , ' ', a.last_name ),
       COUNT(fa.film_id) AS numero_peliculas
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
ORDER BY numero_peliculas DESC;

-- ========================================
-- EJERCICIO 31
-- Películas y actores (incluyendo películas sin actores).
-- ========================================


SELECT f.title,
       CONCAT(a.first_name, ' ', a.last_name) AS actor
FROM film f
LEFT JOIN film_actor fa ON f.film_id = fa.film_id
LEFT JOIN actor a ON fa.actor_id = a.actor_id
ORDER BY f.title, actor;

-- ========================================
-- EJERCICIO 32
-- Actores y películas (incluyendo actores sin películas).
-- ========================================

SELECT CONCAT(a.first_name, ' ', a.last_name) AS actor,
       f.title AS pelicula
FROM actor a
LEFT JOIN film_actor fa ON a.actor_id = fa.actor_id
LEFT JOIN film f ON fa.film_id = f.film_id
ORDER BY actor, pelicula;

-- ========================================
-- EJERCICIO 33
-- Todas las películas y todos los registros de alquiler.
-- ========================================


SELECT f.title AS pelicula,
       r.rental_id,
       r.rental_date,
       r.return_date,
       r.customer_id
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id;

-- ========================================
-- EJERCICIO 34
-- 5 clientes que más dinero han gastado.
-- ========================================


SELECT c.customer_id,
       c.first_name,
       c.last_name,
       SUM(p.amount) AS total_gastado
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_gastado DESC
LIMIT 5;

-- ========================================
-- EJERCICIO 35
-- Actores cuyo nombre es 'Johnny'.
-- ========================================


SELECT actor_id, first_name, last_name
FROM actor
WHERE first_name = 'Johnny';

-- ========================================
-- EJERCICIO 36
-- Renombrar columnas first_name y last_name.
-- ========================================


SELECT first_name AS Nombre,
       last_name AS Apellido
FROM actor;

-- ========================================
-- EJERCICIO 37
-- ID más bajo y más alto en actor.
-- ========================================


SELECT MIN(actor_id) AS id_mas_bajo,
       MAX(actor_id) AS id_mas_alto
FROM actor;

-- ========================================
-- EJERCICIO 38
-- Cuenta total de actores.
-- ========================================


select count(actor_id )
from actor;

-- ========================================
-- EJERCICIO 39
-- Actores ordenados por apellido.
-- ========================================


select concat(a.first_name ,' ',a.last_name )
from actor a  
order by a.last_name asc;

-- ========================================
-- EJERCICIO 40
-- Primeras 5 películas.
-- ========================================



SELECT *
FROM film
LIMIT 5;

-- ========================================
-- EJERCICIO 41
-- Nombre más repetido entre actores.
-- ========================================


SELECT first_name AS nombre, COUNT(*) AS cantidad
FROM actor
GROUP BY first_name
ORDER BY cantidad DESC
LIMIT 1;

-- ========================================
-- EJERCICIO 42
-- Alquileres y clientes que los realizaron.
-- ========================================


select r.rental_id,
       r.rental_date,
       r.return_date,
       CONCAT(c.first_name, ' ', c.last_name) AS cliente
FROM rental r
JOIN customer c ON r.customer_id = c.customer_id
ORDER BY r.rental_date;

-- ========================================
-- EJERCICIO 43
-- Todos los clientes y sus alquileres (incluidos sin alquiler).
-- ========================================


select
    customer.customer_id,
    concat(customer.first_name, ' ',
    customer.last_name) as cliente,
    rental.rental_id,
    rental.rental_date
FROM 
    customer
LEFT JOIN 
    rental ON customer.customer_id = rental.customer_id;

-- ========================================
-- EJERCICIO 44
-- CROSS JOIN entre film y category.
-- ========================================


SELECT 
    film.film_id,
    film.title,
    category.category_id,
    category.name
FROM 
    film
CROSS JOIN 
    category;

 -- ========================================
-- EJERCICIO 45
-- Encuentra los actores que han participado en películas de la categoría 'Action'.
-- ========================================


    select DISTINCT
    actor.first_name,
    actor.last_name
FROM 
    actor
JOIN 
    film_actor ON actor.actor_id = film_actor.actor_id
JOIN 
    film ON film_actor.film_id = film.film_id
JOIN 
    film_category ON film.film_id = film_category.film_id
JOIN 
    category ON film_category.category_id = category.category_id
WHERE 
    category.name = 'Action';
 
    -- ========================================
-- EJERCICIO 46
-- Encuentra todos los actores que no han participado en películas.
-- ========================================


SELECT 
    actor.actor_id,
    actor.first_name,
    actor.last_name
FROM 
    actor
LEFT JOIN 
    film_actor ON actor.actor_id = film_actor.actor_id
WHERE 
    film_actor.actor_id = NULL;

-- ========================================
-- EJERCICIO 47
-- Selecciona el nombre de los actores y la cantidad de películas en las que han participado.
-- ========================================


SELECT CONCAT(
    actor.first_name,' ',
    actor.last_name),
    COUNT(film_actor.film_id) AS cantidad_peliculas
FROM 
    actor
JOIN 
    film_actor ON actor.actor_id = film_actor.actor_id
GROUP BY 
    actor.actor_id, actor.first_name, actor.last_name
ORDER BY 
    cantidad_peliculas DESC;

-- ========================================
-- EJERCICIO 48
-- Crea una vista llamada “actor_num_peliculas” que muestre los nombres de los actores y el número de películas en las que han participado.
-- ========================================


CREATE VIEW actor_num_peliculas AS
SELECT 
    a.actor_id,
    a.first_name,
    a.last_name,
    COUNT(fa.film_id) AS numero_peliculas
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name;

-- ========================================
-- EJERCICIO 49
-- Calcula el número total de alquileres realizados por cada cliente.
-- ========================================


select 
    customer.customer_id,concat(
    customer.first_name,' ',
    customer.last_name),
    COUNT(rental.rental_id) AS total_alquileres
FROM 
    customer
LEFT JOIN 
    rental ON customer.customer_id = rental.customer_id
GROUP BY 
    customer.customer_id, customer.first_name, customer.last_name
ORDER BY 
    total_alquileres DESC;

-- ========================================
-- EJERCICIO 50
-- Calcula la duración total de las películas en la categoría 'Action'.
-- ========================================


SELECT 
    SUM(film.length) AS duracion_total
FROM 
    film
JOIN 
    film_category ON film.film_id = film_category.film_id
JOIN 
    category ON film_category.category_id = category.category_id
WHERE 
    category.name = 'Action';

-- ========================================
-- EJERCICIO 51
-- Crea una tabla temporal llamada “cliente_rentas_temporal” para almacenar el total de alquileres por cliente.
-- ========================================


SELECT 
    customer.customer_id,
    customer.first_name,
    customer.last_name,
    COUNT(rental.rental_id) AS total_alquileres
FROM customer
LEFT JOIN rental 
    ON customer.customer_id = rental.customer_id
GROUP BY customer.customer_id, customer.first_name, customer.last_name;


-- ========================================
-- EJERCICIO 52
-- Crea una tabla temporal llamada “peliculas_alquiladas” que almacene las películas que han sido alquiladas al menos 10 veces.
-- ========================================


SELECT
    f.film_id,
    f.title,
    COUNT(r.rental_id) AS total_alquileres
FROM film f
JOIN inventory i
    ON i.film_id = f.film_id
JOIN rental r
    ON r.inventory_id = i.inventory_id
GROUP BY
    f.film_id, f.title
HAVING
    COUNT(r.rental_id) >= 10;

-- ========================================
-- EJERCICIO 53
-- Encuentra el título de las películas alquiladas por el cliente ‘Tammy Sanders’ que aún no se han devuelto.
-- ========================================


SELECT DISTINCT
    f.title
FROM customer c
JOIN rental r
    ON r.customer_id = c.customer_id
JOIN inventory i
    ON i.inventory_id = r.inventory_id
JOIN film f
    ON f.film_id = i.film_id
WHERE
    c.first_name = 'TAMMY'
    AND c.last_name  = 'SANDERS'
    AND r.return_date IS NULL
ORDER BY
    f.title ASC;

-- ========================================
-- EJERCICIO 54
-- Encuentra los nombres de los actores que han actuado en al menos una película de la categoría ‘Sci-Fi’.
-- ========================================


SELECT DISTINCT
    a.first_name,
    a.last_name
FROM actor a
JOIN film_actor fa
    ON fa.actor_id = a.actor_id
JOIN film_category fc
    ON fc.film_id = fa.film_id
JOIN category c
    ON c.category_id = fc.category_id
WHERE
    c.name = 'Sci-Fi'
ORDER BY
    a.last_name ASC, a.first_name ASC;

-- ========================================
-- EJERCICIO 55
-- Encuentra los actores que actuaron en películas alquiladas después del primer alquiler de ‘Spartacus Cheaper’.
-- ========================================


SELECT DISTINCT
    a.first_name,
    a.last_name
FROM actor a
JOIN film_actor fa
    ON a.actor_id = fa.actor_id
JOIN film f
    ON f.film_id = fa.film_id
JOIN inventory i
    ON i.film_id = f.film_id
JOIN rental r
    ON r.inventory_id = i.inventory_id
WHERE
    r.rental_date > (
        SELECT MIN(r2.rental_date)
        FROM rental r2
        JOIN inventory i2
            ON r2.inventory_id = i2.inventory_id
        JOIN film f2
            ON i2.film_id = f2.film_id
        WHERE f2.title = 'Spartacus Cheaper'
    )
ORDER BY
    a.last_name ASC,
    a.first_name ASC;

-- ========================================
-- EJERCICIO 56
-- Encuentra los actores que no han actuado en ninguna película de la categoría ‘Music’.
-- ========================================


SELECT
    a.first_name,
    a.last_name
FROM actor a
WHERE NOT EXISTS (
    SELECT 1
    FROM film_actor fa
    JOIN film_category fc
        ON fa.film_id = fc.film_id
    JOIN category c
        ON fc.category_id = c.category_id
    WHERE fa.actor_id = a.actor_id
      AND c.name = 'Music'
)
ORDER BY
    a.last_name ASC,
    a.first_name ASC;

-- ========================================
-- EJERCICIO 57
-- Encuentra las películas que fueron alquiladas por más de 8 días.
-- ========================================


SELECT DISTINCT
    f.title
FROM film f
JOIN inventory i
    ON f.film_id = i.film_id
JOIN rental r
    ON i.inventory_id = r.inventory_id
WHERE
    DATEDIFF(r.return_date, r.rental_date) > 8
ORDER BY
    f.title ASC;


-- ========================================
-- EJERCICIO 58
-- Encuentra las películas que son de la misma categoría que ‘Animation’.
-- ========================================


SELECT DISTINCT
    f.title
FROM film f
JOIN film_category fc
    ON f.film_id = fc.film_id
JOIN category c
    ON fc.category_id = c.category_id
WHERE
    c.category_id = (
        SELECT c2.category_id
        FROM category c2
        WHERE c2.name = 'Animation'
    )
ORDER BY
    f.title ASC;

-- ========================================
-- EJERCICIO 59
-- Encuentra las películas que tienen la misma duración que ‘Dancing Fever’.
-- ========================================


SELECT
    f.title
FROM film f
WHERE
    f.length = (
        SELECT f2.length
        FROM film f2
        WHERE f2.title = 'Dancing Fever'
    )
    AND f.title <> 'Dancing Fever'
ORDER BY
    f.title ASC;

-- ========================================
-- EJERCICIO 60
-- Encuentra los clientes que han alquilado al menos 7 películas distintas.
-- ========================================


SELECT
    c.first_name,
    c.last_name
FROM customer c
JOIN rental r
    ON c.customer_id = r.customer_id
JOIN inventory i
    ON r.inventory_id = i.inventory_id
GROUP BY
    c.customer_id, c.first_name, c.last_name
HAVING
    COUNT(DISTINCT i.film_id) >= 7
ORDER BY
    c.last_name ASC,
    c.first_name ASC;


-- ========================================
-- EJERCICIO 61
-- Encuentra la cantidad total de películas alquiladas por categoría.
-- ========================================


SELECT
    c.name AS categoria,
    COUNT(r.rental_id) AS total_alquileres
FROM category c
JOIN film_category fc
    ON c.category_id = fc.category_id
JOIN inventory i
    ON fc.film_id = i.film_id
JOIN rental r
    ON i.inventory_id = r.inventory_id
GROUP BY
    c.category_id, c.name
ORDER BY
    total_alquileres DESC;

-- ========================================
-- EJERCICIO 62
-- Encuentra el número de películas por categoría estrenadas en 2006.
-- ========================================


SELECT
    c.name AS categoria,
    COUNT(f.film_id) AS total_peliculas
FROM category c
JOIN film_category fc
    ON c.category_id = fc.category_id
JOIN film f
    ON fc.film_id = f.film_id
WHERE
    f.release_year = 2006
GROUP BY
    c.category_id, c.name
ORDER BY
    total_peliculas DESC;

-- ========================================
-- EJERCICIO 63
-- Obtén todas las combinaciones posibles de trabajadores con las tiendas.
-- ========================================


SELECT
    s.staff_id,
    s.first_name,
    s.last_name,
    st.store_id
FROM staff s
CROSS JOIN store st
ORDER BY
    s.last_name ASC,
    st.store_id ASC;

-- ========================================
-- EJERCICIO 64
-- Encuentra la cantidad total de películas alquiladas por cada cliente mostrando ID, nombre y apellido.
-- ========================================


SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.rental_id) AS total_alquileres
FROM customer c
JOIN rental r
    ON c.customer_id = r.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY
    total_alquileres DESC;


