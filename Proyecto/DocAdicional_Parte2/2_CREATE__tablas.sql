-- 2_CREATE__tablas.sql

USE restaurantes;

-- Tablas:
-- -- TIPOS_COCINA
-- -- DISTRITOS
-- -- RANGOS_PRECIOS
-- -- RESTAURANTES
-- -- CLIENTES_CRITICOS
-- -- PUNTUACIONES
-- -- RESENYAS
-- -- restaurantes_opendatabcn (tabla para carga de datos desde archivo CSV)

-- tabla tipos_cocina
CREATE TABLE tipos_cocina
(
  pk_tipo_cocina  INT         AUTO_INCREMENT    COMMENT 'Identificador único del tipo de cocina',
  tipo_cocina     VARCHAR(50) NOT NULL          COMMENT 'Descripción del tipo de cocina',
  PRIMARY KEY (pk_tipo_cocina),
  UNIQUE (tipo_cocina)
) 
COMMENT='Tabla que contiene los tipos de cocina que elaboran los restaurantes'
;


-- tabla distritos
CREATE TABLE distritos
(
  pk_distrito     INT         AUTO_INCREMENT    COMMENT 'Identificador único del distrito',
  codigo_distrito VARCHAR(2)  NOT NULL          COMMENT 'Código oficial del distrito según el Ajuntament de Barcelona',
  nombre_distrito VARCHAR(50) NOT NULL          COMMENT 'Nombre del distrito',
  PRIMARY KEY (pk_distrito),
  UNIQUE (codigo_distrito),
  UNIQUE (nombre_distrito)
)
COMMENT='Tabla que contiene los distritos dónde se ubican los restaurantes'
;


-- tabla rango_precios
CREATE TABLE rango_precios 
(
  pk_rango_precios    INT                           AUTO_INCREMENT  COMMENT 'Identificador único del rango de precios',
  rango_precios       ENUM('€', '€€', '€€€','€€€€') NOT NULL        COMMENT 'Símbolo del rango de precio en euros',
  desc_rango_precios  VARCHAR(50)                   NOT NULL        COMMENT 'Descripción del rango de precios',
  PRIMARY KEY (pk_rango_precios),
  UNIQUE(rango_precios),
  UNIQUE(desc_rango_precios)
)
COMMENT='Tabla que contiene los rangos de precios que categorizan los restaurantes'
;


-- tabla restaurantes
CREATE TABLE restaurantes
(
  pk_restaurante      INT           AUTO_INCREMENT        COMMENT 'Identificador único del restaurante',
  nombre_restaurante  VARCHAR(100)  NOT NULL              COMMENT 'Nombre del restaurante',
  fk_tipo_cocina      INT                                 COMMENT 'Tipo de cocina que elabora el restaurante. Tabla TIPOS_COCINA',
  fk_distrito         INT           NOT NULL           	  COMMENT 'Distrito en el que se ubica el restaurante. Tabla DISTRITOS',
  fk_rango_precio     INT                                 COMMENT 'Rango de precios en que se categoriza el restaurante. Tabla RANGO_PRECIOS',
  tiene_terraza       BOOLEAN       NOT NULL    DEFAULT 0 COMMENT 'Flag para indicar si el restaurante tiene terraza -valor 1- o si no la tiene -valor 0-',
  fecha_apertura      DATE                                COMMENT 'Fecha de apertura del restaurante por primera vez',
  PRIMARY KEY (pk_restaurante)
) 
COMMENT='Tabla que contiene los restaurantes de la ciudad de Barcelona'
;


-- tabla clientes_criticos
CREATE TABLE clientes_criticos
(
  pk_cliente      INT         AUTO_INCREMENT            COMMENT 'Identificador único del cliente que realiza la crítica al restaurante',
  nombre_usuario  VARCHAR(50) NOT NULL                  COMMENT 'Nombre de usuario que tiene el cliente que realiza la crítica. Debe ser único',
  nivel_experto   BOOLEAN     NOT NULL        DEFAULT 0 COMMENT 'Flag para indicar si el cliente que realiza la crítica tiene el nivel de experto -valor 1- o no lo tiene -valor 0-',
  PRIMARY KEY (pk_cliente),
  UNIQUE (nombre_usuario)
) 
COMMENT='Tabla que contiene los clientes que realizan las críticas o resenyas de los restaurantes'
;


-- tabla puntuaciones
CREATE TABLE puntuaciones 
(
  pk_puntuacion       TINYINT                               UNSIGNED    COMMENT 'Identificador único de la puntuación',
  valor_puntuacion    ENUM('0', '1', '2', '3', '4', '5')    NOT NULL    COMMENT 'Valor que tiene de puntuación',
  desc_puntuacion     VARCHAR(50)                           NOT NULL    COMMENT 'Descripción de la puntuación',
  PRIMARY KEY (pk_puntuacion),
  UNIQUE (valor_puntuacion),
  UNIQUE (desc_puntuacion)
) 
COMMENT='Tabla que contiene los valores de las puntuaciones'
;


-- tabla resenyas
CREATE TABLE resenyas
(
  pk_resenya                INT           AUTO_INCREMENT              COMMENT 'Identificador único de la reseña',
  fk_restaurante            INT           NOT NULL                    COMMENT 'Identificador único del restaurante al que se refiere la reseña. Tabla RESTAURANTES',    -- No tendría sentido tener una reseña que no corresponda a alguno de los restaurantes
  fk_cliente                INT           NOT NULL                    COMMENT 'Identificador único del cliente que realiza la reseña. Tabla CLIENTES_CRITICOS',         -- No tendría sentido tener una reseña que no corresponda a alguno de los clientes_criticos
  fecha_resenya             DATE          NOT NULL                    COMMENT 'Fecha de realización de la reseña',                                                      -- Es requisito de información de las especificaciones, tiene que estar siempre informado
  puntuacion_global         TINYINT       UNSIGNED NOT NULL DEFAULT 1 COMMENT 'Puntuación global sobre el restaurante al que se refiere la reseña',
  puntuacion_comida         TINYINT       UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Puntuación relativa a la comida del restaurante al que se refiere la reseña',
  puntuacion_servicio       TINYINT       UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Puntuación relativa al servicio recibido en el restaurante al que se refiere la reseña',
  puntuacion_calidad_precio TINYINT       UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Puntuación relativa a la relación calidad-precio del restaurante al que se refiere la reseña',
  titulo_resenya            VARCHAR(100)                              COMMENT 'Título de la reseña para mostrar', 
  texto_resenya             VARCHAR(4000)                             COMMENT 'Texto que detalla la experiencia del cliente-crítico. Contenido de la reseña',
  PRIMARY KEY (pk_resenya),
  UNIQUE (fk_restaurante, fk_cliente)
)
COMMENT='Tabla que contiene las reseñas que realizan los clientes-críticos de los restaurantes'
;



-- check constraints
ALTER TABLE resenyas
ADD CONSTRAINT chk_puntuacion_global
CHECK (puntuacion_global IN (1, 2, 3, 4, 5));       -- También se podría hacer con CHECK(puntuacion_comida BETWEEN 0 AND 5)



-- foreign keys
ALTER TABLE restaurantes 
ADD CONSTRAINT fk_tipos_cocina
FOREIGN KEY (fk_tipo_cocina) 
REFERENCES tipos_cocina(pk_tipo_cocina)
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE restaurantes 
ADD CONSTRAINT fk_distritos
FOREIGN KEY (fk_distrito) 
REFERENCES distritos(pk_distrito)
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE restaurantes 
ADD CONSTRAINT fk_rango_precios
FOREIGN KEY (fk_rango_precio)
REFERENCES rango_precios(pk_rango_precios)
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE resenyas
ADD CONSTRAINT fk_restaurantes
FOREIGN KEY (fk_restaurante) 
REFERENCES restaurantes(pk_restaurante)
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE resenyas
ADD CONSTRAINT fk_clientes_criticos
FOREIGN KEY (fk_cliente) 
REFERENCES clientes_criticos(pk_cliente)
ON UPDATE CASCADE ON DELETE RESTRICT;

ALTER TABLE resenyas
ADD CONSTRAINT fk_puntuaciones_comida
FOREIGN KEY (puntuacion_comida) 
REFERENCES puntuaciones(pk_puntuacion);

ALTER TABLE resenyas
ADD CONSTRAINT fk_puntuaciones_servicio
FOREIGN KEY (puntuacion_servicio) 
REFERENCES puntuaciones(pk_puntuacion);

ALTER TABLE resenyas
ADD CONSTRAINT fk_puntuaciones_calidad_precio
FOREIGN KEY (puntuacion_calidad_precio)
REFERENCES puntuaciones(pk_puntuacion);





-- Tabla con los datos de restaurantes de Barcelona obtedidos de OpenDataBCN

-- DROP TABLE IF EXISTS restaurantes_opendatabcn;

CREATE TABLE restaurantes_opendatabcn
(
  register_id                    VARCHAR(100)   COMMENT 'Identificador',
  name                           VARCHAR(100)   COMMENT 'Nom',
  institution_id                 VARCHAR(100)   COMMENT 'Identificador institució',
  institution_name               VARCHAR(100)   COMMENT 'Nom institució',
  created                        DATETIME       COMMENT "Data creació del registre a l'aplicatiu",
  modified                       DATETIME       COMMENT "Data de modificació del registre a l'aplicatiu",
  addresses_roadtype_id          VARCHAR(100)   COMMENT 'Identificador tipus de via',
  addresses_roadtype_name        VARCHAR(100)   COMMENT 'Nom tipus via',
  addresses_road_id              VARCHAR(100)   COMMENT 'Identificador via',
  addresses_road_name            VARCHAR(100)   COMMENT 'Nom via',
  addresses_start_street_number  VARCHAR(100)   COMMENT 'Número inici de la via',
  addresses_end_street_number    VARCHAR(100)   COMMENT 'Número final de la via',
  addresses_neighborhood_id      VARCHAR(100)   COMMENT 'Identificador barri',
  addresses_neighborhood_name    VARCHAR(100)   COMMENT 'Nom barri',
  addresses_district_id          VARCHAR(100)   COMMENT 'Identificador districte',
  addresses_district_name        VARCHAR(100)   COMMENT 'Nom districte',
  addresses_zip_code             VARCHAR(5)     COMMENT 'Codi postal',
  addresses_town                 VARCHAR(100)   COMMENT 'Ciutat',
  addresses_main_address         VARCHAR(100)   COMMENT 'Indicador si la adreça',
  addresses_type                 VARCHAR(10)    COMMENT "Posició de l'adreça",
  values_id                      VARCHAR(100)   COMMENT "Valors d'atribut.Valor de l'identificador",
  values_attribute_id            VARCHAR(100)   COMMENT "Valors d'atribut.Valor de l'atribut",
  values_category                VARCHAR(100)   COMMENT "Valors d'atribut.Categoria",
  values_attribute_name          VARCHAR(100)   COMMENT "Valors d'atribut.Nom",
  values_value                   VARCHAR(100)   COMMENT "Valors d'atribut.Valor",
  values_outstanding             VARCHAR(10)    COMMENT "Valors d'atribut.Destacat",
  values_description             VARCHAR(100)   COMMENT "Valors d'atribut.Descripció",
  secondary_filters_id           VARCHAR(100)   COMMENT "Arbres d'equivalència. Identificador",
  secondary_filters_name         VARCHAR(100)   COMMENT "Arbres d'equivalència. Nom",
  secondary_filters_fullpath     VARCHAR(200)   COMMENT "Arbres d'equivalència.Ruta",
  secondary_filters_tree         VARCHAR(100)   COMMENT "Arbres d'equivalènci",
  secondary_filters_asia_id      VARCHAR(100)   COMMENT "Arbres d'equivalència.Identificador Àsia",
  geo_epgs_25831_x               VARCHAR(100)   COMMENT "Coordenada X ETRS89",
  geo_epgs_25831_y               VARCHAR(100)   COMMENT "Coordenada Y ETRS89",
  geo_epgs_4326_lat              VARCHAR(100)   COMMENT "Longitud",
  geo_epgs_4326_lon              VARCHAR(100)   COMMENT "Latitud",
  estimated_dates                VARCHAR(400)   COMMENT "Dates estimades . Aplica a agenda d'actes i activitats, cultural i esportiva",
  start_date                     VARCHAR(400)   COMMENT "Data inici. Aplica a agenda d'actes i activitats, cultural i esportiva",
  end_date                       VARCHAR(400)   COMMENT "Data fi. Aplica a agenda d'actes i activitats, cultural i esportiva",
  timetable                      VARCHAR(4000)  COMMENT "Horaris"
)
COMMENT='Tabla de restaurantes del origen opendatabcn. Listado de equipamientos de restaurantes de la ciudad de Barcelona.'
;