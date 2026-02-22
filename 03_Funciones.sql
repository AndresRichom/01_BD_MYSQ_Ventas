use BDEmpresa;

#Habilitacion del Full group by:
SET sql_mode=(SELECT REPLACE(@@sql_mode,'ONLY_FULL_GROUP_BY',''));

# Funcion que obtiene Iva:
DELIMITER $$

CREATE FUNCTION fn_calcular_iva(p_monto DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN p_monto * 0.19;
END$$

DELIMITER ;

# Ejecutar la funcion en una consulta:
SELECT 
    id_factura,
    id_producto,
    cantidad,
    precio_unitario,
    Neto,
    fn_calcular_iva(Neto) AS IVA,
    Neto + fn_calcular_iva(Neto) AS Total
FROM (
    SELECT 
        id_factura,
        id_producto,
        cantidad,
        precio_unitario,
        subtotal AS Neto
    FROM tbl_detalle_factura
) t;
