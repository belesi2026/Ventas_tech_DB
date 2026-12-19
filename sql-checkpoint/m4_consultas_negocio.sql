USE Ventas_Tech_DB

select 
month (fecha_venta)	as Mes,
sum (cantidad * precio_unitario) as Total_Facturado,
COUNT(*) as Cantidad_de_pedidos,
AVG(cantidad * precio_unitario) AS ticket_promedio
FROM VENTAS
GROUP BY MONTH (fecha_venta);

select top 5
id_producto,
SUM (cantidad) as unidades_vendidas,
sum (cantidad * precio_unitario) as Total_Facturado
from ventas 
group by ID_PRODUCTO
ORDER BY total_facturado desc;

select
id_cliente,
sum (cantidad * precio_unitario) as Total_Facturado,
count(*) as cantidad_de_pedidos
from VENTAS
group by id_cliente
having count(*) >1;

WITH Total_Productos_vendidos as (
select
id_producto,
sum (cantidad * precio_unitario) as Total_Facturado
from VENTAS
group by ID_PRODUCTO)
select
id_producto,
Total_Facturado,
case when Total_Facturado > (select avg(total_facturado) FROM Total_Productos_vendidos)
then 'por encima'
else 'por debajo'
end as 'estado_promedio'
from Total_Productos_vendidos;

-- El producto 1 concentra casi el 60% de la facturacion del top 5 de los mismos
-- El 66,66% de los productos se encuentra por debajo del promedio de facturación.
-- el 83% de los clientes volvieron a comprar.