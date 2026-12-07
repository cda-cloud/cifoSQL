/**************************************************************************/
/***** Ejercicio 17. Stored Procedures ************************************/
/**************************************************************************/



/*******************************************/
/*** Usando la Base de Datos jardinería: ***/
/*******************************************/
USE jardineria;


/**************************************************************/
/* Ejercicio: Cálculo de bonificación escalonada por empleado */
/**************************************************************/
/**************** (CURSOR + NOT FOUND handler) ****************/

-- Crea un procedimiento almacenado llamado sp_calcular_bonificaciones_empleados que
--  recorra mediante un cursor los empleados que atienden clientes con pagos registrados y
--  calcule una bonificación escalonada según el importe total cobrado de sus clientes asignados:

/*
1. Tabla de destino: Crea (si no existe) una tabla permanente llamada
bonificacion_empleados con las columnas:
    o codigo_empleado INT PRIMARY KEY
    o nombre_completo VARCHAR(160)
    o total_cobrado DECIMAL(15,2)
    o porcentaje_bono DECIMAL(5,2)
    o importe_bono DECIMAL(15,2)
Vacía la tabla antes de cada ejecución para reflejar los datos vigentes.

2. Cursor: Declara un cursor que obtenga, por cada empleado con pagos asociados a sus
clientes (empleado → cliente → pago), su pk_empleado, su nombre_completo y la suma
total cobrada (COALESCE(SUM(p.total), 0)).

3. Manejador de fin de cursor: Declara una variable de control (v_fin INT DEFAULT 0) y un
DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1; para salir limpiamente del
bucle LOOP cuando no haya más filas.

4. Reglas de bonificación (condicionales dentro del bucle):
    o Si total_cobrado es mayor que 50000: porcentaje_bono = 5.00 (5 %).
    o Si total_cobrado está entre 20000 y 50000 (inclusive): porcentaje_bono = 3.00 (3%).
    o Si total_cobrado es menor que 20000: porcentaje_bono = 1.00 (1%).
    o Calcula importe_bono = ROUND(total_cobrado * (porcentaje_bono / 100), 2)
        e inserta el registro en la tabla bonificacion_empleados.

Puntos clave:
    o Orden de declaraciones en BEGIN ... END:
        En MySQL, las variables (DECLARE v_...), el CURSOR y el HANDLER deben declararse antes
        de cualquier sentencia ejecutable (CREATE TABLE, TRUNCATE, OPEN, IF, etc.).
        Este es uno de los errores de sintaxis más habituales.
    o Comprobación de v_fin justo después de FETCH:
        Tras FETCH, cuando no quedan más filas, el handler pone v_fin = 1;
        Comprobarlo inmediatamente con IF v_fin = 1 THEN LEAVE ... END IF;
        evita procesar la última fila por duplicado.
    o Cierre del cursor:
        Recordar cerrar siempre CLOSE cur_empleados; al terminar.
*/




DROP PROCEDURE IF EXISTS sp_calcular_bonificaciones_empleados;

DELIMITER $$

CREATE PROCEDURE sp_calcular_bonificaciones_empleados()
    BEGIN
        -- Declaración de variables
        DECLARE v_fin INT DEFAULT 0;
        DECLARE v_cod_empleado INT;
        DECLARE v_nom_completo_empleado VARCHAR(160);
        DECLARE v_tot_cobrado DECIMAL(15,2);
        DECLARE v_pct_bono DECIMAL(15,2);
        DECLARE v_imp_bono DECIMAL(15,2);

        -- Declaración del cursor
        DECLARE cur_empleados CURSOR FOR
            SELECT emp.pk_empleado AS cod_empleado,
                   CONCAT_WS(' ', emp.nombre, emp.apellido1, emp.apellido2) AS nom_completo_empleado,
                   COALESCE(SUM(pag.total), 0) AS tot_cobrado
              FROM empleado emp
                   JOIN cliente cli
                        ON emp.pk_empleado = cli.fk_representante_ventas
                   JOIN pago pag
                        ON cli.pk_cliente = pag.fk_cliente
        GROUP BY emp.pk_empleado,
                 CONCAT_WS(' ', emp.nombre, emp.apellido1, emp.apellido2)
        ;

        -- Declaración del manejador de fin de cursor
        DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1;


        -- Crear la tabla bonificacion_empleados
        CREATE TABLE IF NOT EXISTS bonificacion_empleados
        (
            codigo_empleado INT             PRIMARY KEY,
            nombre_completo VARCHAR(160),
            total_cobrado   DECIMAL(15,2),
            porcentaje_bono DECIMAL(5,2),
            importe_bono    DECIMAL(15,2)
        )
        ;

        -- Vaciar la tabla antes de cada ejecución
        TRUNCATE TABLE bonificacion_empleados;

        -- Abrir el cursor
        OPEN cur_empleados;

        -- Utilizar el cursor en el bucle
        bucle_empleados: LOOP
            FETCH cur_empleados INTO v_cod_empleado, v_nom_completo_empleado, v_tot_cobrado;

            IF v_fin = 1 THEN 
                LEAVE bucle_empleados;
            END IF;

            -- Cálculo del porcentaje del bono en función del total cobrado de clientes (pagos)
            IF v_tot_cobrado > 50000 THEN
                SET v_pct_bono = 5.00;                
            ELSEIF v_tot_cobrado >= 20000 AND v_tot_cobrado <= 50000 THEN
                SET v_pct_bono = 3.00;
            ELSEIF v_tot_cobrado < 20000 THEN
                SET v_pct_bono = 1.00;
            ELSE
                SET v_pct_bono = 0.00;
            END IF;

            -- Cálculo del importe del bono
            SET v_imp_bono = ROUND(v_tot_cobrado * (v_pct_bono /100), 2);

            -- Insertar el registro en la tabla de bonificacion_empleados
            INSERT INTO bonificacion_empleados (codigo_empleado,
                                                nombre_completo,
                                                total_cobrado,
                                                porcentaje_bono,
                                                importe_bono
                                               )
                                        VALUES (v_cod_empleado,
                                                v_nom_completo_empleado,
                                                v_tot_cobrado,
                                                v_pct_bono,
                                                v_imp_bono)
            ;
        
        END LOOP bucle_empleados;

        -- Cerrar el cursor
        CLOSE cur_empleados;

    END$$
    
DELIMITER ;


-- Prueba del resultado del procedure:
CALL sp_calcular_bonificaciones_empleados();

SELECT *
  FROM bonificacion_empleados
;
