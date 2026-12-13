from pptx import Presentation
from pptx.util import Inches, Pt
from pptx.dml.color import RGBColor
from pptx.enum.text import PP_ALIGN

# Configuración de paleta de colores profesional
AZUL_OSCURO = RGBColor(15, 44, 89)
AZUL_MEDIO = RGBColor(30, 86, 160)
ACENTO = RGBColor(214, 64, 69)
GRIS_FONDO = RGBColor(244, 246, 249)
GRIS_BORDE = RGBColor(200, 210, 224)
TEXTO_OSCURO = RGBColor(33, 37, 41)
TEXTO_SUAVE = RGBColor(90, 100, 115)
BLANCO = RGBColor(255, 255, 255)

prs = Presentation()
prs.slide_width = Inches(13.333)
prs.slide_height = Inches(7.5)
blank_layout = prs.slide_layouts[6]


def agregar_cabecera(slide, bloque, tiempo, titulo):
    # Barra superior
    bar = slide.shapes.add_shape(1, Inches(0), Inches(0), Inches(13.333), Inches(1.1))
    bar.fill.solid()
    bar.fill.fore_color.rgb = AZUL_OSCURO
    bar.line.fill.background()

    # Etiqueta de bloque y tiempo
    tb_meta = slide.shapes.add_textbox(Inches(0.6), Inches(0.15), Inches(12.1), Inches(0.3))
    tf_meta = tb_meta.text_frame
    p_meta = tf_meta.paragraphs[0]
    p_meta.text = f"{bloque}   |   {tiempo}"
    p_meta.font.size = Pt(14)
    p_meta.font.bold = True
    p_meta.font.color.rgb = RGBColor(173, 216, 255)

    # Título de la diapositiva
    tb_tit = slide.shapes.add_textbox(Inches(0.6), Inches(0.45), Inches(12.1), Inches(0.55))
    tf_tit = tb_tit.text_frame
    p_tit = tf_tit.paragraphs[0]
    p_tit.text = titulo
    p_tit.font.size = Pt(24)
    p_tit.font.bold = True
    p_tit.font.color.rgb = BLANCO


def agregar_tarjeta(slide, left, top, width, height, titulo_tarjeta, lineas):
    box = slide.shapes.add_shape(1, Inches(left), Inches(top), Inches(width), Inches(height))
    box.fill.solid()
    box.fill.fore_color.rgb = GRIS_FONDO
    box.line.color.rgb = GRIS_BORDE
    box.line.width = Pt(1.2)

    tb = slide.shapes.add_textbox(Inches(left + 0.2), Inches(top + 0.15), Inches(width - 0.4), Inches(height - 0.3))
    tf = tb.text_frame
    tf.word_wrap = True

    p0 = tf.paragraphs[0]
    p0.text = titulo_tarjeta
    p0.font.size = Pt(17)
    p0.font.bold = True
    p0.font.color.rgb = AZUL_OSCURO

    for linea in lineas:
        p = tf.add_paragraph()
        p.text = f"• {linea}"
        p.font.size = Pt(14.5)
        p.font.color.rgb = TEXTO_OSCURO
        p.space_before = Pt(8)


def agregar_notas(slide, texto_guion):
    notes_slide = slide.notes_slide
    notes_slide.notes_text_frame.text = texto_guion


# ==============================================================================
# DIAPOSITIVA 1: PORTADA (00:00 - 01:30)
# ==============================================================================
s1 = prs.slides.add_slide(blank_layout)
bg1 = s1.shapes.add_shape(1, Inches(0), Inches(0), Inches(13.333), Inches(7.5))
bg1.fill.solid()
bg1.fill.fore_color.rgb = AZUL_OSCURO
bg1.line.fill.background()

accent1 = s1.shapes.add_shape(1, Inches(0.8), Inches(2.1), Inches(1.2), Inches(0.08))
accent1.fill.solid()
accent1.fill.fore_color.rgb = ACENTO
accent1.line.fill.background()

tb1 = s1.shapes.add_textbox(Inches(0.8), Inches(2.3), Inches(11.5), Inches(3.8))
tf1 = tb1.text_frame
tf1.word_wrap = True

p = tf1.paragraphs[0]
p.text = "Restaurantes Barcelona"
p.font.size = Pt(44)
p.font.bold = True
p.font.color.rgb = BLANCO

p2 = tf1.add_paragraph()
p2.text = "Sistema Relacional de Análisis Gastronómico en MySQL 8.4"
p2.font.size = Pt(24)
p2.font.color.rgb = RGBColor(180, 210, 255)
p2.space_before = Pt(10)

p3 = tf1.add_paragraph()
p3.text = "Autor: César Diéguez Álvarez   |   Curso: IFCD47 – Programación con SQL y BBDD Relacionales"
p3.font.size = Pt(16)
p3.font.color.rgb = BLANCO
p3.space_before = Pt(36)

p4 = tf1.add_paragraph()
p4.text = "Repositorio GitHub: https://github.com"
p4.font.size = Pt(15)
p4.font.color.rgb = RGBColor(173, 216, 255)
p4.space_before = Pt(10)

agregar_notas(s1, (
    "[BLOQUE 1 - INTRODUCCIÓN | 00:00 - 01:30]\n"
    "Buenos días al tribunal. Presento el proyecto 'Restaurantes Barcelona', desarrollado en MySQL 8.4.\n"
    "Barcelona cuenta con más de 2.500 establecimientos de restauración y los usuarios necesitan filtrar no solo "
    "por ubicación o precio, sino por valoraciones fiables y desglosadas (comida, servicio y calidad-precio). "
    "Todo el código y la documentación están disponibles en el repositorio de GitHub indicado en portada."
))

# ==============================================================================
# DIAPOSITIVA 2: OBJETIVOS Y FUENTES OFICIALES (01:30 - 04:00)
# ==============================================================================
s2 = prs.slides.add_slide(blank_layout)
agregar_cabecera(s2, "BLOQUE 1: INTRODUCCIÓN (20%)", "Marca de reloj: 01:30 – 04:00 (2,5 min)", "Objetivos del Sistema y Fuentes de Datos Oficiales")

agregar_tarjeta(s2, 0.6, 1.5, 3.8, 5.3, "1. Objetivo del Proyecto", [
    "Catalogar los restaurantes reales de los 10 distritos de Barcelona.",
    "Gestionar reseñas desglosadas en 4 dimensiones (global, comida, servicio y calidad-precio).",
    "Automatizar reglas de integridad temporal y promoción de críticos expertos.",
    "Garantizar el acceso seguro mediante roles bajo el principio de menor privilegio."
])
agregar_tarjeta(s2, 4.75, 1.5, 3.8, 5.3, "2. Fuentes Oficiales (BCN)", [
    "Open Data Ajuntament de Barcelona: dataset real de equipamientos de restauración (2.541 registros).",
    "Portal de Dades Ajuntament de Barcelona: división territorial oficial de los 10 distritos (códigos '01' a '10').",
    "Datos reales que aportan rigor empírico al análisis."
])
agregar_tarjeta(s2, 8.9, 1.5, 3.8, 5.3, "3. Datos de Actividad", [
    "15 tipos de cocina y 4 rangos de precio ('€' a '€€€€').",
    "101 clientes críticos registrados (perfiles estándar y expertos).",
    "295 reseñas únicas distribuidas en 100 locales, incluyendo casos límite (notas '0' No informado y textos NULL)."
])

agregar_notas(s2, (
    "[BLOQUE 1 - INTRODUCCIÓN | 01:30 - 04:00]\n"
    "Nuestro objetivo es construir un sistema robusto para analizar la restauración de Barcelona.\n"
    "En lugar de inventar establecimientos, integramos dos fuentes oficiales del Ajuntament de Barcelona: "
    "el inventario real de 2.541 restaurantes de Open Data BCN y los 10 distritos oficiales del Portal de Dades. "
    "Sobre esta base real hemos generado un juego de pruebas controlado con 101 usuarios y 295 reseñas para validar "
    "todos los escenarios de consulta, integridad y seguridad."
))

# ==============================================================================
# DIAPOSITIVA 3: ARQUITECTURA Y PROCESO ETL (04:00 - 06:00)
# ==============================================================================
s3 = prs.slides.add_slide(blank_layout)
agregar_cabecera(s3, "BLOQUE 2: NÚCLEO TÉCNICO (60%)", "Marca de reloj: 04:00 – 06:00 (2 min)", "Arquitectura de Ingesta y Proceso ETL")

pasos = [
    ("Paso 1: CSV Origen", ["Archivo opendatabcn_restaurants.csv", "Conversión UTF-16 LE BOM a UTF-8", "Ubicación en secure_file_priv"]),
    ("Paso 2: Tabla Landing", ["Tabla restaurantes_opendatabcn", "Carga masiva con LOAD DATA INFILE", "2.541 registros en bruto sin alterar"]),
    ("Paso 3: Transformación", ["name -> nombre_restaurante", "addresses_district_id -> fk_distrito", "RAND() y FLOOR() para cocina/precio/terraza"]),
    ("Paso 4: Modelo Destino", ["Tabla normalizada restaurantes", "Claves foráneas verificadas", "Listo para explotación analítica"])
]
for idx, (tit_p, items_p) in enumerate(pasos):
    agregar_tarjeta(s3, 0.5 + idx * 3.15, 1.6, 2.9, 4.8, tit_p, items_p)

agregar_notas(s3, (
    "[BLOQUE 2 - NÚCLEO TÉCNICO | 04:00 - 06:00]\n"
    "Para cargar los datos municipales diseñamos un flujo ETL en 4 fases.\n"
    "El CSV original del Ayuntamiento venía en codificación UTF-16 LE BOM con 40 columnas desnormalizadas. "
    "Lo convertimos a UTF-8, lo cargamos en una tabla intermedia o 'landing' mediante LOAD DATA INFILE y, "
    "desde ahí, transformamos y volcamos los registros hacia la tabla normalizada 'restaurantes', simulando "
    "de forma controlada el tipo de cocina, rango de precios y terraza mediante las funciones RAND() y FLOOR()."
))

# ==============================================================================
# DIAPOSITIVA 4: DISEÑO LÓGICO Y NORMALIZACIÓN (06:00 - 09:00)
# ==============================================================================
s4 = prs.slides.add_slide(blank_layout)
agregar_cabecera(s4, "BLOQUE 2: NÚCLEO TÉCNICO (60%)", "Marca de reloj: 06:00 – 09:00 (3 min)", "Diseño Lógico y Normalización (3FN y Boyce-Codd)")

agregar_tarjeta(s4, 0.6, 1.45, 5.9, 2.6, "Teoría Relacional Aplicada (Edgar F. Codd)", [
    "1FN: Claves primarias (PK) en las 7 tablas y atributos 100% atómicos (4 notas separadas).",
    "2FN: Sin dependencias parciales; clave candidata compuesta (fk_restaurante, fk_cliente) en resenyas.",
    "3FN y FNBC: Extracción de 4 tablas maestras eliminando dependencias transitivas; todas las claves UNIQUE son candidatas."
])
agregar_tarjeta(s4, 0.6, 4.25, 5.9, 2.7, "Integridad y Decisiones en MySQL 8.4", [
    "Regla de negocio: 1 usuario = máximo 1 reseña por restaurante (UNIQUE compuesta).",
    "Solución Error 3823: CHECK (1..5) en puntuacion_global y FOREIGN KEY (0..5) en comida, servicio y calidad-precio.",
    "Política referencial: ON UPDATE CASCADE y ON DELETE RESTRICT."
])
agregar_tarjeta(s4, 6.8, 1.45, 5.9, 5.5, "Esquema de las 7 Tablas del Modelo", [
    "TIPOS_COCINA (pk_tipo_cocina, tipo_cocina)",
    "DISTRITOS (pk_distrito, codigo_distrito, nombre_distrito)",
    "RANGO_PRECIOS (pk_rango_precios, rango_precios, desc_rango_precios)",
    "PUNTUACIONES (pk_puntuacion, valor_puntuacion, desc_puntuacion)",
    "RESTAURANTES (pk_restaurante, nombre, fk_tipo_cocina, fk_distrito, fk_rango_precio, tiene_terraza, fecha_apertura)",
    "CLIENTES_CRITICOS (pk_cliente, nombre_usuario, nivel_experto)",
"RESENYAS (pk_resenya, fk_restaurante, fk_cliente, fecha_resenya, 4 puntuaciones, titulo, texto)"
])
agregar_notas(s4, (
"[BLOQUE 2 - NÚCLEO TÉCNICO | 06:00 - 09:00]\n"
"Siguiendo las reglas de normalización de Edgar F. Codd, el diseño lógico alcanza la Tercera Forma Normal y Boyce-Codd.\n"
"Separamos los catálogos maestros para evitar redundancias y dependencias transitivas.\n"
"Destaco una decisión técnica clave en MySQL 8.4: el motor prohíbe combinar CHECK y FOREIGN KEY en la misma columna "
"(Error 3823). Por eso validamos puntuacion_global con CHECK (1..5) para prohibir el 0 ('No informado'), mientras que "
"las otras tres puntuaciones usan clave foránea contra 'puntuaciones' permitiendo valores de 0 a 5."
))

==============================================================================


DIAPOSITIVA 5: EXPLOTACIÓN ANALÍTICA (09:00 - 12:00)


==============================================================================

s5 = prs.slides.add_slide(blank_layout)
agregar_cabecera(s5, "BLOQUE 2: NÚCLEO TÉCNICO (60%)", "Marca de reloj: 09:00 – 12:00 (3 min)", "Explotación Analítica: Consultas SQL, Vistas y Window Functions")
agregar_tarjeta(s5, 0.6, 1.5, 3.85, 5.3, "Cobertura Técnica (15 Consultas)", [
"Selección simple (Consultas 1 y 13) y múltiple con 3 tipos de JOIN: INNER, LEFT y RIGHT JOIN.",
"Subconsulta no correlacionada (Consulta 5) y CTEs con WITH (Consultas 6, 7 y 15).",
"32 funciones nativas de MySQL documentadas.",
"Aprovechamiento directo de índices B-Tree en PK, FK y UNIQUE."
])
agregar_tarjeta(s5, 4.75, 1.5, 3.85, 5.3, "Window Functions (OVER)", [
"RANK() OVER (PARTITION BY distrito): podio Top 3 de restaurantes por cada distrito de Barcelona.",
"ROW_NUMBER() y LAG(): evolución cronológica de notas por local usando CAST(... AS SIGNED).",
"PERCENT_RANK(): percentil de exploración geográfica de los usuarios."
])
agregar_tarjeta(s5, 8.9, 1.5, 3.85, 5.3, "Diccionario y Valor de Negocio", [
"3 vistas de documentación: info_tablas, registros_tablas (UNION ALL) y estructura_bbdd.",
"Detección de 'Joyas Ocultas' (€/€€ con nota >= 4.5).",
"Comparativa de exigencia entre críticos expertos y estándar, y brechas comida vs. servicio."
])
agregar_notas(s5, (
"[BLOQUE 2 - NÚCLEO TÉCNICO | 09:00 - 12:00]\n"
"En la capa de explotación hemos desarrollado 3 vistas de catálogo y 15 consultas analíticas utilizando 32 funciones nativas de MySQL.\n"
"Combinamos INNER, LEFT y RIGHT JOIN, subconsultas no correlacionadas y CTEs para evitar reevaluaciones fila a fila.\n"
"Con Window Functions como RANK() obtenemos el podio por distrito, con LAG() medimos la evolución temporal de cada local "
"(convirtiendo a SIGNED para evitar desbordamientos en bajadas de nota) y con PERCENT_RANK() calculamos el nivel de exploración de cada usuario."
))

==============================================================================


DIAPOSITIVA 6: OBJETOS ALMACENADOS (12:00 - 14:30)


==============================================================================

s6 = prs.slides.add_slide(blank_layout)
agregar_cabecera(s6, "BLOQUE 2: NÚCLEO TÉCNICO (60%)", "Marca de reloj: 12:00 – 14:30 (2,5 min)", "Automatización e Integridad: Triggers, UDFs, SP y Evento")
agregar_tarjeta(s6, 0.6, 1.5, 5.9, 2.55, "4 Disparadores (Ciclo Completo sin Recursividad)", [
"BEFORE INSERT / UPDATE: bloquean fechas anteriores a fecha_apertura o futuras, e impiden cambiar autor/local.",
"AFTER INSERT / DELETE: promocionan a experto (>= 3 reseñas) o retiran el estatus (< 3) automáticamente."
])
agregar_tarjeta(s6, 6.8, 1.5, 5.9, 2.55, "4 Funciones Almacenadas (UDF)", [
"fn_nota_real_resenya: media exacta descartando valores '0' (No informado).",
"fn_clasificacion_restaurante, fn_antiguedad_restaurante y fn_resumen_cliente."
])
agregar_tarjeta(s6, 0.6, 4.3, 5.9, 2.55, "Procedimiento Transaccional (sp_mantenimiento_bbdd)", [
"Control explícito de autocommit, START TRANSACTION y EXIT HANDLER con ROLLBACK ante fallos.",
"Limpia textos (TRIM/NULLIF), sincroniza expertos y optimiza índices (ANALYZE TABLE)."
])
agregar_tarjeta(s6, 6.8, 4.3, 5.9, 2.55, "Evento Programado (ev_mantenimiento_semanal)", [
"Ejecuta CALL sp_mantenimiento_bbdd() cada 7 días.",
"Justificación: los triggers cubren el tiempo real; el ciclo semanal evita penalizar picos diarios."
])
agregar_notas(s6, (
"[BLOQUE 2 - NÚCLEO TÉCNICO | 12:00 - 14:30]\n"
"La lógica de negocio reside en la propia base de datos mediante cuatro mecanismos:\n"
"Primero, 4 triggers que cubren todo el ciclo de vida de una reseña sin generar bucles recursivos.\n"
"Segundo, 4 funciones UDF reutilizables, como el cálculo de nota real ignorando dimensiones no informadas.\n"
"Tercero, un procedimiento almacenado transaccional que gestiona autocommit y ROLLBACK ante cualquier excepción.\n"
"Y cuarto, un evento que ejecuta este mantenimiento cada 7 días para mantener índices óptimos sin afectar al rendimiento diario."
))

==============================================================================


DIAPOSITIVA 7: SEGURIDAD Y ROLES (14:30 - 16:00)


==============================================================================

s7 = prs.slides.add_slide(blank_layout)
agregar_cabecera(s7, "BLOQUE 2: NÚCLEO TÉCNICO (60%)", "Marca de reloj: 14:30 – 16:00 (1,5 min)", "Seguridad y Control de Acceso: Roles y Usuarios")
agregar_tarjeta(s7, 0.6, 1.5, 5.9, 5.3, "rol_administrador  →  Usuario: admin_bcn", [
"Privilegios: ALL PRIVILEGES ON restaurantes.*",
"Alcance acotado exclusivamente al esquema 'restaurantes' (nunca global .).",
"Permite tareas DDL, gestión de triggers/eventos y ejecución del mantenimiento.",
"Activación automática mediante SET DEFAULT ROLE."
])
agregar_tarjeta(s7, 6.8, 1.5, 5.9, 5.3, "rol_usuario  →  Usuario: usuario_bcn", [
"Principio de menor privilegio para usuarios finales o capa de aplicación.",
"SELECT general en tablas y vistas + EXECUTE sobre las 4 funciones UDF.",
"INSERT y UPDATE acotados solo a clientes_criticos y resenyas.",
"Prohibición expresa de DELETE, DDL y modificación de tablas maestras."
])
agregar_notas(s7, (
"[BLOQUE 2 - NÚCLEO TÉCNICO | 14:30 - 16:00]\n"
"Siguiendo la documentación oficial de MySQL 8.4, implementamos seguridad basada en roles bajo el principio de menor privilegio.\n"
"El rol_administrador tiene control total acotado exclusivamente al esquema 'restaurantes'.\n"
"Por su parte, rol_usuario solo permite leer información, ejecutar funciones de consulta y crear o editar reseñas y perfiles, "
"bloqueando cualquier borrado (DELETE) o alteración estructural (DDL). Ambos roles se activan por defecto al iniciar sesión."
))

==============================================================================


DIAPOSITIVA 8: RESULTADOS ALCANZADOS (16:00 - 18:00)


==============================================================================

s8 = prs.slides.add_slide(blank_layout)
agregar_cabecera(s8, "BLOQUE 3: CONCLUSIONES (20%)", "Marca de reloj: 16:00 – 18:00 (2 min)", "Síntesis de Resultados y Valor Analítico")
metricas = [
("7 Tablas (3FN)", "Modelo normalizado sin redundancias y con integridad referencial estricta."),
("2.541 Locales", "Ingesta real desde Open Data BCN vinculada a los 10 distritos oficiales."),
("32 Funciones", "Explotación avanzada con CTEs, Window Functions y vistas de catálogo."),
("100% Blindado", "4 triggers, 4 UDFs, SP transaccional con ROLLBACK y roles acotados.")
]
for idx, (m_tit, m_desc) in enumerate(metricas):
agregar_tarjeta(s8, 0.5 + idx * 3.15, 1.6, 2.9, 4.8, m_tit, [m_desc])
agregar_notas(s8, (
"[BLOQUE 3 - CONCLUSIONES | 16:00 - 18:00]\n"
"En síntesis, el proyecto cumple todos los objetivos planteados: contamos con una base de datos normalizada en 3FN y FNBC, "
"alimentada con más de 2.500 restaurantes reales de Barcelona, explotada mediante 32 funciones SQL y protegida por "
"disparadores, transacciones y roles de seguridad granulares."
))

==============================================================================


DIAPOSITIVA 9: VIABILIDAD, EVOLUCIÓN Y CIERRE (18:00 - 20:00)


==============================================================================

s9 = prs.slides.add_slide(blank_layout)
agregar_cabecera(s9, "BLOQUE 3: CONCLUSIONES (20%)", "Marca de reloj: 18:00 – 20:00 (2 min)", "Viabilidad, Líneas de Evolución Futura y Cierre")
agregar_tarjeta(s9, 0.6, 1.5, 5.9, 5.3, "Líneas de Evolución Futura", [
"Geolocalización espacial: explotar las coordenadas ETRS89/WGS84 del CSV de Open Data BCN con índices SPATIAL para búsquedas por proximidad.",
"Auditoría histórica: añadir tabla log_resenyas para registrar el historial de ediciones.",
"Integración API REST: conectar usuario_bcn a un backend web o móvil."
])
agregar_tarjeta(s9, 6.8, 1.5, 5.9, 5.3, "Conclusión Final", [
"Sistema escalable, íntegro y preparado para producción.",
"Todos los scripts SQL (1 a 11) y la memoria están disponibles en GitHub.",
"Muchas gracias por su atención. Quedo a disposición del tribunal para cualquier pregunta."
])
agregar_notas(s9, (
"[BLOQUE 3 - CONCLUSIONES | 18:00 - 20:00]\n"
"Como líneas de evolución futura, el modelo permite incorporar búsquedas geoespaciales aprovechando las coordenadas "
"ETRS89 y WGS84 que ya existen en el dataset municipal, así como conectar el rol de usuario a una API REST.\n"
"Muchas gracias por su atención. Quedo a disposición del tribunal para responder a sus preguntas."
))
prs.save("Presentacion_Restaurantes_Barcelona_Completa.pptx")
print("Presentación generada correctamente: Presentacion_Restaurantes_Barcelona_Completa.pptx")