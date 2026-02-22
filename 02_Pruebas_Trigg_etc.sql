use BDEmpresa;

/* Prueba de Views: */
select * from VW_Stock_Categoria;
select * from VW_Stock_producto;

/* Prueba Procedure (Procedimientos almacenados) */
CALL proc_prod_vend ('Pantalla HP 15 vga-hdmi');
CALL proc_ventas_bajas_vendedor ('2');
call proc_actua_precio (1,35000);

/*Prueba funcion IVA */
SELECT 
    id_factura,
    id_producto,
    cantidad,
    precio_unitario,
    Neto,
    fn_calcular_iva(Neto) AS IVA,
    Neto + fn_calcular_iva(Neto) AS Total
FROM (SELECT 
        id_factura,
        id_producto,
        cantidad,
        precio_unitario,
        subtotal AS Neto
    FROM tbl_detalle_factura) t;

/* Prueba de Trigger (No pueden ingresar o actualizar valores negativo
en la tabla tbl_prducto*/

insert into tbl_producto (id_producto, nombre, precio, stock, id_categoria) 
values ('30', 'RAM DDR 64GB', - 100000, 30,1); /*Mensaje El stock no puede ser negativo*/

update tbl_producto /*Mensaje El precio no puede ser negativo */
set precio = -180000
where id_producto = 2;

