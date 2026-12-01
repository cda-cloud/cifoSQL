/**************************************************************************/
/***** Ejercicio 14. Windows Functions ************************************/
/**************************************************************************/



/*******************************************/
/*** Usando la Base de Datos jardineria: ***/
/*******************************************/
USE jardineria;


-- Ejercicio 1: Promedio por partición sin colapsar filas (PARTITION BY)
--        Muestra de la tabla pago las columnas id_transaccion, fk_cliente, fecha_pago y total,
--        junto con una columna adicional llamada promedio_cliente que calcule el importe medio de
--        pago de ese mismo cliente, manteniendo todas las filas originales.
SELECT pag.id_transaccion,
       pag.fk_cliente,
       pag.fecha_pago,
       pag.total,
       AVG(pag.total) OVER(PARTITION BY pag.fk_cliente) AS promedio_cliente
  FROM pago pag
;

-- Si lo hiciéramos con WITH:
WITH promedio_total_cliente AS 
   (
    SELECT pag.fk_cliente,       
           AVG(pag.total) AS promedio_cliente
      FROM pago pag
    GROUP BY pag.fk_cliente
   )
SELECT pag.id_transaccion,
       pag.fk_cliente,
       pag.fecha_pago,
       pag.total,
       ptc.promedio_cliente
  FROM pago pag
       JOIN promedio_total_cliente ptc
            ON ptc.fk_cliente = pag.fk_cliente
;


-- Ejercicio 2: Acumulado secuencial usando ROWS
--        Sobre la tabla pago, muestra id_transaccion, fk_cliente, fecha_pago, total y una
--        columna adicional denominada acumulado_rows con el total acumulado de pagos por
--        cliente, ordenando cada partición por fecha_pago y desempatando por id_transaccion.
--        Utiliza un marco físico (ROWS) desde el inicio de la partición hasta la fila actual.
SELECT pag.id_transaccion,
       pag.fk_cliente,
       pag.fecha_pago,
       pag.total,
       SUM(pag.total) OVER(PARTITION BY pag.fk_cliente 
                               ORDER BY pag.fecha_pago, pag.id_transaccion
                               ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
                          ) AS acumulado_rows
  FROM pago pag
;


-- Ejercicio 3: Efecto de RANGE ante empates en el orden
--        Calcula el mismo acumulado por cliente del ejercicio anterior (columna acumulado_range),
--        pero ordenando cada partición únicamente por fecha_pago y utilizando un marco lógico
--        (RANGE) desde el inicio de la partición hasta la fila actual.
--        Observa qué ocurre cuando un mismo cliente realiza dos pagos en la misma fecha y
--        explica por qué difiere del resultado obtenido en el Ejercicio 2.
SELECT pag.id_transaccion,
       pag.fk_cliente,
       pag.fecha_pago,
       pag.total,
       SUM(pag.total) OVER(PARTITION BY pag.fk_cliente 
                               ORDER BY pag.fecha_pago
                               RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
                          ) AS acumulado_range
  FROM pago pag
;
-- La diferencia entre usar ROW o usar RANGE se observa en el 'fk_cliente = 4'
-- -- Con ROW: acumula, fila a fila, la fila actual con las anteriores dentro de la partición de cliente
-- -- Con RANGE: acumula, dentro de la partición de cliente, todas las filas del rango. 
--                  En este caso, el rango lo forman las que para ese cliente tengan la misma fecha_pago, puesto que el ORDER BY sólo tiene este campo


-- Ejercicio 4: Promedio móvil global con ROWS
--        Sobre la tabla pago, muestra id_transaccion, codigo_cliente, fecha_pago, total y una
--        columna promedio_movil_3 que calcule el promedio móvil global del importe (total)
--        considerando la fila actual y las 2 filas anteriores, según el orden fecha_pago e
--        id_transaccion. Ordena el resultado final por esos mismos campos.
SELECT pag.id_transaccion,
       pag.fk_cliente,
       pag.fecha_pago,
       pag.total,
       AVG(pag.total) OVER(ORDER BY pag.fecha_pago, pag.id_transaccion      -- NOTA: no se indica PARTITION BY porque se quiere hacer sobre el global
                               ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
                          ) AS promedio_movil_3
  FROM pago pag
ORDER BY pag.fecha_pago, pag.id_transaccion
;


-- Ejercicio 5: Suma deslizante por grupo (N PRECEDING)
--        Haz una vista, denominada view_producto_gama, que muestre todos los productos de la
--        tabla producto junto con el nombre de su gama desde la tabla gama.
--        A partir de esta vista (view_producto_gama), muestra pk_producto, nombre, gama, precio_venta
--        y una columna suma_3_gama con la suma del precio_venta de la fila actual y de las 2 filas
--        anteriores dentro de su misma gama, ordenadas de menor a mayor por precio_venta y
--        desempatando por el pk_producto.
CREATE OR REPLACE VIEW view_producto_gama AS
SELECT p.pk_producto,
       g.gama
  FROM producto p
       JOIN gama_producto g
            ON p.fk_gama = g.pk_gama
;

SELECT prod.pk_producto,
       prod.nombre,
       vwpg.gama,
       prod.precio_venta,
       SUM(prod.precio_venta) OVER(PARTITION BY vwpg.gama 
                                       ORDER BY prod.precio_venta, prod.pk_producto
                                    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
                                  ) AS suma_3_gama
  FROM producto prod
       JOIN view_producto_gama vwpg
            ON prod.pk_producto = vwpg.pk_producto
;            


-- Ejercicio 6: Ranking dentro de una partición
--        Sobre la vista view_producto_gama, del ejercicio anterior, muestra: pk_producto, nombre,
--        gama, precio_venta y una columna ranking_precio_gama que asigne una posición de ranking
--        sin saltos en caso de empate dentro de cada gama, ordenando los productos de mayor a
--        menor precio_venta.
SELECT prod.pk_producto,
       prod.nombre,
       vwpg.gama,
       prod.precio_venta,
       DENSE_RANK() OVER(PARTITION BY vwpg.gama         -- NOTA: se usa DENSE_RANK porque se pide que no haya saltos en los productos que tengan mismo precio dentro de su gama
                             ORDER BY prod.precio_venta
                        ) AS ranking_precio_gama
  FROM producto prod
       JOIN view_producto_gama vwpg
            ON prod.pk_producto = vwpg.pk_producto
;  
