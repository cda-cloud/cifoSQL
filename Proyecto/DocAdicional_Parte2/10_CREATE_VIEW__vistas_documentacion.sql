USE restaurantes;


-- 1. Vista info_tablas: diccionario de datos de las columnas de la BBDD
CREATE OR REPLACE VIEW info_tablas
  AS
  SELECT TABLE_NAME AS 'Tabla',
         COLUMN_NAME AS 'Campo',
         DATA_TYPE AS 'Tipo',
         CHARACTER_MAXIMUM_LENGTH AS 'Tamano',
         COLUMN_KEY AS 'Claves',
         COLUMN_COMMENT AS 'Comentarios del campo'
    FROM information_schema.COLUMNS
   WHERE TABLE_SCHEMA = 'restaurantes'
;

SELECT *
  FROM info_tablas
;


-- 2. Vista registros_tablas: conteo de registros de cada tabla mediante UNION
CREATE OR REPLACE VIEW registros_tablas
  AS
  -- tablas de referencia
  SELECT 'tipos_cocina' AS 'Tabla', COUNT(*) AS 'Número de registros' FROM tipos_cocina
   UNION ALL
  SELECT 'distritos', COUNT(*) FROM distritos
   UNION ALL
  SELECT 'rango_precios', COUNT(*) FROM rango_precios
   UNION ALL
  SELECT 'puntuaciones', COUNT(*) FROM puntuaciones
   UNION ALL
  -- tablas maestras
  SELECT 'restaurantes', COUNT(*) FROM restaurantes
   UNION ALL
  SELECT 'clientes_criticos', COUNT(*) FROM clientes_criticos
   UNION ALL
  -- tablas operativas
  SELECT 'resenyas', COUNT(*) FROM resenyas
;

SELECT *
  FROM registros_tablas
;


-- 3. Vista estructura_bbdd: inventario de tablas, vistas, triggers y rutinas
CREATE OR REPLACE VIEW estructura_bbdd
  AS
  SELECT TABLE_NAME AS 'Objeto',
         TABLE_TYPE AS 'Tipo'
    FROM information_schema.TABLES
   WHERE TABLE_SCHEMA = 'restaurantes'
   UNION
  SELECT EVENT_OBJECT_TABLE AS 'Tabla',
         TRIGGER_NAME AS 'Trigger'
    FROM information_schema.TRIGGERS
   WHERE TRIGGER_SCHEMA = 'restaurantes'
   UNION
  SELECT ROUTINE_NAME AS 'Objeto',
         ROUTINE_TYPE AS 'Tipo'
    FROM information_schema.ROUTINES
   WHERE ROUTINE_SCHEMA = 'restaurantes'
;

  SELECT *
    FROM estructura_bbdd
ORDER BY 2, 1
;

/* 
   Si la vista estructura_bbdd devolviera un error de COLLATION (Illegal mix 
   of collations for operation 'UNION'), se solucionaría con:

CREATE OR REPLACE VIEW estructura_bbdd 
  AS
  SELECT CAST(TABLE_NAME AS CHAR) AS 'Objeto', 
         CAST(TABLE_TYPE AS CHAR) AS 'Tipo'
    FROM information_schema.TABLES
   WHERE TABLE_SCHEMA = 'restaurantes'
   UNION
  SELECT CAST(EVENT_OBJECT_TABLE AS CHAR) AS 'Tabla', 
         CAST(TRIGGER_NAME AS CHAR) AS 'Trigger'
    FROM information_schema.TRIGGERS
   WHERE TRIGGER_SCHEMA = 'restaurantes'
   UNION
  SELECT CAST(ROUTINE_NAME AS CHAR) AS 'Objeto', 
         CAST(ROUTINE_TYPE AS CHAR) AS 'Tipo'
    FROM information_schema.ROUTINES
   WHERE ROUTINE_SCHEMA = 'restaurantes'
;

*/