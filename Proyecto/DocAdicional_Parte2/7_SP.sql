USE restaurantes;

DELIMITER $$


-- ============================================================================
-- PROCEDIMIENTO 1: Mantenimiento integral y sincronización de la BBDD
-- Objetivo : Ejecuta de forma atómica (desactivando autocommit explícitamente, 
-- iniciando transacción y gestionando errores con ROLLBACK) la limpieza de 
-- espacios sobrantes y cadenas vacías en las reseñas, recalcula el estatus de 
-- crítico experto (nivel_experto = 1 para clientes con 3 o más reseñas) y 
-- actualiza las estadísticas de índices de las tablas principales en MySQL 8.4.
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_mantenimiento_bbdd $$

CREATE PROCEDURE sp_mantenimiento_bbdd(OUT p_resultado VARCHAR(150))
BEGIN
    DECLARE v_autocommit_previo TINYINT(1);

    -- Manejador de errores: revierte la transacción y restaura el autocommit previo
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET autocommit = v_autocommit_previo;
        SET p_resultado = 'ERROR: Fallo durante el mantenimiento. Se ha ejecutado ROLLBACK.';
    END;

    -- 0. Guardar estado actual de autocommit y desactivarlo explícitamente
    SET v_autocommit_previo = @@autocommit;
    SET autocommit = 0;

    START TRANSACTION;

    -- 1. Limpieza de espacios en blanco y conversión de cadenas vacías a NULL
    UPDATE resenyas
       SET titulo_resenya = NULLIF(TRIM(titulo_resenya), ''),
           texto_resenya  = NULLIF(TRIM(texto_resenya), '')
     WHERE titulo_resenya IS NOT NULL 
        OR texto_resenya IS NOT NULL
    ;

    -- 2. Sincronización del estado nivel_experto (umbral: 3 o más reseñas)
    UPDATE clientes_criticos c
           LEFT JOIN (  SELECT re.fk_cliente,
                               COUNT(*) AS total
                          FROM resenyas re
                      GROUP BY re.fk_cliente
                     ) conteo 
                     ON c.pk_cliente = conteo.fk_cliente
       SET c.nivel_experto = CASE 
                                  WHEN IFNULL(conteo.total, 0) >= 3 THEN 1 
                                  ELSE 0 
                             END
    ;

    COMMIT;

    -- Restaurar el valor original de autocommit de la sesión
    SET autocommit = v_autocommit_previo;

    -- 3. Actualización de estadísticas de índices (fuera de la transacción DML)
    ANALYZE TABLE restaurantes, clientes_criticos, resenyas;

    SET p_resultado = CONCAT('Mantenimiento completado correctamente el ', DATE_FORMAT(NOW(), '%d/%m/%Y %H:%i:%s'));

END $$


DELIMITER ;
