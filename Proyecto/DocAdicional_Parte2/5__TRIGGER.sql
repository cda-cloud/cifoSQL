USE restaurantes;

DELIMITER $$

-- ============================================================================
-- TRIGGER 1: Validación temporal de la reseña (BEFORE INSERT)
-- Objetivo : Garantiza la coherencia temporal impidiendo insertar una reseña 
-- anterior a la fecha de apertura del restaurante o posterior al día actual.
-- ============================================================================
DROP TRIGGER IF EXISTS trg_validar_fecha_resenya $$

CREATE TRIGGER trg_validar_fecha_resenya
 BEFORE INSERT ON resenyas
  FOR EACH ROW

BEGIN
    DECLARE v_fecha_apertura DATE;

    SELECT r.fecha_apertura 
      INTO v_fecha_apertura
      FROM restaurantes r
     WHERE r.pk_restaurante = NEW.fk_restaurante
    ;

    IF v_fecha_apertura IS NOT NULL AND NEW.fecha_resenya < v_fecha_apertura THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: La fecha de la reseña no puede ser anterior a la fecha de apertura del restaurante.';
    END IF;

    IF NEW.fecha_resenya > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: La fecha de la reseña no puede ser una fecha futura.';
    END IF;
    
END $$


-- ============================================================================
-- TRIGGER 2: Promoción automática a crítico experto (>= 3 reseñas) (AFTER INSERT)
-- Objetivo : Actualiza automáticamente el perfil de un cliente a crítico experto 
-- (nivel_experto = 1) en cuanto alcanza 3 o más reseñas publicadas.
-- ============================================================================
DROP TRIGGER IF EXISTS trg_promocionar_experto $$

CREATE TRIGGER trg_promocionar_experto
  AFTER INSERT ON resenyas
  FOR EACH ROW

BEGIN
    DECLARE v_total_resenyas INT;

    SELECT COUNT(*) 
      INTO v_total_resenyas
      FROM resenyas re
     WHERE re.fk_cliente = NEW.fk_cliente
    ;

    IF v_total_resenyas >= 3 THEN
        UPDATE clientes_criticos
           SET nivel_experto = 1
         WHERE pk_cliente = NEW.fk_cliente
           AND nivel_experto = 0
        ;
    END IF;
    
END $$


-- ============================================================================
-- TRIGGER 3: Protección de autoría y coherencia temporal en la edición de reseñas (BEFORE UPDATE)
-- Objetivo : Evita la manipulación fraudulenta de reseñas ya publicadas. Impide 
-- cambiar el restaurante o el autor original de una reseña existente (fk_restaurante 
-- o fk_cliente) y bloquea que al editarla se ponga una fecha futura o anterior a 
-- la apertura del local.
-- ============================================================================
DROP TRIGGER IF EXISTS trg_validar_edicion_resenya $$

CREATE TRIGGER trg_validar_edicion_resenya
 BEFORE UPDATE ON resenyas
  FOR EACH ROW

BEGIN
    DECLARE v_fecha_apertura DATE;

    -- 1. Impedir reasignar una reseña existente a otro restaurante o a otro usuario
    IF NEW.fk_restaurante <> OLD.fk_restaurante OR NEW.fk_cliente <> OLD.fk_cliente THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: No se puede modificar el restaurante ni el autor de una reseña ya publicada.';
    END IF;

    -- 2. Validar coherencia de la nueva fecha de reseña
    SELECT r.fecha_apertura 
      INTO v_fecha_apertura
      FROM restaurantes r
     WHERE r.pk_restaurante = NEW.fk_restaurante
    ;

    IF v_fecha_apertura IS NOT NULL AND NEW.fecha_resenya < v_fecha_apertura THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: La fecha de la reseña no puede ser anterior a la fecha de apertura del restaurante.';
    END IF;

    IF NEW.fecha_resenya > CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: La fecha de la reseña no puede ser una fecha futura.';
    END IF;
    
END $$


-- ============================================================================
-- TRIGGER 4: Actualización automática del nivel de experto tras el borrado de reseñas (AFTER DELETE)
-- Objetivo : Mantiene la simetría con el Disparador 2 (trg_promocionar_experto). 
-- Si se elimina una reseña de un cliente y su total de críticas válidas cae por debajo 
-- de 3, le retira automáticamente el distintivo de crítico experto (nivel_experto = 0).
-- ============================================================================
DROP TRIGGER IF EXISTS trg_recalcular_experto_delete $$

CREATE TRIGGER trg_recalcular_experto_delete
  AFTER DELETE ON resenyas
  FOR EACH ROW

BEGIN
    DECLARE v_total_resenyas INT;

    SELECT COUNT(*) 
	  INTO v_total_resenyas
      FROM resenyas re
     WHERE re.fk_cliente = OLD.fk_cliente
    ;

    IF v_total_resenyas < 3 THEN
        UPDATE clientes_criticos
           SET nivel_experto = 0
         WHERE pk_cliente = OLD.fk_cliente
           AND nivel_experto = 1
		;
    END IF;
	
END $$



DELIMITER ;