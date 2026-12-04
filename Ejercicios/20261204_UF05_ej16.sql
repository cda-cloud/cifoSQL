/**************************************************************************/
/***** Ejercicio 16. Stored Procedures ************************************/
/**************************************************************************/



/*******************************************/
/*** Usando la Base de Datos nominas: ******/
/*******************************************/
USE nominas;


-- Ejercicio 1. Stored Procedure: sp_empleados_departamento 
--        Crear un Stored Procedure al cual se le envíe como parámetro de entrada el 
--        pk_departamento y que devuelva los empleados que trabajan en el mismo:  
--        o Campos a devolver:  
--          pk_empleado, nombre_completo, fk_departamento, nombre departamento 
--        o Si el departamento no existe, que devuelva el mensaje:  
--          'El departamento no existe' 
--        o Si no hay empleados en el departamento, que devuelva el mensaje:  
--          'El departamento no tiene empleados' 

DROP PROCEDURE IF EXISTS sp_empleados_departamento;

DELIMITER $$

CREATE PROCEDURE sp_empleados_departamento(IN id_depto INT)
    BEGIN
        DECLARE nombre_depto VARCHAR(50);
        IF EXISTS (SELECT * FROM departamento dep WHERE dep.pk_departamento = id_depto) THEN            
            SELECT d.departamento
              INTO nombre_depto
              FROM departamento d
             WHERE d.pk_departamento = id_depto
            ;
            IF EXISTS (SELECT * FROM empleado emp WHERE emp.fk_departamento = id_depto) THEN
                SELECT emp.pk_empleado,
                       CONCAT_WS(' ', emp.nombre, emp.apellido) AS nombre_completo,
                       emp.fk_departamento,
                       dep.departamento AS nombre_departamento
                  FROM empleado emp
                       JOIN departamento dep
                            ON emp.fk_departamento = dep.pk_departamento
                ;            
            ELSE
                SELECT CONCAT('El departamento ', id_depto, '-', nombre_depto, ' no tiene empleados') AS mensaje;
            END IF;
        ELSE
            SELECT CONCAT('El departamento ', id_depto, ' no existe') AS mensaje;
        END IF;
    END$$
DELIMITER ;

-- Prueba del resultado del procedure:
-- -- Departamento que existe y tiene empleados:
CALL sp_empleados_departamento(1);

-- -- Departamento que existe y no tiene empleados:
CALL sp_empleados_departamento(8);

-- -- Departamento que no existe:
CALL sp_empleados_departamento(10);


/***********************************************/
/*** Utilizando la Base de Datos jardineria: ***/
/***********************************************/
USE jardineria;


-- Ejercicio 2: Clasificación del nivel de stock de un producto (IF / ELSEIF / ELSE)
--        Crea un Stored Procedure al cual denominarás sp_clasificar_stock_producto que reciba
--        como parámetro de entrada codigo_producto y devuelva mediante un parámetro de salida
--        estado_stock el nivel de inventario del producto:
--          o Si cantidad_en_stock es menor o igual a 0: 'Sin stock'.
--          o Si cantidad_en_stock está entre 1 y 15 (ambos inclusive): 'Stock bajo'.
--          o Si cantidad_en_stock es mayor que 15: 'Stock disponible'.
--          o Si el código de producto no existe en la tabla producto: 'Producto no encontrado'.

DROP PROCEDURE IF EXISTS sp_clasificar_stock_producto;

DELIMITER $$

CREATE PROCEDURE sp_clasificar_stock_producto(IN codigo_producto VARCHAR(15), OUT estado_stock VARCHAR(50))
    BEGIN
        -- DECLARE est_stock VARCHAR(50);
        DECLARE cantidad_stock SMALLINT;
        IF EXISTS (SELECT * FROM producto prod WHERE prod.pk_producto = codigo_producto) THEN
            SELECT p.cantidad_en_stock
              INTO cantidad_stock
              FROM producto p
             WHERE p.pk_producto = codigo_producto
            ;
            IF cantidad_stock <= 0 THEN
                SET estado_stock = 'Sin stock';           
            ELSEIF (cantidad_stock >= 1 AND cantidad_stock <= 15) THEN
                SET estado_stock = 'Stock bajo';
            ELSEIF (cantidad_stock > 15) THEN
                SET estado_stock = 'Stock disponible';
            ELSE
                SET estado_stock = 'Caso imprevisto';   -- No debería llegar a este caso salvo NULL
            END IF;
        ELSE
            SET estado_stock = 'Producto no encontrado';
        END IF;
    END$$
DELIMITER ;


-- Prueba del resultado del procedure:
-- -- Producto que no existe:
CALL sp_clasificar_stock_producto('XXXXXX',@o_estado_stock);
SELECT @o_estado_stock;
-- -- Producto que existe y tiene stock = 0:
CALL sp_clasificar_stock_producto('OR-214',@o_estado_stock);
SELECT @o_estado_stock;
-- -- Producto que existe y tiene stock = 1:
CALL sp_clasificar_stock_producto('OR-233',@o_estado_stock);
SELECT @o_estado_stock;
-- -- Producto que existe y tiene stock = 15 (valor máximo del caso de stock bajo):
CALL sp_clasificar_stock_producto('11679',@o_estado_stock);
SELECT @o_estado_stock;
-- -- Producto que existe y tiene stock = 50:
CALL sp_clasificar_stock_producto('FR-108',@o_estado_stock);
SELECT @o_estado_stock;




-- Ejercicio 3: Categorización del volumen de pagos de un cliente (CASE) 
--        Crea un Stored Procedure al cual llamarás sp_evaluar_cliente_pagos que reciba el 
--        parámetro codigo_cliente y muestre un mensaje (SELECT) con el nombre del cliente, el 
--        total acumulado pagado en la tabla pago (usando 0 si no tiene pagos registrados) y su 
--        categoría según el importe total acumulado: 
--          o Menor de 1000: 'Cliente inicial' 
--          o De 1000 a 10000 (inclusive): 'Cliente habitual' 
--          o Mayor de 10000: 'Cliente VIP' 
--        Utiliza una estructura CASE para asignar la categoría.


DROP PROCEDURE IF EXISTS sp_evaluar_cliente_pagos;

DELIMITER $$

CREATE PROCEDURE sp_evaluar_cliente_pagos(IN codigo_cliente INT)
    BEGIN
        IF EXISTS (SELECT * FROM cliente cli WHERE cli.pk_cliente = codigo_cliente) THEN
              SELECT c.pk_cliente,
                     SUM(IFNULL(p.total, 0)) AS total_acumulado_pagado,
                     (CASE 
                          WHEN SUM(IFNULL(p.total, 0)) = 0 THEN 'Cliente sin pagos registrados'
                          WHEN SUM(IFNULL(p.total, 0)) < 1000 THEN 'Cliente inicial'
                          WHEN (SUM(IFNULL(p.total, 0)) >= 1000 AND SUM(IFNULL(p.total, 0)) <= 10000) THEN 'Cliente habitual'
                          WHEN SUM(IFNULL(p.total, 0)) > 10000 THEN 'Cliente VIP'
                      END
                     ) AS categoria_cliente                   
                FROM cliente c
                     LEFT JOIN pago p
                               ON c.pk_cliente = p.fk_cliente
               WHERE c.pk_cliente = codigo_cliente
            GROUP BY c.pk_cliente   
            ;            
        ELSE
            SELECT CONCAT('El cliente con ID ', codigo_cliente, ' no existe') AS mensaje;
        END IF;
    END$$
DELIMITER ;


-- Prueba del resultado del procedure:
-- -- Cliente con pagos de 929 (cliente inicial):
CALL sp_evaluar_cliente_pagos(9);
-- -- Cliente con pagos de 4000 (cliente habitual):
CALL sp_evaluar_cliente_pagos(1);
-- -- Cliente con pagos de 10926 (cliente VIP):
CALL sp_evaluar_cliente_pagos(3);
-- -- Cliente sin pagos registrados:
CALL sp_evaluar_cliente_pagos(12);
-- -- Cliente que no existe:
CALL sp_evaluar_cliente_pagos(50);






-- Ejercicio 4: Generación de calendario y detección de fechas sin pedidos
-- (REPEAT, tabla permanente y TEMPORARY TABLE)
--        Crea un Stored Procedure llamado sp_generar_fechas_sin_pedidos que reciba como
--        parámetro de entrada anio y realice las siguientes acciones:
--          1. Crear una tabla permanente de calendario llamada calendario_fechas con una
--              columna fecha tipo DATE como clave primaria (PRIMARY KEY). Esta tabla debe conservar
--              las fechas de distintos años que se vayan cargando en ejecuciones sucesivas.
--          2. Comprobación de pedidos: Verificar si existen registros en la tabla pedido
--              correspondientes al año anio: (YEAR(fecha_pedido) = anio).
--          3. Rellenar el año haciendo uso de un bucle REPEAT: Si hay pedidos en ese año, inserta
--              todas las fechas desde el 1 de enero hasta el 31 de diciembre del anio recibido, usando
--              un bucle REPEAT ... UNTIL ... END REPEAT. Evita duplicados si el año ya estaba
--              cargado previamente en calendario_fechas. Para ello puedes usar la sentencia INSERT
--              IGNORE.
--        4. Tabla temporal de resultado: Si hubo pedidos en anio, crea o reemplaza una tabla
--              temporal llamada fechas_sin_pedidos que almacene todas las fechas (campo fecha) de
--              ese año en las que no haya habido pedidos, junto con una columna dia_semana que indique
--              el día de la semana en minúsculas (lunes, martes, miércoles, jueves, viernes,
--              sábado, domingo), ordenada por fecha.
--        5. Si no hubo pedidos en anio, muestra un mensaje indicándolo.


DROP PROCEDURE IF EXISTS sp_generar_fechas_sin_pedidos;

DELIMITER $$

CREATE PROCEDURE sp_generar_fechas_sin_pedidos(IN anyo INT)
    BEGIN

    -- Crear la tabla de calendario
    CREATE TABLE IF NOT EXISTS calendario_fechas
    (
        fecha DATE PRIMARY KEY
    )
    ;

        IF EXISTS (SELECT * FROM pedido ped WHERE YEAR(ped.fecha_pedido) = anyo) THEN
              
              SELECT c.pk_cliente,
                     SUM(IFNULL(p.total, 0)) AS total_acumulado_pagado,
                     (CASE 
                          WHEN SUM(IFNULL(p.total, 0)) = 0 THEN 'Cliente sin pagos registrados'
                          WHEN SUM(IFNULL(p.total, 0)) < 1000 THEN 'Cliente inicial'
                          WHEN (SUM(IFNULL(p.total, 0)) >= 1000 AND SUM(IFNULL(p.total, 0)) <= 10000) THEN 'Cliente habitual'
                          WHEN SUM(IFNULL(p.total, 0)) > 10000 THEN 'Cliente VIP'
                      END
                     ) AS categoria_cliente                   
                FROM cliente c
                     LEFT JOIN pago p
                               ON c.pk_cliente = p.fk_cliente
               WHERE c.pk_cliente = codigo_cliente
            GROUP BY c.pk_cliente   
            ;            
        ELSE
            SELECT CONCAT('No hubo pedidos en el año ', anyo) AS mensaje;
        END IF;
    END$$
DELIMITER ;


-- Prueba del resultado del procedure:
-- -- Cliente con pagos de 929 (cliente inicial):
CALL sp_evaluar_cliente_pagos(9);
-- -- Cliente con pagos de 4000 (cliente habitual):
CALL sp_evaluar_cliente_pagos(1);
-- -- Cliente con pagos de 10926 (cliente VIP):
CALL sp_evaluar_cliente_pagos(3);
-- -- Cliente sin pagos registrados:
CALL sp_evaluar_cliente_pagos(12);
-- -- Cliente que no existe:
CALL sp_evaluar_cliente_pagos(50);