/**************************************************************************/
/***** Ejercicio 20. Eventos **********************************************/
/**************************************************************************/



/*******************************************/
/*** Contexto ******************************/
/*******************************************/
/*
    Trabajas como administrador/a de bases de datos en una plataforma de comercio electrónico. 
    Necesitas automatizar tareas de mantenimiento, auditoría y promociones sin depender de 
    scripts externos.  
*/

/*******************************************/
/*** Preparación del entorno ***************/
/*******************************************/
/*
    Ejecuta el script tienda_eventos.sql que encontrarás en la sección de Bases de Datos de 
    la UF05 para crear la base de datos y las tablas de trabajo: 
*/

-- Ejercicio 1. Comprobación y activación del planificador: 
--  o Consulta el estado actual de la variable global event_scheduler. 

SHOW GLOBAL VARIABLES LIKE 'event_scheduler';

--  o Si no está activa, habilítala mediante sentencia SQL para que los eventos puedan 
--    ejecutarse.  

--      La variable ya está activa (ON), pero si no lo estuviera la sentencia para activarla es:
SET GLOBAL event_scheduler = ON;


-- Ejercicio 2. Evento de una sola ejecución (AT y ON COMPLETION PRESERVE): 
--  o Crea un evento llamado activar_oferta_flash que se ejecute una sola vez, exactamente  
--    2 minutos después del momento actual: NOW(). 
--  o El evento debe actualizar la tabla productos poniendo en_oferta = TRUE todos los productos 
--    cuyo precio sea superior a 50.00. 
--  o Asegúrate de que el evento no se elimine automáticamente tras ejecutarse.  


CREATE EVENT IF NOT EXISTS activar_oferta_flash 
    ON SCHEDULE AT NOW() + INTERVAL 2 MINUTE
    ON COMPLETION PRESERVE
    DO
        UPDATE productos p
           SET p.en_oferta = TRUE 
         WHERE p.precio > 50.00
        ;



-- Ejercicio 3. Evento recurrente de limpieza (EVERY e INTERVAL): 
--  o Crea un evento llamado limpiar_auditoria_antigua que se ejecute cada día, 
--    comenzando a partir de mañana a las 02:00:00. 
--  o Su acción será eliminar de la tabla registros_auditoria todos los registros con una 
--    antigüedad superior a 30 días. 
CREATE EVENT IF NOT EXISTS limpiar_auditoria_antigua 
    ON SCHEDULE EVERY 1 DAY
                STARTS CURRENT_DATE + INTERVAL 1 DAY + INTERVAL 2 HOUR
    ON COMPLETION PRESERVE
    DO
        DELETE 
          FROM registros_auditoria r
         WHERE r.fecha_registro < DATE_SUB(NOW(), INTERVAL 30 DAY)
;

SELECT CURRENT_DATE + INTERVAL 1 DAY + INTERVAL 2 HOUR;
SELECT NOW() - INTERVAL 30 DAY;
SELECT DATE_SUB(NOW(), INTERVAL 30 DAY);

-- DROP EVENT IF EXISTS limpiar_auditoria_antigua;

-- Ejercicio 4. Evento recurrente acotado en el tiempo (STARTS y ENDS): 
--  o Crea un evento llamado depurar_carritos_campana que se ejecute cada 6 horas. 
--  o Debe iniciarse dentro de 1 hora y finalizar exactamente 7 días después de su inicio. 
--  o En cada ejecución, eliminará de la tabla carritos_abandonados aquellos carritos creados 
--    hace más de 7 días. 
CREATE EVENT IF NOT EXISTS depurar_carritos_campana 
    ON SCHEDULE EVERY 6 HOUR
                STARTS NOW() + INTERVAL 1 HOUR
                ENDS   NOW() + INTERVAL 7 DAY 
    ON COMPLETION PRESERVE
    DO
        DELETE 
          FROM carritos_abandonados c
         WHERE c.fecha_creacion < DATE_SUB(NOW(), INTERVAL 7 DAY)
;

SELECT NOW(); -- '2026-12-09 19:29:11'
SELECT NOW()
 UNION ALL
SELECT NOW() + INTERVAL 1 HOUR;
-- '2026-12-09 19:29:51'
-- '2026-12-09 20:29:51'


-- Ejercicio 5. Consulta y verificación de metadatos: 
--  o Muestra los eventos de la base de datos tienda_eventos usando SHOW EVENTS. 
--  o Realiza una consulta contra INFORMATION_SCHEMA.EVENTS para obtener el nombre del 
--    evento (EVENT_NAME), su estado (STATUS), el tipo (EVENT_TYPE), su definición 
--    (EVENT_DEFINITION) y las fechas de inicio y fin (STARTS, ENDS) únicamente para la base de 
--    datos tienda_eventos. 

USE tienda_eventos;
SHOW EVENTS FROM tienda_eventos;
-- con el \G devuelve error de sintaxis (Error 1064)
-- -- SHOW EVENTS FROM tienda_eventos\G

SELECT EVENT_NAME AS 'Nombre del evento', 
       STATUS AS 'Estado',
       EVENT_TYPE AS 'Tipo',
       EVENT_DEFINITION AS 'Defición',
       STARTS AS 'Fecha de inicio',
       ENDS AS 'Fecha fin'
  FROM INFORMATION_SCHEMA.EVENTS
 WHERE EVENT_SCHEMA='tienda_eventos'
;


-- Ejercicio 6. Gestión y ciclo de vida: 
--  o Deshabilita temporalmente el evento limpiar_auditoria_antigua sin borrarlo. 
ALTER EVENT limpiar_auditoria_antigua DISABLE;

--  o Elimina el evento depurar_carritos_campana (evitando errores si no existiera). 
DROP EVENT IF EXISTS depurar_carritos_campana;


