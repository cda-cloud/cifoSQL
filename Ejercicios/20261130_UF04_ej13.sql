/**************************************************************************/
/***** Ejercicio 13. Subconsultas *****************************************/
/**************************************************************************/



/*******************************************/
/*** Usando la Base de Datos jardineria: ***/
/*******************************************/
USE jardineria;

/**********************************************************/
/*** Subconsultas con operadores básicos de comparación ***/
/**********************************************************/
-- 1. Devuelve el nombre del cliente con mayor límite de crédito.
SELECT cli.nombre_cliente
  FROM cliente cli
 WHERE cli.limite_credito = (SELECT MAX(c.limite_credito)
                               FROM cliente c
                            )
;


-- 2. Devuelve el nombre del producto que tenga el precio de venta más caro.
SELECT prod.nombre
  FROM producto prod
 WHERE prod.precio_venta = (SELECT MAX(p.precio_venta)
                              FROM producto p
                           )
;


-- 3. Devuelve el nombre del producto del que se han vendido más unidades. (Tenga en
--      cuenta que tendrá que calcular cuál es el número total de unidades que se han
--      vendido de cada producto a partir de los datos de la tabla detalle_pedido)
SELECT prod.nombre       
  FROM producto prod
 WHERE prod.pk_producto = (  SELECT p.pk_producto
                               FROM producto p
                                    JOIN detalle_pedido det
                                         ON det.fk_producto = p.pk_producto
                           GROUP BY p.pk_producto
                           ORDER BY SUM(det.cantidad) DESC
                           LIMIT 1
                          )
;

  SELECT p.pk_producto,
         SUM(det.cantidad) as ventas
    FROM producto p
         JOIN detalle_pedido det
              ON det.fk_producto = p.pk_producto
GROUP BY p.pk_producto
ORDER BY SUM(det.cantidad) DESC
;

SELECT p.nombre
  FROM producto p
 WHERE p.pk_producto = 'AR-009'
;
-- nombre del producto con más ventas: 'Thymus Vulgaris' 


-- 4. Los clientes cuyo límite de crédito sea mayor que los pagos que haya realizado. (Sin utilizar INNER JOIN).
SELECT * 
  FROM (
        SELECT cli.pk_cliente,
               cli.limite_credito,       
               (
                  SELECT SUM(pag.total)
                    FROM pago pag
                   WHERE cli.pk_cliente = pag.fk_cliente
                GROUP BY pag.fk_cliente
               ) AS total_pagos
          FROM cliente cli
       ) A
 WHERE limite_credito > total_pagos  
;

-- Utilizando JOIN para comprobar si el resultado es correcto:
SELECT cli.pk_cliente,
       cli.limite_credito,
       p.total_pagos
  FROM cliente cli
  JOIN (
          SELECT pag.fk_cliente,
                 SUM(pag.total) as total_pagos
            FROM pago pag
        GROUP BY pag.fk_cliente
       ) p ON cli.pk_cliente = p.fk_cliente
 WHERE cli.limite_credito > p.total_pagos  
;


-- 5. Devuelve el producto que más unidades tiene en stock.
SELECT prod.*
  FROM producto prod
 WHERE prod.cantidad_en_stock = (SELECT MAX(p.cantidad_en_stock)        -- NOTA: hay 35 productos que tienen cantidad en stock máxima
                                   FROM producto p
                                )
;
  
-- La cantidad en stock máxima es de 400 unidades:
SELECT MAX(p.cantidad_en_stock)
  FROM producto p
;


-- 6. Devuelve el producto que menos unidades tiene en stock.
SELECT prod.*
  FROM producto prod
 WHERE prod.cantidad_en_stock = (SELECT MIN(p.cantidad_en_stock)        -- NOTA: hay 1 úninco producto con cantidad_en_stock mínima (0 unidades en stock)
                                   FROM producto p
                                )
;
  
-- La cantidad en stock mínima es de 0 unidades:
SELECT MIN(p.cantidad_en_stock)
  FROM producto p
;


-- 7. Devuelve el nombre, los apellidos y el email de los empleados que están a cargo de Alberto Soria.
SELECT CONCAT_WS(' ', e.nombre, e.apellido1, e.apellido2) AS nombre_completo,
       e.email
  FROM empleado e
 WHERE e.fk_jefe = (SELECT emp.pk_empleado
                      FROM empleado emp
                     WHERE emp.nombre = 'Alberto'
                       AND emp.apellido1 = 'Soria'
                   )
;

-- Query para buscar 'Alberto Soria':
SELECT emp.*
  FROM empleado emp
 WHERE emp.nombre = 'Alberto'
   AND emp.apellido1 = 'Soria'
;  




/**********************************************************/
/*** Subconsultas con ALL y ANY ***************************/
/**********************************************************/

-- 8. Devuelve el nombre del cliente con mayor límite de crédito.
SELECT cli.nombre_cliente
  FROM cliente cli
 WHERE cli.limite_credito >= ALL (SELECT c.limite_credito       -- NOTA: utilizando "ALL", no hace falta poner MAX(c.limite_credito) en la subquery
                                    FROM cliente c
                                   WHERE c.Limite_credito IS NOT NULL
                                 )
;

-- Comprobación:
SELECT MAX(c.limite_credito)
  FROM cliente c
;   -- el máximo es 600000.00

SELECT cli.nombre_cliente
  FROM cliente cli
 WHERE cli.limite_credito = 600000.00
; 


-- 9. Devuelve el nombre del producto que tenga el precio de venta más caro.
SELECT prod.nombre
  FROM producto prod
 WHERE prod.precio_venta >= ALL (SELECT p.precio_venta
                                   FROM producto p
                                  WHERE p.precio_venta IS NOT NULL
                                )  
; -- NOTA: coincide con el valor del ejercicio 2, que se resolvía con un MAX(precio_venta) en la subquery


-- 10. Devuelve el producto que menos unidades tiene en stock.
SELECT prod.*
  FROM producto prod
 WHERE prod.cantidad_en_stock <= ALL (SELECT p.cantidad_en_stock
                                        FROM producto p
                                       WHERE p.cantidad_en_stock IS NOT NULL)
; -- NOTA: coincide con el valor del ejercicio 6, que se resolvía con un MIN(cantidad_en_stock) en la subquery




/**********************************************************/
/*** Subconsultas con IN y NOT IN *************************/
/**********************************************************/

-- 11. Devuelve el nombre, apellido1 y cargo de los empleados que no representen a ningún cliente.
SELECT CONCAT_WS(' ', emp.nombre, emp.apellido1) AS nombre_empleado,
       emp.puesto
  FROM empleado emp
 WHERE emp.pk_empleado NOT IN (SELECT c.fk_representante_ventas
                                 FROM cliente c
                                WHERE c.fk_representante_ventas IS NOT NULL
                              )
;

SELECT CONCAT_WS(' ', emp.nombre, emp.apellido1) AS nombre_empleado,
       emp.pk_empleado,
       emp.puesto
  FROM empleado emp
 WHERE emp.pk_empleado NOT IN (SELECT c.fk_representante_ventas
                                 FROM cliente c
                                WHERE c.fk_representante_ventas IS NOT NULL
                              )
;

-- Comprobación de los pk_empleados que devuelve la query anterior poniendo los valores para el campo fk_representante_ventas de la tabla cliente:
SELECT *
  FROM cliente
 WHERE fk_representante_ventas IN (1, 2, 3, 4, 6, 7, 10, 13, 14, 15, 17, 20, 21, 23, 24, 25, 26, 27, 28, 29)
; 


-- 12. Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
SELECT cli.nombre_cliente
  FROM cliente cli
 WHERE cli.pk_cliente NOT IN (SELECT p.fk_cliente
                                FROM pago p
                               WHERE p.fk_cliente IS NOT NULL
                             )
;


-- 13. Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.
SELECT cli.nombre_cliente
  FROM cliente cli
 WHERE cli.pk_cliente IN (SELECT p.fk_cliente
                            FROM pago p
                           WHERE p.fk_cliente IS NOT NULL
                         )
;


-- 14. Devuelve un listado de los productos que nunca han aparecido en un pedido.
SELECT prod.nombre
  FROM producto prod
 WHERE prod.pk_producto NOT IN (SELECT det.fk_producto
                                  FROM pedido ped
                                       JOIN detalle_pedido det
                                            ON ped.pk_pedido = det.fk_pedido
                               )
;


-- 15. Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados que no sean representante de ventas de ningún cliente.
SELECT CONCAT_WS(' ', emp.nombre, emp.apellido1, emp.apellido2) AS nombre_empleado,
       emp.puesto,
       ofi.telefono       
  FROM empleado emp
       JOIN oficina ofi
            ON emp.fk_oficina = ofi.pk_oficina
 WHERE emp.pk_empleado NOT IN (SELECT c.fk_representante_ventas
                                 FROM cliente c
                                WHERE c.fk_representante_ventas IS NOT NULL
                              )
;

-- 16. Devuelve las oficinas donde no trabajan ninguno de los empleados que hayan sido los representantes de ventas 
--      de algún cliente que haya realizado la compra de algún producto de la gama Frutales.
SELECT ofi.*
  FROM oficina ofi
 WHERE ofi.pk_oficina NOT IN (SELECT o.pk_oficina
                                FROM oficina o
                                     JOIN empleado e
                                          ON o.pk_oficina = e.fk_oficina
                                     JOIN cliente c
                                          ON e.pk_empleado = c.fk_representante_ventas
                                     JOIN pedido pe
                                          ON c.pk_cliente = pe.fk_cliente
                                     JOIN detalle_pedido d
                                          ON pe.pk_pedido = d.fk_pedido
                                     JOIN producto p
                                          ON d.fk_producto = p.pk_producto
                                     JOIN gama_producto g
                                          ON g.pk_gama = p.fk_gama
                               WHERE g.gama = 'Frutales'
                                 AND o.pk_oficina IS NOT NULL
                             )
; -- Mismo resultado que en la query 20 de la parte de 'jardineria' en el ejercicio 9


-- 17. Devuelve un listado con los clientes que han realizado algún pedido pero no han realizado ningún pago.
SELECT cli.nombre_cliente
  FROM cliente cli
 WHERE cli.pk_cliente IN (SELECT p.fk_cliente
                            FROM pedido p
                         )                      
   AND cli.pk_cliente NOT IN (SELECT pa.fk_cliente
                                FROM pago pa
                               WHERE pa.fk_cliente IS NOT NULL
                             )
; -- Mismo resultado que en la query 21 de la parte de 'jardineria' en el ejercicio 9

-- Query del ejercicio 9.21:
SELECT DISTINCT cli.nombre_cliente
  FROM cliente cli
       JOIN pedido ped
            ON ped.fk_cliente = cli.pk_cliente
       LEFT JOIN pago pag
            ON pag.fk_cliente = cli.pk_cliente
 WHERE pag.fk_cliente IS NULL
;



/**********************************************************/
/*** Subconsultas con EXISTS y NOT EXISTS *****************/
/**********************************************************/
-- 18. Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
SELECT cli.nombre_cliente
  FROM cliente cli
 WHERE NOT EXISTS (SELECT 1
                     FROM pago p
                    WHERE p.fk_cliente = cli.pk_cliente
                  )
;

-- Del ejercicio 9, query 11 (en ese ejercicio puse DISTINCT porque iba por nombre_cliente pero hay 1 de los clientes que tiene 2 pk_cliente con mismo nombre)
SELECT DISTINCT cli.nombre_cliente
  FROM cliente cli
       LEFT JOIN pago pag
            ON cli.pk_cliente = pag.fk_cliente
 WHERE pag.fk_cliente IS NULL
;


-- 19. Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.
SELECT cli.nombre_cliente
  FROM cliente cli
 WHERE EXISTS (SELECT 1
                 FROM pago p
                WHERE p.fk_cliente = cli.pk_cliente
              )
; 

-- Del ejercicio 9, query 2:
SELECT cli.nombre_cliente,
       CONCAT_WS(' ', emp.nombre, emp.apellido1, emp.apellido2) AS representante_ventas
  FROM cliente cli
       JOIN empleado emp
            ON cli.fk_representante_ventas = emp.pk_empleado
       JOIN pago pag
            ON cli.pk_cliente = pag.fk_cliente
;


-- 20. Devuelve un listado de los productos que nunca han aparecido en un pedido.
SELECT prod.nombre AS nombre_producto
  FROM producto prod
 WHERE NOT EXISTS (SELECT 1
                     FROM pedido p
                          JOIN detalle_pedido d
                               ON p.pk_pedido = d.fk_pedido
                    WHERE prod.pk_producto = d.fk_producto
                  )
;   -- NOTA: mismo resultado que en la query 14 de este ejercicio


-- 21. Devuelve un listado de los productos que han aparecido en un pedido alguna vez. Common Table Expressions (WITH)
WITH productos_en_pedidos AS (SELECT DISTINCT det.fk_producto
                                FROM detalle_pedido det
                             )
SELECT prod.pk_producto, prod.nombre
  FROM producto prod
 WHERE prod.pk_producto IN (SELECT pep.fk_producto
                              FROM productos_en_pedidos pep)
;


-- 22. Elige dos subconsultas que se encuentren en la cláusula FROM y reescribelas utilizando la sintaxis moderna (con una CTE).

-- -- De la query 4 --> Los clientes cuyo límite de crédito sea mayor que los pagos que haya realizado:
WITH total_pagos AS (  SELECT pag.fk_cliente,
                              SUM(pag.total) AS total
                         FROM pago pag
                     GROUP BY pag.fk_cliente
                    )
SELECT cli.pk_cliente,
       cli.limite_credito,
       tp.total
  FROM cliente cli
       JOIN total_pagos tp
            ON tp.fk_cliente = cli.pk_cliente
 WHERE cli.limite_credito > tp.total
 ;

-- Mismo resultado que daba la query 4:
SELECT * 
  FROM (
        SELECT cli.pk_cliente,
               cli.limite_credito,       
               (
                  SELECT SUM(pag.total)
                    FROM pago pag
                   WHERE cli.pk_cliente = pag.fk_cliente
                GROUP BY pag.fk_cliente
               ) AS total_pagos
          FROM cliente cli
       ) A
 WHERE limite_credito > total_pagos  
;



-- De la query 20 del ejercicio 9:
-- 20. Devuelve las oficinas donde no trabajan ninguno de los empleados que hayan sido los representantes de ventas de algún cliente que haya realizado la compra de algún producto de la gama Frutales.
WITH oficinas_frutales AS (SELECT DISTINCT ofi.pk_oficina -- ofi.*, ped.pk_pedido, gam.gama, emp.pk_empleado-- , emp.nombre, emp.apellido1, emp.apellido2
                             FROM cliente cli
                                  JOIN pedido ped
                                       ON ped.fk_cliente = cli.pk_cliente
                                  JOIN detalle_pedido det
                                       ON det.fk_pedido = ped.pk_pedido
                                  JOIN producto prod
                                       ON prod.pk_producto = det.fk_producto
                                  JOIN gama_producto gam
                                       ON gam.pk_gama = prod.fk_gama
                                  JOIN empleado emp
                                       ON emp.pk_empleado = cli.fk_representante_ventas
                                  JOIN oficina ofi
                                       ON ofi.pk_oficina = emp.fk_oficina
                            WHERE gam.gama = 'Frutales'
                          )
SELECT ofi2.*
  FROM oficina ofi2
       LEFT JOIN oficinas_frutales fru
            ON ofi2.pk_oficina = fru.pk_oficina
 WHERE fru.pk_oficina IS NULL
;



-- En la query original tenía:
SELECT ofi.*
  FROM oficina ofi
       LEFT JOIN (
                    SELECT ofi.pk_oficina -- ofi.*, ped.pk_pedido, gam.gama, emp.pk_empleado-- , emp.nombre, emp.apellido1, emp.apellido2
                       FROM cliente cli
                            JOIN pedido ped
                                 ON ped.fk_cliente = cli.pk_cliente
                            JOIN detalle_pedido det
                                 ON det.fk_pedido = ped.pk_pedido
                            JOIN producto prod
                                 ON prod.pk_producto = det.fk_producto
                            JOIN gama_producto gam
                                 ON gam.pk_gama = prod.fk_gama
                            JOIN empleado emp
                                 ON emp.pk_empleado = cli.fk_representante_ventas
                            JOIN oficina ofi
                                 ON ofi.pk_oficina = emp.fk_oficina
                      WHERE gam.gama = 'Frutales'
                 ) ofi_frutales    
                 ON ofi.pk_oficina = ofi_frutales.pk_oficina
  WHERE ofi_frutales.pk_oficina IS NULL
  ;