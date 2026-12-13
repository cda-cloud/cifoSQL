-- 3_LOAD__CSV_file_opendatabcn.sql

USE restaurantes;

-- Activar la variable de sistema LOCAL_INFILE
SET GLOBAL local_infile = 1;

-- Buscar la ruta de la variable 'secure_file_priv', donde habrá que copiar el archivo que se quiere cargar
SHOW VARIABLES LIKE 'secure_file_priv';   -- Devuelve: 'C:\ProgramData\MySQL\MySQL Server 8.4\Uploads\'

-- Antes de cargar el archivo hay que copiar el contenido del CSV y pegarlo en un archivo nuevo que sea UTF-8 (porque viene con UTF-16 LE BOM)
-- -- URL origen de datos: https://opendata-ajuntament.barcelona.cat/data/ca/dataset/equipament-restaurants
-- -- Enlace para la descarga del archivo: https://opendata-ajuntament.barcelona.cat/data/dataset/b4d2cc2f-67dc-481a-a7cb-1999fd0d5740/resource/bce0486e-370e-4a72-903f-024ba8902ae1/download
-- -- Archivo descargado: opendatabcn_restaurants_restaurants-csv.csv
-- -- Archivo generado en UTF-8 que se usará para hacer la carga: rest.csv

-- TRUNCATE TABLE restaurantes_opendatabcn;

-- Carga del archivo CSV
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.4/Uploads/rest.csv'
INTO TABLE restaurantes_opendatabcn
-- CHARACTER SET UTF8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
;

-- Comprobar número de registros cargados
-- -- Se han cargado los 2541 registros del archivo
SELECT COUNT(*)
  FROM restaurantes_opendatabcn
  ;
  
SELECT *
  FROM restaurantes_opendatabcn
  ;

