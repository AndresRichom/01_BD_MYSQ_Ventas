use BDEmpresa;

/*Restringir insertar valores negativos en tbl_productos
sqlstate lo dejamos en 45000 ya que es el CODIGO DEL ERROR*/
delimiter $$
create trigger trg_NoNegativo_tblproducto
before insert on tbl_producto
for each row
begin
	if new.precio < 0 then
		signal sqlstate '45000'
		set message_text = 'EL stock no puede ser negativo';
    end if;
end$$
delimiter ;

# Restringe actualizacion de valores negativos
DELIMITER $$

CREATE TRIGGER trg_NoNegativoUpdate_tblproducto
BEFORE UPDATE ON tbl_producto
FOR EACH ROW
BEGIN
    IF NEW.precio < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El precio no puede ser negativo';
    END IF;
END$$

DELIMITER ;