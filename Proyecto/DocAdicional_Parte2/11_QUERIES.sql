USE restaurantes;

-- ============================================================================
-- CONSULTA 1: Selección simple + funciones de cadena y fechas
-- Objetivo: Listar restaurantes con terraza abiertos antes de 2020, mostrando
-- su nombre en mayúsculas, año de apertura y días de antigüedad.
-- ============================================================================
  SELECT UPPER(r.nombre_restaurante) AS restaurante,
         r.fecha_apertura,
         YEAR(r.fecha_apertura) AS anyo_apertura,
         DATEDIFF(CURDATE(), r.fecha_apertura) AS dias_abierto
    FROM restaurantes r
   WHERE r.tiene_terraza = 1
     AND r.fecha_apertura < '2020-01-01'
ORDER BY r.fecha_apertura ASC
;


-- ============================================================================
-- CONSULTA 2: Selección múltiple con INNER JOIN (4 tablas) + agregación
-- Objetivo: Obtener la nota media global y de comida de cada restaurante junto
-- con su distrito oficial y su rango de precios formateado.
-- ============================================================================
  SELECT r.nombre_restaurante,
         CONCAT(d.codigo_distrito, ' - ', d.nombre_distrito) AS distrito,
         CONCAT(rp.rango_precios, ' (', rp.desc_rango_precios, ')') AS categoria_precio,
         COUNT(re.pk_resenya) AS total_resenyas,
         ROUND(AVG(re.puntuacion_global), 2) AS media_global,
         ROUND(AVG(NULLIF(re.puntuacion_comida, 0)), 2) AS media_comida
    FROM restaurantes r
         INNER JOIN distritos d
                    ON r.fk_distrito = d.pk_distrito
         INNER JOIN rango_precios rp
                    ON r.fk_rango_precio = rp.pk_rango_precios
         INNER JOIN resenyas re
                    ON r.pk_restaurante = re.fk_restaurante
GROUP BY r.pk_restaurante,
         r.nombre_restaurante,
         distrito,
         categoria_precio
  HAVING COUNT(re.pk_resenya) >= 2
ORDER BY media_global DESC,
         total_resenyas DESC
;


-- ============================================================================
-- CONSULTA 3: LEFT JOIN + IFNULL / COALESCE
-- Objetivo: Mostrar todos los clientes críticos (incluso los que aún no han
-- escrito reseñas), su nivel de experto y la fecha de su última reseña.
-- ============================================================================
  SELECT c.nombre_usuario,
         IF(c.nivel_experto = 1, 'Experto', 'Estándar') AS perfil,
         COUNT(re.pk_resenya) AS resenyas_publicadas,
         COALESCE(DATE_FORMAT(MAX(re.fecha_resenya), '%d/%m/%Y'), 'Sin actividad') AS ultima_resenya
    FROM clientes_criticos c
         LEFT JOIN resenyas re
                   ON c.pk_cliente = re.fk_cliente
GROUP BY c.pk_cliente, 
         c.nombre_usuario,
         c.nivel_experto
ORDER BY resenyas_publicadas DESC,
         c.nombre_usuario ASC
;


-- ============================================================================
-- CONSULTA 4: RIGHT JOIN + filtro de valores nulos
-- Objetivo: Auditar qué reseñas tienen título pero carecen de comentario extenso
-- (texto_resenya IS NULL), mostrando también los restaurantes sin reseñas.
-- ============================================================================
SELECT r.nombre_restaurante,
       re.pk_resenya,
       IFNULL(re.titulo_resenya, 'Sin título') AS titulo,
       re.puntuacion_global
  FROM resenyas re
       RIGHT JOIN restaurantes r
                  ON re.fk_restaurante = r.pk_restaurante
 WHERE re.texto_resenya IS NULL
;


-- ============================================================================
-- CONSULTA 5: Subconsulta NO correlacionada
-- Objetivo: Obtener los restaurantes cuya puntuación media global supera la
-- media global de todos los restaurantes de Barcelona.
-- ============================================================================
  SELECT r.nombre_restaurante,
         ROUND(AVG(re.puntuacion_global), 2) AS media_restaurante
    FROM restaurantes r
         INNER JOIN resenyas re
                    ON r.pk_restaurante = re.fk_restaurante
GROUP BY r.pk_restaurante,
         r.nombre_restaurante
  HAVING AVG(re.puntuacion_global) > (SELECT AVG(re2.puntuacion_global)
                                        FROM resenyas re2
                                     )
ORDER BY media_restaurante DESC
;


-- ============================================================================
-- CONSULTA 6: CTE (Common Table Expression) + CASE WHEN
-- Objetivo: Clasificar los restaurantes según la valoración recibida por parte
-- de críticos expertos (nivel_experto = 1).
-- ============================================================================
WITH metricas_expertos AS 
(
    SELECT r.pk_restaurante,
           r.nombre_restaurante,
           COUNT(re.pk_resenya) AS opiniones_expertos,
           ROUND(AVG(re.puntuacion_global), 2) AS nota_expertos
      FROM restaurantes r
           INNER JOIN resenyas re
                      ON r.pk_restaurante = re.fk_restaurante
           INNER JOIN clientes_criticos c
                      ON re.fk_cliente = c.pk_cliente
     WHERE c.nivel_experto = 1
  GROUP BY r.pk_restaurante,
           r.nombre_restaurante
)
  SELECT me.nombre_restaurante,
         me.opiniones_expertos,
         me.nota_expertos,
         CASE 
              WHEN me.nota_expertos >= 4.5 THEN 'Sello Excelencia BCN'
              WHEN me.nota_expertos >= 3.5 THEN 'Recomendado por Críticos'
              ELSE 'Necesita Mejora'
         END AS distintivo
    FROM metricas_expertos me
ORDER BY me.nota_expertos DESC,
         me.opiniones_expertos DESC
;


-- ============================================================================
-- CONSULTA 7: Window Function (RANK() OVER PARTITION BY)
-- Objetivo: Obtener el podio (Top 3) de los mejores restaurantes dentro de
-- cada distrito de Barcelona según su puntuación media global.
-- ============================================================================
WITH ranking_distritos AS 
(
    SELECT d.nombre_distrito,
           r.nombre_restaurante,
           ROUND(AVG(re.puntuacion_global), 2) AS nota_media,
           RANK() OVER (PARTITION BY d.pk_distrito 
                            ORDER BY AVG(re.puntuacion_global) DESC, COUNT(re.pk_resenya) DESC
                       ) AS posicion_distrito
      FROM restaurantes r
           INNER JOIN distritos d 
                      ON r.fk_distrito = d.pk_distrito
           INNER JOIN resenyas re 
                      ON r.pk_restaurante = re.fk_restaurante
  GROUP BY d.pk_distrito,
           d.nombre_distrito,
           r.pk_restaurante,
           r.nombre_restaurante
)
  SELECT rd.nombre_distrito,
         rd.posicion_distrito,
         rd.nombre_restaurante,
         rd.nota_media
    FROM ranking_distritos rd
   WHERE rd.posicion_distrito <= 3
ORDER BY rd.nombre_distrito ASC,
         rd.posicion_distrito ASC
;


-- ============================================================================
-- CONSULTA 8: Window Function (ROW_NUMBER y LAG)
-- Objetivo: Analizar la evolución cronológica de las puntuaciones de cada
-- restaurante comparando cada reseña con la puntuación anterior recibida.
-- ============================================================================
  SELECT r.nombre_restaurante,
         ROW_NUMBER() OVER (PARTITION BY r.pk_restaurante
                                ORDER BY re.fecha_resenya
                           ) AS num_visita,
         DATE_FORMAT(re.fecha_resenya, '%d-%m-%Y') AS fecha,
         re.puntuacion_global AS nota_actual,
         LAG(re.puntuacion_global) OVER (PARTITION BY r.pk_restaurante
                                             ORDER BY re.fecha_resenya
                                        ) AS nota_anterior,
         (CAST(re.puntuacion_global AS SIGNED) - CAST(LAG(re.puntuacion_global) OVER (PARTITION BY r.pk_restaurante 
                                                                                          ORDER BY re.fecha_resenya
                                                                                     ) AS SIGNED
                                                     )
         ) AS variacion
    FROM resenyas re
         INNER JOIN restaurantes r 
                    ON re.fk_restaurante = r.pk_restaurante
   WHERE r.pk_restaurante IN (1, 2, 3)
ORDER BY r.pk_restaurante, 
         num_visita
;

/* Con el cálculo de "variacion" siguiente:

         (re.puntuacion_global - LAG(re.puntuacion_global) OVER (PARTITION BY r.pk_restaurante
                                                                     ORDER BY re.fecha_resenya
                                                                )
         ) AS variacion

   Devolvía el error: 
        MySQL Error (1690): BIGINT UNSIGNED value is out of range in '(`restaurantes`.`resenyas`.`puntuacion_global` - `lag(re.puntuacion_global) OVER (PARTITION BY r.pk_restaurante ORDER BY re.fecha_resenya ) `)'

   El error ocurre porque puntuacion_global está definida como TINYINT UNSIGNED (sin signo). En MySQL 8.4, la resta entre dos valores UNSIGNED devuelve un resultado también UNSIGNED.
   En cuanto una reseña tiene una nota menor que la anterior (por ejemplo, 4 - 5 = -1), el resultado negativo desborda el rango sin signo y lanza el Error 1690.
   
*/


-- ============================================================================
-- CONSULTA 9: Funciones de longitud y extracción de texto + descripción maestra
-- Objetivo: Listar las reseñas más detalladas mostrando su longitud en
-- caracteres, un extracto de 50 caracteres y la etiqueta textual
-- correspondiente a la nota global (en vez de su valor numérico).
-- ============================================================================
  SELECT c.nombre_usuario,
         r.nombre_restaurante,
         p.desc_puntuacion AS valoracion_global,
         CHAR_LENGTH(re.texto_resenya) AS longitud_caracteres,
         CONCAT(SUBSTRING(re.texto_resenya, 1, 50), '...') AS extracto_resenya
    FROM resenyas re
         INNER JOIN clientes_criticos c 
                    ON re.fk_cliente = c.pk_cliente
         INNER JOIN restaurantes r
                    ON re.fk_restaurante = r.pk_restaurante
         INNER JOIN puntuaciones p
                    ON re.puntuacion_global = p.pk_puntuacion
   WHERE re.texto_resenya IS NOT NULL
ORDER BY longitud_caracteres DESC
   LIMIT 15
;


-- ============================================================================
-- CONSULTA 10: Estadística agregada por tipo de cocina
-- Objetivo: Analizar por tipo de cocina el total de reseñas, nota máxima,
-- nota mínima y desviación estándar de las puntuaciones.
-- ============================================================================
  SELECT tc.tipo_cocina,
         COUNT(re.pk_resenya) AS total_opiniones,
         MAX(re.puntuacion_global) AS nota_maxima,
         MIN(re.puntuacion_global) AS nota_minima,
         ROUND(AVG(re.puntuacion_global), 2) AS media_global,
         ROUND(STDDEV(re.puntuacion_global), 2) AS desviacion_tipica
    FROM tipos_cocina tc
         INNER JOIN restaurantes r
                    ON tc.pk_tipo_cocina = r.fk_tipo_cocina
         INNER JOIN resenyas re
                    ON r.pk_restaurante = re.fk_restaurante
GROUP BY tc.pk_tipo_cocina,
         tc.tipo_cocina
  HAVING COUNT(re.pk_resenya) >= 5
ORDER BY media_global DESC
;

/* La desviación típica (o desviación estándar, calculada con la función STDDEV() en MySQL) 
   mide cuánto se alejan las puntuaciones individuales respecto a la nota media de ese tipo de cocina.

   En el contexto de las reseñas de restaurantes sirve para distinguir regularidad frente a disparidad de opiniones:
    -- Desviación típica baja (cercana a 0, por ejemplo 0.35): Casi todos los clientes ponen notas muy parecidas a 
       la media (por ejemplo, todos puntúan entre 4 y 5). Indica un nivel de calidad muy constante y predecible.
    -- Desviación típica alta (por ejemplo 1.45): Hay opiniones muy polarizadas (clientes que ponen 5 y otros que 
       ponen 1 o 2), aunque la media salga en torno a 3.5. Indica experiencias muy irregulares.
*/


-- ============================================================================
-- CONSULTA 11: Detección de "Joyas Ocultas" (Alta calidad a precio económico)
-- Objetivo: Identificar restaurantes económicos ('€') o moderados ('€€') que
-- tengan una puntuación global media igual o superior a 4.5 y una valoración
-- en relación calidad-precio superior a 4.5.
-- ============================================================================
  SELECT r.nombre_restaurante,
         d.nombre_distrito,
         tc.tipo_cocina,
         rp.rango_precios AS precio,
         COUNT(re.pk_resenya) AS total_resenyas,
         ROUND(AVG(re.puntuacion_global), 2) AS media_global,
         ROUND(AVG(NULLIF(re.puntuacion_calidad_precio, 0)), 2) AS media_calidad_precio
    FROM restaurantes r
         INNER JOIN distritos d
                    ON r.fk_distrito = d.pk_distrito
         INNER JOIN tipos_cocina tc
                    ON r.fk_tipo_cocina = tc.pk_tipo_cocina
         INNER JOIN rango_precios rp
                    ON r.fk_rango_precio = rp.pk_rango_precios
         INNER JOIN resenyas re
                    ON r.pk_restaurante = re.fk_restaurante
   WHERE rp.rango_precios IN ('€', '€€')
GROUP BY r.pk_restaurante,
         r.nombre_restaurante,
         d.nombre_distrito,
         tc.tipo_cocina,
         rp.rango_precios
  HAVING AVG(re.puntuacion_global) >= 4.5
     AND AVG(NULLIF(re.puntuacion_calidad_precio, 0)) >= 4.5
ORDER BY media_global DESC,
         media_calidad_precio DESC
;


-- ============================================================================
-- CONSULTA 12: Comparativa de exigencia: Críticos Expertos vs. Usuarios Estándar
-- Objetivo: Analizar por distrito si los críticos expertos puntúan más bajo
-- (son más exigentes) que los usuarios estándar.
-- ============================================================================
  SELECT d.nombre_distrito,
         COUNT(re.pk_resenya) AS total_opiniones,
         ROUND(AVG(CASE WHEN c.nivel_experto = 1 THEN re.puntuacion_global END), 2) AS media_expertos,
         ROUND(AVG(CASE WHEN c.nivel_experto = 0 THEN re.puntuacion_global END), 2) AS media_estandar,
         ROUND(AVG(CASE WHEN c.nivel_experto = 1 THEN re.puntuacion_global END) -
               AVG(CASE WHEN c.nivel_experto = 0 THEN re.puntuacion_global END), 
               2
              ) AS diferencia_exigencia
    FROM distritos d
         INNER JOIN restaurantes r
                    ON d.pk_distrito = r.fk_distrito
         INNER JOIN resenyas re
                    ON r.pk_restaurante = re.fk_restaurante
         INNER JOIN clientes_criticos c
                    ON re.fk_cliente = c.pk_cliente
GROUP BY d.pk_distrito,
         d.nombre_distrito
ORDER BY diferencia_exigencia ASC
;


-- ============================================================================
-- CONSULTA 13: Estacionalidad y hábitos de publicación de reseñas
-- Objetivo: Descubrir en qué meses y días de la semana se publican más reseñas
-- en Barcelona y cuál es la nota media en cada periodo.
-- ============================================================================
  SELECT MONTHNAME(re.fecha_resenya) AS mes,
         DAYNAME(re.fecha_resenya) AS dia_semana,
         COUNT(re.pk_resenya) AS volumen_resenyas,
         ROUND(AVG(re.puntuacion_global), 2) AS nota_media_periodo
    FROM resenyas re
GROUP BY MONTH(re.fecha_resenya),
         MONTHNAME(re.fecha_resenya),
         DAYOFWEEK(re.fecha_resenya),
         DAYNAME(re.fecha_resenya)
ORDER BY volumen_resenyas DESC,
         MONTH(re.fecha_resenya) ASC
   LIMIT 10
;


-- ============================================================================
-- CONSULTA 14: Restaurantes con desequilibrio entre Comida y Servicio
-- Objetivo: Detectar locales donde la cocina brilla (media comida >= 4.5) pero
-- el servicio lastra la experiencia (media servicio <= 3.0).
-- ============================================================================
  SELECT r.nombre_restaurante,
         d.nombre_distrito,
         ROUND(AVG(NULLIF(re.puntuacion_comida, 0)), 2) AS nota_comida,
         ROUND(AVG(NULLIF(re.puntuacion_servicio, 0)), 2) AS nota_servicio,
         ROUND(AVG(NULLIF(re.puntuacion_comida, 0)) - AVG(NULLIF(re.puntuacion_servicio, 0)), 2) AS brecha_comida_servicio
    FROM restaurantes r
         INNER JOIN distritos d
                    ON r.fk_distrito = d.pk_distrito
         INNER JOIN resenyas re
                    ON r.pk_restaurante = re.fk_restaurante
GROUP BY r.pk_restaurante,
         r.nombre_restaurante,
         d.nombre_distrito
  HAVING AVG(NULLIF(re.puntuacion_comida, 0)) >= 4.5
     AND AVG(NULLIF(re.puntuacion_servicio, 0)) <= 3.0
ORDER BY brecha_comida_servicio DESC
;
/*
   La consulta no devuelve resultados, por lo que no hay restaurantes con
   grandes desequilibrios en las valoraciones de Comida y de Servicio.
*/


-- ============================================================================
-- CONSULTA 15: Exploradores gastronómicos (Diversidad de distritos visitados)
-- Objetivo: Encontrar a los usuarios que han reseñado restaurantes en más
-- distritos distintos de Barcelona, calculando su percentil de actividad.
-- ============================================================================
WITH actividad_usuarios AS 
(
    SELECT c.pk_cliente,
           c.nombre_usuario,
           c.nivel_experto,
           COUNT(DISTINCT r.fk_distrito) AS distritos_visitados,
           COUNT(re.pk_resenya) AS total_resenyas
      FROM clientes_criticos c
    INNER JOIN resenyas re ON c.pk_cliente = re.fk_cliente
    INNER JOIN restaurantes r ON re.fk_restaurante = r.pk_restaurante
  GROUP BY c.pk_cliente,
           c.nombre_usuario,
           c.nivel_experto
)
  SELECT au.nombre_usuario,
         IF(au.nivel_experto = 1, 'Experto', 'Estándar') AS perfil,
         au.distritos_visitados,
         au.total_resenyas,
         ROUND(PERCENT_RANK() OVER (ORDER BY au.distritos_visitados ASC) * 100, 1) AS percentil_exploracion
    FROM actividad_usuarios au
   WHERE au.distritos_visitados >= 2
ORDER BY au.distritos_visitados DESC,
         au.total_resenyas DESC
;

/*
   El percentil (calculado con la Window Function PERCENT_RANK() en MySQL) indica la posición relativa 
   de un usuario respecto al resto en porcentaje (de 0 a 100).
   En la Consulta 15, mide qué porcentaje de los usuarios activos ha visitado menos distritos distintos de Barcelona que ese usuario:
   - Percentil 90.0: Ese cliente ha explorado más distritos de Barcelona que el 90 % de los demás usuarios (está en el Top 10 % más explorador).
   - Percentil 50.0: Está justo en la mediana (la mitad de los usuarios han visitado menos distritos que él y la otra mitad más).
   - Percentil 0.0: Es el mínimo del grupo analizado (nadie ha visitado menos distritos que él).
*/