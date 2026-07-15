--VISTA PARA LOS CIEN CLIENTES QUE MÁS HAN GASTADO
CREATE OR REPLACE VIEW top100_clientes AS
SELECT
    c.id_cliente,
    c.nombre,
    SUM(p.importe_total) AS total_gastado,
	COUNT(p.id_pedido) AS total_pedidos
FROM clientes c
JOIN pedidos p
    ON c.id_cliente = p.id_cliente
WHERE p.estado <> 'Cancelado'
GROUP BY
    c.id_cliente,
    c.nombre
ORDER BY total_gastado DESC
LIMIT 100;

select * from top100_clientes;
--------------------------------------------------
--PEDIDOS REALIZADOS EL 14 DE ABRIL DEL 2025
SELECT * FROM pedidos WHERE fecha = '2025-04-14';

--BUSCAR TODOS LOS PEDIDOS DEL CLIENTE CON ID: 37
select * from pedidos where id_cliente = '37';

--TOTAL DE DINERO EN TODOS LOS PEDIDOS
SELECT SUM(IMPORTE_TOTAL) FROM PEDIDOS;

--POSIBLES ESTADOS DE LOS PEDIDOS
SELECT DISTINCT ESTADO FROM PEDIDOS;

--PEDIDOS ENVIADOS
SELECT * FROM PEDIDOS WHERE ESTADO = 'Enviado';

--PRODUCTOS PERTENECIENTES A UNA CATEGORIA DETERMINADA (ELECTRONICA)
SELECT * FROM PRODUCTOS WHERE CATEGORIA = 'Electronica';

--CLIENTES Y SUS PEDIDOS
SELECT * FROM CLIENTES C
JOIN PEDIDOS P 
	ON C.ID_CLIENTE = P.ID_CLIENTE;

--EXPLAIN:
explain (analyze, buffers)
SELECT * FROM pedidos WHERE fecha = '2025-04-14'; --0,674ms

explain (analyze, buffers)
SELECT * FROM PEDIDOS WHERE ESTADO = 'Enviado';

explain (analyze, buffers)
select * from pedidos where id_cliente = '37';

explain (analyze, buffers)
SELECT * FROM PEDIDOS WHERE ID_PEDIDO = 123456;

explain (analyze, buffers)
SELECT * FROM CLIENTES C
JOIN PEDIDOS P 
	ON C.ID_CLIENTE = P.ID_CLIENTE;
----------------------------------------------------
----------------------------------------------------
--INDICES--

CREATE INDEX idx_fecha_pedido ON pedidos(fecha); --1

SELECT * FROM pedidos WHERE fecha = '2025-04-14'; --0,554ms
----------------------------------------------------
CREATE INDEX idx_cliente_pedido ON pedidos(id_cliente); --2

SELECT * FROM PEDIDOS WHERE id_cliente < 100; --1,314ms sin index//--1,134ms con index
----------------------------------------------------
CREATE INDEX idx_cliente_fecha_alta ON clientes(fecha_alta); --3
----------------------------------------------------
CREATE INDEX idx_productos_nombre ON productos(nombre); --4
----------------------------------------------------
CREATE INDEX idx_productos_stock ON productos(stock); --5
----------------------------------------------------
CREATE INDEX idx_lp_pedido ON lineas_pedido(id_pedido); --6
----------------------------------------------------
CREATE INDEX idx_lp_producto ON lineas_pedido(id_producto); --7
----------------------------------------------------
CREATE INDEX idx_prod_prov ON producto_proveedor(id_producto, id_proveedor); --8
----------------------------------------------------
CREATE INDEX idx_pedidos_cliente_cronologico ON pedidos(id_cliente, fecha); --9
----------------------------------------------------
--SQL para comprobar los índices--
SELECT *
FROM pg_indexes
WHERE schemaname = 'public';
-----------------------------------
explain (analyze, buffers)
select * from pedidos
where id_cliente = 37
order by fecha desc;
-----------------------------------
explain (analyze, buffers)
select * from pedidos p
join lineas_pedido lp
	on p.id_pedido = lp.id_pedido
join productos pr
	on lp.id_producto = pr.id_producto
where p.id_cliente = 37;
-----------------------------------