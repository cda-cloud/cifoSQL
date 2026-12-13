USE restaurantes;

-- Habilitar el planificador de eventos del servidor MySQL 8.4
SET GLOBAL event_scheduler = ON;


DELIMITER $$

-- ============================================================================
-- EVENTO   : Planificación semanal de mantenimiento de la BBDD (cada 7 días)
-- Objetivo : Automatiza la ejecución periódica del procedimiento almacenado 
-- transaccional sp_mantenimiento_bbdd cada 7 días para garantizar la higiene 
-- de los textos de las reseñas, la coherencia del estatus de críticos 
-- expertos y la actualización de estadísticas de índices sin intervención manual.
--
-- JUSTIFICACIÓN : Se establece una periodicidad de 7 días porque las altas, 
-- ediciones y bajas diarias ya quedan actualizadas en tiempo real mediante 
-- los disparadores (triggers). Ejecutar el barrido completo de limpieza (TRIM), 
-- el recálculo masivo de perfiles y la optimización de índices (ANALYZE TABLE) 
-- una vez por semana evita penalizar el rendimiento transaccional durante los 
-- picos de uso diario y de fin de semana, manteniendo la BBDD óptima.
-- ============================================================================
DROP EVENT IF EXISTS ev_mantenimiento_semanal $$

CREATE EVENT ev_mantenimiento_semanal
          ON SCHEDULE EVERY 7 DAY
      STARTS CURRENT_TIMESTAMP + INTERVAL 1 DAY
     COMMENT 'Ejecuta cada 7 días el procedimiento transaccional sp_mantenimiento_bbdd'
          DO
             BEGIN
                 DECLARE v_msg VARCHAR(150);
             
                 CALL sp_mantenimiento_bbdd(v_msg);
             
             END $$


DELIMITER ;
