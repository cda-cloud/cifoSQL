USE restaurantes;

DELIMITER $$

-- ============================================================================
-- FUNCIÓN 1: Cálculo de la nota media real de una reseña
-- Objetivo : Calcula la media aritmética exacta de una reseña teniendo en 
-- cuenta únicamente las dimensiones valoradas por el cliente, descartando los 
-- valores 0 ("No informado") en comida, servicio o calidad-precio para no 
-- penalizar injustamente la puntuación final.
-- ============================================================================
DROP FUNCTION IF EXISTS fn_nota_real_resenya $$

CREATE FUNCTION fn_nota_real_resenya(p_global TINYINT UNSIGNED,
                                     p_comida TINYINT UNSIGNED,
                                     p_servicio TINYINT UNSIGNED,
                                     p_calidad_precio TINYINT UNSIGNED
                                    )
    RETURNS DECIMAL(3,2)
    DETERMINISTIC
    NO SQL

BEGIN
    DECLARE v_suma INT DEFAULT 0;
    DECLARE v_contador INT DEFAULT 0;

    -- La puntuación global siempre está informada (1..5)
    SET v_suma = p_global;
    SET v_contador = 1;

    IF p_comida > 0 THEN
        SET v_suma = v_suma + p_comida;
        SET v_contador = v_contador + 1;
    END IF;

    IF p_servicio > 0 THEN
        SET v_suma = v_suma + p_servicio;
        SET v_contador = v_contador + 1;
    END IF;

    IF p_calidad_precio > 0 THEN
        SET v_suma = v_suma + p_calidad_precio;
        SET v_contador = v_contador + 1;
    END IF;

    RETURN ROUND(v_suma / v_contador, 2);

END $$


-- ============================================================================
-- FUNCIÓN 2: Clasificación de reputación de un restaurante
-- Objetivo : Evalúa el historial de reseñas de un restaurante a partir de su 
-- identificador y devuelve una etiqueta descriptiva de reputación ('Sin 
-- valoraciones', 'Top Barcelona', 'Recomendado', 'Correcto' o 'A mejorar') 
-- según su volumen de críticas y su nota media global.
-- ============================================================================
DROP FUNCTION IF EXISTS fn_clasificacion_restaurante $$

CREATE FUNCTION fn_clasificacion_restaurante(p_id_restaurante INT)
    RETURNS VARCHAR(30)
    READS SQL DATA

BEGIN
    DECLARE v_total INT DEFAULT 0;
    DECLARE v_media DECIMAL(3,2) DEFAULT 0.00;

    SELECT COUNT(*), 
           IFNULL(AVG(re.puntuacion_global), 0)
      INTO v_total, 
           v_media
      FROM resenyas re
     WHERE re.fk_restaurante = p_id_restaurante
    ;

    IF v_total = 0 THEN
        RETURN 'Sin valoraciones';
    ELSEIF v_media >= 4.50 AND v_total >= 3 THEN
        RETURN 'Top Barcelona';
    ELSEIF v_media >= 3.80 THEN
        RETURN 'Recomendado';
    ELSEIF v_media >= 2.80 THEN
        RETURN 'Correcto';
    ELSE
        RETURN 'A mejorar';
    END IF;

END $$


-- ============================================================================
-- FUNCIÓN 3: Cálculo de antigüedad operativa de un restaurante en años
-- Objetivo : Calcula los años completos que lleva abierto un restaurante en 
-- Barcelona a partir de su fecha de apertura (fecha_apertura) hasta la fecha 
-- actual (CURDATE()), devolviendo NULL si el restaurante no tiene fecha de 
-- apertura informada.
-- ============================================================================
DROP FUNCTION IF EXISTS fn_antiguedad_restaurante $$

CREATE FUNCTION fn_antiguedad_restaurante(p_id_restaurante INT)
    RETURNS INT
    READS SQL DATA

BEGIN
    DECLARE v_fecha_apertura DATE;

    SELECT r.fecha_apertura
      INTO v_fecha_apertura
      FROM restaurantes r
     WHERE r.pk_restaurante = p_id_restaurante
    ;

    IF v_fecha_apertura IS NULL THEN
        RETURN NULL;
    END IF;

    RETURN TIMESTAMPDIFF(YEAR, v_fecha_apertura, CURDATE());

END $$


-- ============================================================================
-- FUNCIÓN 4: Resumen de actividad y estatus de un cliente crítico
-- Objetivo : Devuelve una cadena informativa con el nombre de usuario, su 
-- categoría ('Experto' o 'Estándar') y el número total de reseñas publicadas 
-- en la plataforma a partir de su identificador (pk_cliente).
-- ============================================================================
DROP FUNCTION IF EXISTS fn_resumen_cliente $$

CREATE FUNCTION fn_resumen_cliente(p_id_cliente INT)
    RETURNS VARCHAR(120)
    READS SQL DATA

BEGIN
    DECLARE v_usuario VARCHAR(50);
    DECLARE v_experto BOOLEAN;
    DECLARE v_total_resenyas INT DEFAULT 0;

    SELECT c.nombre_usuario, c.nivel_experto
      INTO v_usuario, v_experto
      FROM clientes_criticos c
     WHERE c.pk_cliente = p_id_cliente
    ;

    IF v_usuario IS NULL THEN
        RETURN 'Cliente no encontrado';
    END IF;

    SELECT COUNT(*)
      INTO v_total_resenyas
      FROM resenyas re
     WHERE re.fk_cliente = p_id_cliente
    ;

    RETURN CONCAT(v_usuario, 
                  ' [', IF(v_experto = 1, 'Experto', 'Estándar'), '] - ', 
                  v_total_resenyas, ' reseña(s)'
                 )
    ;

END $$


DELIMITER ;