/**************************************************************************/
/***** Ejercicio 15. Funciones y Stored Procedures ************************/
/**************************************************************************/



/*******************************************/
/*** Usando la Base de Datos nominas: ******/
/*******************************************/
USE nominas;


-- Ejercicio 1. Función: fx_nombre_resumido
--        Crear una función UDF llamada nombre_resumido que reciba como parámetros un nombre
--        y un apellido y retorne un nombre en formato inicial de nombre + "." + apellido
--        en mayúsculas. Ejemplo: M. RODRIGUEZ.
--        Probar la función con una consulta basada en la tabla empleado. La consulta deberá mostrar
--        el pk_empleado, el nombre resumido (proveniente de la función) además de sus nombres y
--        apellidos y estar ordenadas por su apellido.

DROP FUNCTION IF EXISTS fx_nombre_resumido;

DELIMITER $$

CREATE FUNCTION fx_nombre_resumido(nombre VARCHAR(25), apellido VARCHAR(25))
    RETURNS VARCHAR(52)
    DETERMINISTIC
    READS SQL DATA
    
    BEGIN

        DECLARE nombre_completo VARCHAR(52);

        SET nombre_completo = CONCAT_WS('. ', UPPER(LEFT(nombre, 1)), UPPER(apellido));

        RETURN nombre_completo;

    END$$

DELIMITER ;

-- Query para probar la función:
  SELECT emp.pk_empleado,
         fx_nombre_resumido(emp.nombre, emp.apellido) AS nombre_resumido,
         emp.nombre,
         emp.apellido
    FROM empleado emp
ORDER BY emp.apellido,
         emp.nombre      -- NOTA: añado el nombre a la ordenación para los casos que tienen mismo apellido
;



-- Ejercicio 2. Función: fx_bonos_mes
-- -- 1. Crea una función llamado fx_bonos_mes que reciba como parámetros:
--        un mes (entre 1 y 12), la fecha de nacimiento, la fecha de contratación y el
--        sueldo de un empleado.
--        o Si el empleado cumple años ese mes, entonces tendrá un bono de 500€
--        o Si el empleado cumple años en la empresa ese mes, entonces tendrá un bono
--        del 10% de su sueldo.

DROP FUNCTION IF EXISTS fx_bonos_mes;

DELIMITER $$

CREATE FUNCTION fx_bonos_mes(mes INT, fecha_nacimiento DATE, fecha_contratacion DATE, sueldo_empleado DECIMAL(10,2))
    RETURNS DECIMAL(10,2)
    DETERMINISTIC
    READS SQL DATA
    
    BEGIN

        DECLARE bono_mes DECIMAL(10,2);

        SET bono_mes = 0;

        IF(MONTH(fecha_nacimiento) = mes) THEN
            SET bono_mes = bono_mes + 500;
        END IF;

        IF(MONTH(fecha_contratacion) = mes) THEN
            SET bono_mes = bono_mes + 0.1 * sueldo_empleado;
        END IF;

        RETURN bono_mes;

    END$$

DELIMITER ;



-- -- 2. Probar la función creando una consulta basada en la tabla empleado.
--        La consulta deberá mostrar el código del empleado, su nombre y apellidos
--        concatenados, el mes actual, el sueldo, la fecha de contratación y la de nacimiento
--        además del bono a cobrar y estar ordenada por el Bono de forma descendente.

-- Query para probar la función:
  SELECT emp.pk_empleado,
         CONCAT_WS(' ', emp.nombre, emp.apellido) AS nombre_completo,
         MONTH(CURDATE()) AS mes_actual,
         emp.sueldo,
         emp.fecha_contrato,
         emp.fecha_nacimiento,
         fx_bonos_mes(MONTH(CURDATE()), emp.fecha_nacimiento, emp.fecha_contrato, emp.sueldo) AS bonos_a_cobrar
    FROM empleado emp
ORDER BY bonos_a_cobrar DESC
; 

-- -- 3. Guarda la consulta como una vista llamada vista_bonos_del_mes.
CREATE OR REPLACE VIEW vista_bonos_del_mes AS
  SELECT emp.pk_empleado,
         CONCAT_WS(' ', emp.nombre, emp.apellido) AS nombre_completo,
         MONTH(CURDATE()) AS mes_actual,
         emp.sueldo,
         emp.fecha_contrato,
         emp.fecha_nacimiento,
         fx_bonos_mes(MONTH(CURDATE()), emp.fecha_nacimiento, emp.fecha_contrato, emp.sueldo) AS bonos_a_cobrar
    FROM empleado emp
ORDER BY bonos_a_cobrar DESC
;

SELECT * 
  FROM vista_bonos_del_mes
;




/*******************************************/
/*** Usando la Base de Datos jardineria: ***/
/*******************************************/
USE jardineria;


-- Ejercicio 3: Stored Procedure sp_mayor_limite_credito(IN lc)
--        Crea un Stored Procedure que devuelva el nombre de los clientes con un límite de Crédito
--        superior al argumento lc del Stored Procedure.

DROP PROCEDURE IF EXISTS sp_mayor_limite_credito;

DELIMITER $$

CREATE PROCEDURE sp_mayor_limite_credito(IN lim_credito DECIMAL(15,2))

    BEGIN
        
        IF EXISTS (SELECT * FROM cliente cli WHERE cli.limite_credito > lim_credito) THEN
            SELECT cli.nombre_cliente,
                   cli.limite_credito,
                   lim_credito AS min_lim_credito
              FROM cliente cli 
             WHERE cli.limite_credito > lim_credito
            ;
        ELSE
            SELECT CONCAT('No hay clientes con límite de crédito superior a ', lim_credito) AS mensaje;
        END IF;

    END$$

DELIMITER ;

-- Prueba del resultado del procedure:
CALL sp_mayor_limite_credito(10000);
