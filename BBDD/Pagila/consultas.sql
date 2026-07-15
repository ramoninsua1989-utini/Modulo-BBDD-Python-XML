--01.Actores que teñen de primeiro nome "Scarlett".
select * from actor where first_name = 'SCARLETT'; --NOMBRE EXACTAMENTE 'SCARLETT'
select * from actor where first_name ilike 'scarlett'; --NOMBRE NO DIFERENCIA MAYUSCULAS

--02.Actores que teñen de apelido "Lollobrigida".
select * from actor where last_name = 'LOLLOBRIGIDA';
select * from actor where last_name ilike 'lollobrigida';

--03.Actores que conteñan polo menos unha 'o' no seu nome.
select * from actor where first_name like '%O%';

--04.Actores que conteñan polo menos unha 'o' no seu nome e unha 'a' no seu apelido.
select * from actor where first_name like '%O%' and last_name like '%A%';

--05.Cidades que comezan por A.
select * from city where city like 'A%';

--06.Cidades que rematan en S.
select * from city where city like '%s';

--07.Cidades que pertencen ó país Mexico.
select * from city where country_id = (
select country_id from country where country ='Mexico');

--08.Clientes que residen na cidade de Bratislava.
select * from customer where address_id = (
select address_id from address where city_id = (
select city_id from city where city ='Bratislava'));

--09.Título, descrición e ano das películas que pertencen á categoría 'Sci-Fi'.
select title, description, release_year from film where film_id in (
select film_id from film_category where category_id = (
select category_id from category where name ='Sci-Fi'));
      --usando JOIN
SELECT f.title, f.description, f.release_year
FROM film f
JOIN film_category fc
    ON f.film_id = fc.film_id
JOIN category c
    ON fc.category_id = c.category_id
WHERE c.name = 'Sci-Fi';

--10.Título das películas nas que participa o actor de nome 'Bob' e apelido 'Fawcett'.
select title from film where film_id in (
select film_id from film_actor where actor_id = (
select actor_id from actor where first_name ilike 'bob' and last_name ilike 'fawcett'));
     --usando JOIN
select title 
from film f
join film_actor fa
	on f.film_id = fa.film_id
join actor a
	on fa.actor_id = a.actor_id
where first_name ilike 'bob' and last_name ilike 'fawcett';

--11.Dirección, distrito e cidade das tendas.
select a.address, a.district, c.city
from store s
join address a 
	on s.address_id = a.address_id
join city c
	on a.city_id = c.city_id;

--12.Títulos das películas da categoría 'Horror' que están dispoñibles na tenda de 'Lethbridge'.
SELECT DISTINCT f.title -- Seleccionamos títulos únicos de películas (evita duplicados por varias copias en inventario)
FROM film f -- Tabla principal: contiene la información de las películas
JOIN film_category fc
    ON f.film_id = fc.film_id -- Relaciona cada película con sus categorías
JOIN category c
    ON fc.category_id = c.category_id -- Permite acceder al nombre de la categoría (ej: Horror)
JOIN inventory i
    ON f.film_id = i.film_id -- Indica en qué inventario (copias físicas) está disponible cada película
JOIN store s
    ON i.store_id = s.store_id -- Relaciona cada copia con una tienda concreta
JOIN address a
    ON s.address_id = a.address_id -- Obtiene la dirección física de la tienda
JOIN city ci
    ON a.city_id = ci.city_id -- Permite filtrar por ciudad
WHERE c.name = 'Horror' -- Filtra solo películas de la categoría Horror
  AND ci.city = 'Lethbridge'; -- Filtra solo las tiendas ubicadas en Lethbridge

--13.Número de exemplares existentes da película titulada 'Academy Dinosaur'.
select count(*) as num_ejemplares from inventory inv
join film f
	on f.film_id = inv.film_id
	where f.title ilike 'Academy Dinosaur';

--14.Número de exemplares existentes da película titulada 'Academy Dinosaur' 
--que hai en cada unha das tendas, indicando tamén dirección e cidade da tenda.
select s.store_id, count(*) as num_ejemplares, a.address, c.city
from inventory inv
join film f
	on f.film_id = inv.film_id
join store s
	on inv.store_id = s.store_id
join address a
	on s.address_id = a.address_id
join city c
	on a.city_id = c.city_id
where f.title ilike 'Academy Dinosaur'
group by s. store_id, a.address, c.city;

--15.Listado de categorías e número de películas existentes de cada categoría, ordenadas de máis a menos.
select c.name, count(*) as ejemplares
from category c
join film_category fc
	on c.category_id = fc.category_id
join film f
	on fc.film_id = f.film_id
group by c.name
order by ejemplares desc;

--16.Título e suma dos importes dos alugueres das 10 películas máis rentables.
select f.film_id, f.title, SUM(p.amount) 
from film f 
join inventory i 
	on f.film_id = i.film_id
join rental r
	on i.inventory_id = r.inventory_id
join payment p
	on p.rental_id = r.rental_id
group by f.film_id, f.title
order by sum(p.amount) desc
limit 10;

--17.Nomes das categorías das que hai máis de 300 exemplares de películas.
select c.name, count(i.inventory_id)
from category c
join film_category fc
	on c.category_id = fc.category_id
join film f
	on f.film_id = fc. film_id
join inventory i
	on f.film_id = i.film_id
group by c.category_id, c.name
having count(i.inventory_id) > 300;

--18.Listado de categorías cun promedio de duración de película superior á media de duración global.
select c.name, avg(f.length)
from category c
join film_category fc
	on c.category_id = fc.category_id
join film f
	on f.film_id = fc.film_id
group by c.category_id, c.name
having avg(f.length) > (
select avg(length) from film);
