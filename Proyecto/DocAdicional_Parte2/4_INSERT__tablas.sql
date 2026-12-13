-- 4_INSERT__tablas.sql

USE restaurantes;


-- tabla tipos_cocina
-- SET FOREIGN_KEY_CHECKS = 0;
-- TRUNCATE TABLE tipos_cocina;
-- SET FOREIGN_KEY_CHECKS = 1;
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Catalana');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Vasca');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Gallega');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Mediterránea');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Italiana');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Griega');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Mexicana');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Peruana');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Venezolana');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Argentina');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Japonesa');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('China');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('India');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Etíope');
INSERT INTO tipos_cocina (tipo_cocina) VALUES ('Otro');


-- tabla distritos
-- SET FOREIGN_KEY_CHECKS = 0;
-- TRUNCATE TABLE distritos;
-- SET FOREIGN_KEY_CHECKS = 1;
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('01', "Ciutat Vella");
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('02', "L'Eixample");
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('03', "Sants-Montjuïc");
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('04', "Les Corts");
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('05', "Sarrià-Sant Gervasi");
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('06', "Gràcia");
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('07', "Horta-Guinardó");
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('08', "Nou Barris");
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('09', "Sant Andreu");
INSERT INTO distritos (codigo_distrito, nombre_distrito) VALUES ('10', "Sant Martí");


-- tabla rango_precios
-- SET FOREIGN_KEY_CHECKS = 0;
-- TRUNCATE TABLE rango_precios;
-- SET FOREIGN_KEY_CHECKS = 1;
INSERT INTO rango_precios (rango_precios, desc_rango_precios) VALUES ('€', 'Económico');
INSERT INTO rango_precios (rango_precios, desc_rango_precios) VALUES ('€€', 'Moderado');
INSERT INTO rango_precios (rango_precios, desc_rango_precios) VALUES ('€€€', 'Caro');
INSERT INTO rango_precios (rango_precios, desc_rango_precios) VALUES ('€€€€', 'Lujoso');


-- tabla puntuaciones
-- SET FOREIGN_KEY_CHECKS = 0;
-- TRUNCATE TABLE puntuaciones;
-- SET FOREIGN_KEY_CHECKS = 1;
INSERT INTO puntuaciones (pk_puntuacion, valor_puntuacion, desc_puntuacion) VALUES (0, '0', 'No informado');
INSERT INTO puntuaciones (pk_puntuacion, valor_puntuacion, desc_puntuacion) VALUES (1, '1', 'Pésimo');
INSERT INTO puntuaciones (pk_puntuacion, valor_puntuacion, desc_puntuacion) VALUES (2, '2', 'Malo');
INSERT INTO puntuaciones (pk_puntuacion, valor_puntuacion, desc_puntuacion) VALUES (3, '3', 'Normal');
INSERT INTO puntuaciones (pk_puntuacion, valor_puntuacion, desc_puntuacion) VALUES (4, '4', 'Muy bueno');
INSERT INTO puntuaciones (pk_puntuacion, valor_puntuacion, desc_puntuacion) VALUES (5, '5', 'Excelente');


-- tabla restaurantes 
-- SET FOREIGN_KEY_CHECKS = 0;
-- TRUNCATE TABLE restaurantes;	    -- NOTA: TRUNCATE en vez de DELETE porque así se reinicia el AUTO_INCREMENT a 1
-- SET FOREIGN_KEY_CHECKS = 1;
INSERT INTO restaurantes (nombre_restaurante,
						  fk_tipo_cocina,
						  fk_distrito,
						  fk_rango_precio,
						  tiene_terraza,
						  fecha_apertura
						 )
SELECT r.name,
	   FLOOR(1 + RAND() * 15),  -- Se usa para generar un tipo de cocina entre 1 y 15
	   r.addresses_district_id,
	   FLOOR(1 + RAND() * 4),   -- Se usa para generar un rango de precios entre 1 y 4
	   RAND() < 0.5,			-- Valor aleatorio con 50% probabilidad
	   r.created                -- Se usa para simular la fecha de apertura
  FROM restaurantes_opendatabcn r
;

/*
   -- Query a utilizar si en el dataset real de Open Data BCN (2.541 registros), 
      algunas filas tuvieran addresses_district_id vacío ('') o NULL (por ejemplo, 
	  locales sin distrito asignado o fuera de distrito)
INSERT INTO restaurantes (nombre_restaurante,
						  fk_tipo_cocina,
						  fk_distrito,
						  fk_rango_precio,
						  tiene_terraza,
						  fecha_apertura
						 )
SELECT TRIM(r.name),
       FLOOR(1 + RAND() * 15),
       CAST(r.addresses_district_id AS UNSIGNED),
       FLOOR(1 + RAND() * 4),
       RAND() < 0.5,
       DATE(r.created)
  FROM restaurantes_opendatabcn r
 WHERE r.name IS NOT NULL 
   AND TRIM(r.name) <> ''
   AND r.addresses_district_id REGEXP '^(0?[1-9]|10)$'
;


*/


-- tabla clientes_criticos
-- SET FOREIGN_KEY_CHECKS = 0;
-- TRUNCATE TABLE clientes_criticos;
-- SET FOREIGN_KEY_CHECKS = 1;
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('marc_bcn_foodie', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('laia_tapes', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('jordi_gourmet', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('clara_eixample', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('pol_bravas', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('mireia_cuina', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('oriol_vermuter', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('anna_gracia88', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('xavi_gastrobcn', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('nuria_dolca', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('pau_marisc', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('elena_poblenou', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('sergi_tastaolletes', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('carla_born', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('arnau_sants', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('gemma_sarria', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('roger_paella', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('aina_mediterrania', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('david_rambla', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('marta_lescorts', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('albert_fideua', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('judit_pastisseria', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('ferran_brasa', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('cristina_raval', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('quime_barceloneta', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('sonia_horta', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('ton_calçotada', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('alba_santantoni', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('joan_celler', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('silvia_menudeldia', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('hector_ramenbcn', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('irene_noubarris', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('guillem_ostres', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('patricia_gotic', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('nil_croquetes', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('berta_santandreu', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('oscar_bodega', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('eva_veggiebcn', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('raquel_montjuic', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('marti_canelons', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('noemi_esmorzar', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('lluis_sumiller', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('marina_diagonal', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('gerard_escudella', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('laura_clot', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('adri_burgersbcn', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('natalia_pedralbes', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('ivan_poblesec', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('miriam_arròs', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('victor_guinardo', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('ester_boqueria', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('biel_forquilla', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('claudia_vilaolimpica', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('dani_pinxos', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('rosa_tradicio', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('alex_sushibcn', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('montse_bonprofit', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('enric_peixfresc', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('julia_tibidabo', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('pablo_cervesaartesana', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('ona_santgervasi', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('ruben_platillos', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('mar_cuinadautor', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('isaac_mercat', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('gloria_xocolata', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('didac_alloli', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('tania_cava', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('edu_fogons', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('beatriu_glories', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('francesc_gastronomia', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('olga_ribera', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('ignasi_tapesbcn', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('sara_brunchbcn', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('jan_torrada', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('andrea_passeigdegracia', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('miquel_bacalla', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('carme_casolana', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('hugo_streetfood', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('neust_bcnfood', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('lorenzo_trattoria', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('meritxell_vermuteria', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('bernat_graella', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('elisa_forum', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('ramon_suquet', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('ainhoa_paralel', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('xavier_taulapara2', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('sofia_pasteleria', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('eric_bcnlover', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('emma_carmel', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('aleix_formatges', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('lorena_sagradafamilia', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('jaume_mandonguilles', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('carmen_bonanova', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('lucas_tacobcn', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('mariona_fonda', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('sergio_marisqueria', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('blanca_crema', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('mateu_trinxat', 1);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('veronica_campnou', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('toni_pica_pica', 0);
INSERT INTO clientes_criticos (nombre_usuario, nivel_experto) VALUES ('gemma_paladar_fino', 1);




-- tabla resenyas
-- SET FOREIGN_KEY_CHECKS = 0;
-- TRUNCATE TABLE resenyas;
-- SET FOREIGN_KEY_CHECKS = 1;
-- ============================================================================
-- BLOQUE 1: Reseñas para los restaurantes 1 al 10
-- ============================================================================
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (1, 1, '2025-09-14', 5, 5, 5, 4, 'Imprescindible en el Eixample', 'Producto de temporada espectacular y un trato muy cercano en sala. El arroz meloso estaba en su punto exacto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (1, 2, '2025-10-02', 4, 5, 4, 4, 'Muy buena cocina catalana', 'Platos tradicionales bien ejecutados. Conviene reservar con antelación porque siempre está lleno.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (1, 3, '2025-11-18', 3, 3, 3, 3, 'Correcto sin más', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (2, 1, '2025-08-21', 4, 4, 4, 5, 'Tapas de diez a buen precio', 'Las bombas y las bravas son de las mejores del barrio. Relación calidad-precio difícil de superar.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (2, 4, '2025-12-05', 5, 5, 4, 5, 'Repetiremos seguro', 'Nos encantó la terraza y la rapidez de los camareros incluso estando a rebosar.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (2, 7, '2026-01-11', 4, 4, 0, 4, 'Buen vermut de domingo', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (3, 5, '2025-07-09', 2, 2, 2, 1, 'Demasiado caro para lo que ofrecen', 'Raciones muy escasas y tiempos de espera eternos entre plato y plato.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (3, 6, '2025-09-30', 1, 2, 1, 1, 'Decepción total', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (4, 8, '2025-10-19', 5, 5, 5, 5, 'Joyita escondida en Gràcia', 'Menú de mediodía súper completo, casero y con opciones vegetarianas muy trabajadas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (4, 9, '2025-11-27', 5, 5, 5, 4, 'Técnica y sabor', 'Se nota el oficio en cocina. Los postres caseros merecen mención aparte.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (4, 10, '2026-02-03', 4, 4, 5, 4, 'Ambiente muy acogedor', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (5, 11, '2025-06-15', 4, 5, 3, 3, 'Excelente marisco fresco', 'El producto del mar es inmejorable, aunque el servicio fue algo seco.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (5, 12, '2025-08-04', 5, 5, 5, 4, 'La mejor paella de Poblenou', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (6, 2, '2025-11-01', 3, 4, 2, 3, 'Buena comida pero servicio lento', 'Los platos estaban muy sabrosos, pero tardaron 40 minutos en traer los primeros.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (6, 13, '2026-01-22', 4, 4, 4, 4, 'Buena opción en Sants', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (7, 14, '2025-09-08', 5, 5, 4, 4, 'Encanto en el Born', 'Cocina fusión muy original sin perder la base mediterránea. Cócteles excelentes.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (7, 15, '2025-12-19', 4, 4, 4, 3, 'Muy recomendable para cenar', 'Platos creativos y buena presentación, aunque las mesas están algo juntas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (7, 1, '2026-02-14', 5, 5, 5, 4, 'Menú degustación brillante', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (8, 3, '2025-07-25', 2, 2, 3, 2, 'Ha bajado mucho el nivel', 'Solía ser un clásico del barrio, pero hoy en día vive de las rentas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (8, 9, '2025-10-12', 3, 3, 3, 0, 'Sin grandes sorpresas', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (9, 4, '2025-11-09', 5, 5, 5, 5, 'Auténtica cocina japonesa', 'Ramen con caldo cocinado a fuego lento durante horas y gyozas hechas a mano.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (9, 12, '2026-01-30', 4, 5, 4, 4, 'Gran descubrimiento', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (10, 5, '2025-08-17', 4, 4, 4, 5, 'Brasa tradicional de calidad', 'Carnes maduradas al punto exacto y guarniciones abundantes.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (10, 8, '2025-12-28', 5, 5, 5, 4, 'Comida familiar perfecta', 'Nos atendieron de maravilla siendo un grupo grande. Los calçots estaban buenísimos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (10, 15, '2026-02-20', 3, 0, 0, 0, 'Aceptable para ir con grupo', NULL);

-- ============================================================================
-- BLOQUE 2: Reseñas para los restaurantes 11 al 20 (completan las 20 sin texto_resenya)
-- ============================================================================
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (11, 16, '2025-06-12', 5, 5, 5, 4, 'Gran descubrimiento en el barrio', 'Producto fresco y elaboraciones muy cuidadas. Volveremos sin duda.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (11, 47, '2025-09-18', 4, 4, 4, 4, 'Muy recomendable', 'Buen equilibrio entre calidad y precio, con un servicio amable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (11, 78, '2026-01-15', 4, 5, 3, 4, 'Cocina sobresaliente', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (12, 17, '2025-07-04', 3, 3, 3, 3, 'Correcto para comer de menú', 'Cumple bien para un mediodía laborable sin grandes pretensiones.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (12, 48, '2025-10-21', 4, 4, 4, 5, 'Excelente relación calidad-precio', 'Raciones generosas y precios muy contenidos para la zona.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (12, 79, '2026-02-09', 4, 4, 5, 4, 'Trato muy cercano', NULL);

INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (13, 18, '2025-06-29', 5, 5, 5, 5, 'De diez en todos los sentidos', 'Uno de los mejores locales que hemos probado este año en Barcelona.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (13, 49, '2025-11-03', 5, 5, 4, 4, 'Sabores auténticos', 'Se nota la mano experta en cocina y el respeto por la materia prima.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (13, 80, '2026-03-11', 4, 4, 4, 4, 'Ambiente estupendo', NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (14, 19, '2025-08-10', 2, 2, 3, 2, 'Un poco decepcionante', 'Esperábamos más variedad en la carta y raciones algo más completas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (14, 50, '2025-12-14', 3, 3, 3, 3, 'Sin más', 'No está mal para salir del paso, pero hay mejores opciones cerca.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (14, 81, '2026-04-02', 3, 4, 2, 3, 'Buena comida pero servicio lento', NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (15, 20, '2025-07-19', 4, 4, 5, 4, 'Servicio impecable', 'Atención rápida y muy profesional. Carta de vinos muy bien elegida.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (15, 51, '2025-10-08', 5, 5, 5, 4, 'Experiencia gastronómica top', 'Platos bien presentados y llenos de matices.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (15, 82, '2026-02-27', 4, 4, 4, 4, 'Repetiremos pronto', NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (16, 21, '2025-06-18', 5, 5, 4, 5, 'Brutal relación calidad-precio', 'Comimos de maravilla a un precio muy razonable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (16, 52, '2025-11-19', 4, 5, 4, 4, 'Producto de primera', 'Se nota frescura en cada plato que sale de cocina.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (16, 83, '2026-03-05', 4, 4, 0, 4, 'Muy buen sitio', NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (17, 22, '2025-08-03', 4, 4, 4, 4, 'Postres caseros espectaculares', 'Todo estuvo muy bueno, pero el final dulce fue inolvidable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (17, 53, '2025-12-01', 5, 5, 5, 4, 'Encanto especial', 'Local acogedor y cocina hecha con mucho mimo.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (17, 84, '2026-04-14', 4, 4, 5, 4, 'Gran atención', NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (18, 23, '2025-07-11', 5, 5, 5, 5, 'Imprescindible en su categoría', 'Punto de cocción exacto y sabores muy bien equilibrados.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (18, 54, '2025-10-29', 4, 4, 4, 4, 'Muy buena opción para cenar', 'Conviene reservar porque los fines de semana se llena rápido.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (18, 85, '2026-01-24', 5, 5, 4, 5, 'Volveremos seguro', NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (19, 24, '2025-06-25', 1, 2, 1, 1, 'Mala experiencia', 'Mucho ruido, mesas demasiado juntas y servicio muy desorganizado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (19, 55, '2025-09-14', 2, 2, 2, 2, 'No cumplió expectativas', 'Precios altos para la calidad ofrecida.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (19, 86, '2026-02-16', 2, 3, 2, 2, 'Regular', NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (20, 25, '2025-08-19', 4, 5, 4, 4, 'Sabor auténtico', 'Recetas tradicionales bien respetadas y raciones generosas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (20, 56, '2025-11-26', 4, 4, 4, 5, 'Buen precio y buena comida', 'Ideal para ir en grupo sin gastar demasiado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (20, 87, '2026-03-29', 5, 5, 5, 4, 'Excelente descubrimiento', NULL);
-- ============================================================================
-- BLOQUE 3: Reseñas para los restaurantes 21 al 50 (30 reseñas sin título ni texto)
-- ============================================================================
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (21, 26, '2025-07-08', 4, 4, 4, 4, 'Muy agradable', 'Buen ambiente de barrio y platos caseros bien elaborados.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (21, 57, '2025-10-15', 5, 5, 5, 5, 'De nuestros sitios preferidos', 'Siempre que vamos salimos encantados.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (21, 88, '2026-01-30', 4, 4, 3, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (22, 27, '2025-06-30', 5, 5, 5, 4, 'Producto de temporada top', 'Carta corta pero todo ejecutado a la perfección.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (22, 58, '2025-12-09', 4, 5, 4, 4, 'Gran nivel culinario', 'Combinaciones originales sin perder la esencia del producto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (22, 89, '2026-04-08', 5, 5, 5, 5, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (23, 28, '2025-08-14', 3, 3, 4, 3, 'Correcto sin destacar', 'Buen servicio, pero los platos resultaron algo planos de sabor.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (23, 59, '2025-11-11', 4, 4, 4, 4, 'Buena experiencia', 'Local tranquilo y platos bien resueltos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (23, 90, '2026-02-19', 3, 0, 0, 0, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (24, 29, '2025-07-22', 5, 5, 4, 5, 'Bodega auténtica', 'Excelente selección de vinos a copas y platillos para acompañar.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (24, 60, '2025-10-04', 4, 4, 4, 4, 'Muy buen ambiente', 'Ideal para picar algo al salir del trabajo.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (24, 91, '2026-03-17', 5, 5, 5, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (25, 30, '2025-06-15', 4, 4, 4, 5, 'Menú diario muy completo', 'Buena cocina casera y servicio ágil.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (25, 61, '2025-12-18', 4, 4, 5, 4, 'Trato de diez', 'Muy atentos en todo momento.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (25, 92, '2026-04-21', 3, 3, 3, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (26, 31, '2025-08-27', 5, 5, 5, 4, 'Caldo espectacular', 'Se nota la cocción lenta y el cariño en cada detalle.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (26, 62, '2025-11-08', 4, 5, 4, 4, 'Muy sabroso', 'Platos contundentes y llenos de sabor.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (26, 93, '2026-01-12', 5, 5, 4, 5, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (27, 32, '2025-07-16', 2, 2, 2, 2, 'Algo flojo', 'Le falta chispa a los platos y el local es un poco frío.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (27, 63, '2025-10-25', 3, 3, 3, 3, 'Normalito', 'Correcto sin más.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (27, 94, '2026-03-02', 2, 3, 2, 2, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (28, 33, '2025-06-21', 5, 5, 5, 4, 'Marisco fresquísimo', 'Ostras y almejas de calidad superior.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (28, 64, '2025-12-03', 5, 5, 5, 4, 'Para darse un homenaje', 'Producto del mar tratado con enorme respeto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (28, 95, '2026-04-10', 4, 5, 4, 3, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (29, 34, '2025-08-06', 4, 4, 4, 4, 'Buen rincón en el centro', 'Ideal para hacer un alto y comer bien.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (29, 65, '2025-11-17', 4, 4, 5, 4, 'Muy buena atención', 'Personal encantador y platos bien presentados.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (29, 96, '2026-02-04', 5, 5, 4, 5, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (30, 35, '2025-07-28', 5, 5, 5, 5, 'Las mejores croquetas', 'Cremosas por dentro y crujientes por fuera. Un espectáculo.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (30, 66, '2025-10-12', 4, 4, 4, 4, 'Tapas muy bien ejecutadas', 'Buena materia prima y raciones correctas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (30, 97, '2026-03-22', 4, 5, 4, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (31, 36, '2025-06-19', 4, 4, 4, 4, 'Buen ambiente', 'Local acogedor con buena selección musical y comida rica.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (31, 67, '2025-12-22', 5, 5, 5, 4, 'Cocina con personalidad', 'Platos originales muy bien resueltos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (31, 98, '2026-04-18', 4, 4, 4, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (32, 37, '2025-08-23', 5, 5, 5, 5, 'Bodega tradicional de diez', 'Vermut casero, conservas de lujo y trato familiar.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (32, 68, '2025-11-30', 4, 4, 4, 5, 'Auténtico sabor de barrio', 'Sitios así ya quedan pocos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (32, 99, '2026-02-11', 5, 5, 4, 5, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (33, 38, '2025-07-02', 5, 5, 5, 5, 'Opciones vegetales increíbles', 'Platos llenos de color, textura y muchísimo sabor.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (33, 69, '2025-10-18', 4, 4, 5, 4, 'Muy buena atención', 'Te explican cada ingrediente con detalle.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (33, 100, '2026-03-08', 5, 5, 4, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (34, 39, '2025-06-27', 3, 3, 4, 3, 'Vistas bonitas, comida correcta', 'La terraza merece la pena; la carta cumple sin alardes.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (34, 70, '2025-12-06', 4, 4, 4, 3, 'Buen lugar para desconectar', 'Ambiente relajado y servicio cordial.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (34, 101, '2026-04-25', 4, 4, 4, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (35, 40, '2025-08-12', 5, 5, 5, 5, 'Canelones memorables', 'Bechamel suave y relleno jugoso, como hechos en casa.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (35, 71, '2025-11-05', 5, 5, 4, 4, 'Cocina catalana de diez', 'Guisos tradicionales con una ejecución impecable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (35, 1, '2026-03-14', 4, 5, 4, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (36, 41, '2025-07-14', 4, 4, 4, 5, 'Desayunos de tenedor brutales', 'Bocadillos calientes y platos de cuchara para empezar bien el día.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (36, 72, '2025-10-30', 4, 4, 4, 4, 'Auténtico', 'Buen café y bollería recién hecha.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (36, 2, '2026-01-20', 5, 5, 5, 5, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (37, 42, '2025-06-23', 5, 5, 5, 4, 'Bodega de vinos extraordinaria', 'Referencias poco habituales y maridaje muy acertado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (37, 73, '2025-12-11', 5, 5, 5, 4, 'Experiencia redonda', 'Tanto la comida como el asesoramiento en sala son de primer nivel.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (37, 3, '2026-04-06', 4, 4, 5, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (38, 43, '2025-08-30', 3, 3, 3, 3, 'Correcto sin más', 'Ubicación muy céntrica, platos aceptables.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (38, 74, '2025-11-21', 4, 4, 4, 3, 'Buen servicio', 'Atención rápida incluso con el local lleno.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (38, 4, '2026-02-28', 3, 0, 0, 0, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (39, 44, '2025-07-05', 5, 5, 5, 5, 'Escudella inolvidable', 'Cocina de cuchara tradicional hecha como antes.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (39, 75, '2025-10-09', 4, 5, 4, 4, 'Sabores de siempre', 'Raciones generosas y producto de calidad.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (39, 5, '2026-03-19', 5, 5, 5, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (40, 45, '2025-06-17', 4, 4, 4, 5, 'Gran joya en el Clot', 'Trato cercano y comida casera muy rica.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (40, 76, '2025-12-15', 4, 4, 4, 4, 'Muy buen ambiente', 'Perfecto para cenar en familia.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (40, 6, '2026-04-12', 5, 5, 5, 5, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (41, 46, '2025-08-08', 5, 5, 4, 5, 'Hamburguesas de otro nivel', 'Carne madurada jugosa y pan brioche tierno.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (41, 77, '2025-11-14', 4, 4, 4, 4, 'Muy buenas patatas caseras', 'Porciones generosas y salsas originales.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (41, 7, '2026-01-29', 4, 5, 3, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (42, 47, '2025-07-24', 5, 5, 5, 4, 'Elegancia y buen gusto', 'Servicio de sala impecable y platos muy refinados.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (42, 78, '2025-10-27', 5, 5, 5, 4, 'Velada perfecta', 'Tranquilidad, espacio amplio entre mesas y cocina excelente.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (42, 8, '2026-03-03', 4, 5, 4, 3, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (43, 48, '2025-06-11', 4, 4, 4, 5, 'Planazo en Poble-sec', 'Platillos variados y ambiente muy animado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (43, 79, '2025-12-20', 5, 5, 4, 5, 'De diez para compartir', 'Todo estaba riquísimo y a muy buen precio.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (43, 9, '2026-04-16', 4, 4, 4, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (44, 49, '2025-08-16', 5, 5, 5, 4, 'Arroz en su punto exacto', 'Socarrat fino y sabor intenso en cada bocado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (44, 80, '2025-11-02', 4, 5, 4, 4, 'Gran arrocería', 'Entrantes muy buenos y arroz espectacular.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (44, 10, '2026-02-14', 5, 5, 5, 5, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (45, 50, '2025-07-10', 3, 3, 4, 3, 'Sencillo y correcto', 'Buen trato de los dueños, comida casera normalita.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (45, 81, '2025-10-19', 4, 4, 4, 4, 'Buena sorpresa en el barrio', 'Platos abundantes y sabrosos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (45, 11, '2026-03-26', 3, 3, 3, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (46, 51, '2025-06-28', 5, 5, 5, 4, 'Producto fresco de mercado', 'Cocina directa sin artificios donde brilla la materia prima.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (46, 82, '2025-12-08', 5, 5, 4, 4, 'Espectacular', 'Todo lo que pedimos fuera de carta estaba increíble.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (46, 12, '2026-04-04', 4, 5, 4, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (47, 52, '2025-08-22', 4, 4, 4, 4, 'Buen ritmo y buena cocina', 'Platos bien ejecutados y ambiente agradable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (47, 83, '2025-11-24', 5, 5, 5, 5, 'De diez', 'Atención estupenda y comida deliciosa.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (47, 13, '2026-02-07', 4, 4, 4, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (48, 53, '2025-07-17', 2, 2, 2, 2, 'Demasiado turístico', 'Mucho ruido y platos poco cuidados.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (48, 84, '2025-10-11', 3, 3, 3, 2, 'Terraza agradable, comida justa', 'Bien para tomar algo frente al mar, pero no tanto para comer.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (48, 14, '2026-03-10', 2, 2, 3, 2, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (49, 54, '2025-06-14', 5, 5, 4, 5, 'Pintxos de primera', 'Gran variedad en barra y platos calientes recién hechos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (49, 85, '2025-12-27', 4, 4, 4, 4, 'Muy divertido para ir en grupo', 'Ambiente animado y buena sidra.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (49, 15, '2026-04-20', 4, 4, 5, 4, NULL, NULL);
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (50, 55, '2025-08-01', 5, 5, 5, 5, 'Cocina tradicional impecable', 'Guisos hechos a fuego lento con un sabor extraordinario.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (50, 86, '2025-11-09', 5, 5, 5, 4, 'Un acierto seguro', 'Todo el mundo salió encantado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (50, 16, '2026-01-18', 4, 5, 4, 4, NULL, NULL);
-- ============================================================================
-- BLOQUE 4: Reseñas para los restaurantes 51 al 100 (título y texto informados)
-- ============================================================================
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (51, 56, '2025-07-21', 5, 5, 5, 4, 'Sushi de altísimo nivel', 'Corte perfecto del pescado y arroz templado en su punto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (51, 87, '2025-10-16', 4, 5, 4, 4, 'Gran japonés', 'Nigiris espectaculares y atención muy cuidada.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (51, 17, '2026-03-01', 5, 5, 4, 4, 'Repetiremos pronto', 'Producto fresquísimo.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (52, 57, '2025-06-20', 4, 4, 4, 5, 'Buen menú y buen trato', 'Comida casera sabrosa y raciones generosas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (52, 88, '2025-12-13', 4, 4, 5, 4, 'Muy acogedor', 'Te hacen sentir muy a gusto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (52, 18, '2026-04-09', 4, 4, 4, 4, 'Correctísimo', 'Muy buena opción en el barrio.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (53, 58, '2025-08-25', 5, 5, 5, 4, 'Pescado salvaje espectacular', 'Lubina a la sal en su punto exacto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (53, 89, '2025-11-28', 5, 5, 4, 4, 'Marisquería de referencia', 'Todo fresquísimo y bien preparado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (53, 19, '2026-02-22', 4, 5, 4, 3, 'Gran calidad', 'Producto de primera categoría.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (54, 59, '2025-07-03', 4, 4, 4, 4, 'Bonitas vistas y buena carta', 'Ideal para una comida relajada.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (54, 90, '2025-10-22', 4, 4, 4, 4, 'Muy agradable', 'Platos bien presentados y servicio atento.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (54, 20, '2026-03-16', 5, 5, 5, 4, 'Plan perfecto', 'Nos encantó la experiencia.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (55, 60, '2025-06-16', 4, 4, 4, 5, 'Cerveza artesana y tapas top', 'Gran variedad de grifos y platillos para acompañar.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (55, 91, '2025-12-04', 5, 5, 5, 5, 'Ambiente genial', 'Personal súper majo que te recomienda según tus gustos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (55, 21, '2026-04-28', 4, 4, 4, 4, 'Muy buen rollo', 'Ideal para ir con amigos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (56, 61, '2025-08-11', 5, 5, 5, 4, 'Trato exquisito', 'Cuidan al cliente como pocos sitios hoy en día.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (56, 92, '2025-11-16', 4, 5, 4, 4, 'Cocina muy refinada', 'Platos equilibrados y llenos de sabor.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (56, 22, '2026-01-27', 5, 5, 5, 4, 'De diez', 'Volveremos en nuestra próxima celebración.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (57, 62, '2025-07-13', 4, 4, 4, 4, 'Platillos muy originales', 'Buena propuesta para compartir.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (57, 93, '2025-10-06', 4, 4, 4, 4, 'Rico y bien presentado', 'Nos gustaron especialmente los entrantes.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (57, 23, '2026-03-21', 5, 5, 4, 5, 'Gran nivel', 'Todo delicioso.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (58, 63, '2025-06-24', 5, 5, 5, 4, 'Menú degustación brillante', 'Creatividad con mucho sentido y técnica depurada.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (58, 94, '2025-12-19', 5, 5, 5, 4, 'Inolvidable', 'Cada pase es una sorpresa agradable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (58, 24, '2026-04-15', 4, 5, 5, 3, 'Alta cocina de verdad', 'Experiencia muy recomendable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (59, 64, '2025-08-04', 4, 4, 4, 5, 'Producto de mercado fresco', 'Se nota la cercanía con el mercado en cada plato.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (59, 95, '2025-11-23', 4, 4, 4, 4, 'Muy sabroso', 'Cocina honesta y bien hecha.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (59, 25, '2026-02-01', 5, 5, 4, 5, 'Estupendo', 'Gran relación calidad-precio.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (60, 65, '2025-07-26', 3, 3, 3, 3, 'Aceptable', 'Dulces correctos y buen café.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (60, 96, '2025-10-13', 4, 4, 4, 4, 'Buen sitio para merendar', 'Tartas caseras muy ricas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (60, 26, '2026-03-27', 4, 0, 0, 0, 'Recomendable', 'Buena repostería tradicional.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (61, 66, '2025-06-13', 5, 5, 4, 5, 'Allioli casero de escándalo', 'Arroces y carnes a la brasa espectaculares.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (61, 97, '2025-12-07', 4, 4, 4, 4, 'Raciones muy generosas', 'Sales más que satisfecho.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (61, 27, '2026-04-03', 5, 5, 5, 4, 'De diez', 'Gran sitio para ir con apetito.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (62, 67, '2025-08-18', 5, 5, 5, 4, 'Brindis perfecto', 'Gran selección de cavas y platillos fríos y calientes.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (62, 98, '2025-11-04', 4, 4, 4, 4, 'Muy buen ambiente', 'Elegante pero sin rigideces.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (62, 28, '2026-01-16', 5, 5, 5, 5, 'Encantador', 'Volveremos sin duda.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (63, 68, '2025-07-09', 4, 4, 4, 4, 'Buena mano en los fogones', 'Guisos tradicionales con sabor profundo.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (63, 99, '2025-10-28', 4, 5, 4, 4, 'Muy rico', 'Platos bien servidos y atención cordial.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (63, 29, '2026-03-12', 4, 4, 4, 4, 'Recomendable', 'Cumple con nota.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (64, 69, '2025-06-26', 3, 3, 3, 3, 'Moderno y correcto', 'Local amplio y luminoso, platos aceptables.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (64, 100, '2025-12-24', 4, 4, 4, 3, 'Buen servicio', 'Atención rápida.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (64, 30, '2026-04-19', 3, 3, 4, 3, 'Bien para trabajar cerca', 'Menú ágil.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (65, 70, '2025-08-15', 5, 5, 5, 4, 'Gastronomía con mayúsculas', 'Técnica impecable y sabores limpios.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (65, 101, '2025-11-19', 5, 5, 5, 4, 'De lo mejor de Barcelona', 'Servicio de sala extraordinario.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (65, 31, '2026-02-05', 4, 5, 4, 4, 'Espectacular', 'Merece mucho la pena.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (66, 71, '2025-07-01', 4, 4, 4, 4, 'Encanto en la Ribera', 'Buena carta y terraza muy agradable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (66, 1, '2025-10-07', 5, 5, 4, 4, 'Gran descubrimiento', 'Platos muy sabrosos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (66, 32, '2026-03-24', 4, 4, 4, 4, 'Muy buen ambiente', 'Repetiremos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (67, 72, '2025-06-22', 5, 5, 5, 5, 'Tapas creativas de diez', 'Cada bocado es una explosión de sabor.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (67, 2, '2025-12-10', 4, 5, 4, 4, 'Muy recomendable', 'Buena calidad y precios justos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (67, 33, '2026-04-11', 5, 5, 4, 5, 'De mis favoritos', 'Siempre aciertan.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (68, 73, '2025-08-29', 4, 4, 4, 4, 'Brunch muy completo', 'Huevos benedictinos en su punto y buen café de especialidad.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (68, 3, '2025-11-13', 4, 4, 3, 4, 'Rico pero con cola', 'Conviene ir temprano los domingos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (68, 34, '2026-01-25', 5, 5, 5, 4, 'Estupendo', 'Tortitas esponjosas y zumos naturales.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (69, 74, '2025-07-15', 4, 4, 4, 5, 'Torradas espectaculares', 'Pan payés crujiente y embutidos de primera.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (69, 4, '2025-10-20', 4, 4, 4, 4, 'Cena informal perfecta', 'Muy buen trato y precios económicos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (69, 35, '2026-03-07', 4, 4, 5, 5, 'Gran relación calidad-precio', 'Todo muy rico.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (70, 75, '2025-06-10', 5, 5, 5, 4, 'Nivelazo en Passeig de Gràcia', 'Cocina refinada y un servicio de sala ejemplar.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (70, 5, '2025-12-28', 5, 5, 5, 4, 'Inolvidable', 'Platos bellísimos y llenos de sabor.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (70, 36, '2026-04-24', 4, 5, 5, 3, 'Muy elegante', 'Ideal para ocasiones especiales.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (71, 76, '2025-08-07', 5, 5, 5, 5, 'El mejor bacalao de la ciudad', 'Al pil-pil y a la llauna estaban sublimes.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (71, 6, '2025-11-25', 5, 5, 4, 4, 'Producto de diez', 'Se nota la tradición y el buen hacer.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (71, 37, '2026-02-13', 4, 5, 4, 4, 'Muy recomendable', 'Repetiremos pronto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (72, 77, '2025-07-20', 4, 4, 4, 5, 'Comida casera como la de antes', 'Platos de cuchara reconfortantes y trato familiar.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (72, 7, '2025-10-03', 4, 4, 4, 4, 'Muy buen menú', 'Todo recién hecho.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (72, 38, '2026-03-30', 4, 4, 5, 4, 'Encantadores', 'Gran sitio de barrio.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (73, 78, '2025-06-29', 4, 5, 4, 5, 'Street food con mucha calidad', 'Sabores intensos y recetas callejeras muy bien ejecutadas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (73, 8, '2025-12-02', 4, 4, 4, 4, 'Muy sabroso', 'Rápido y económico.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (73, 39, '2026-04-07', 5, 5, 4, 5, 'Me encantó', 'Repetiré seguro.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (74, 79, '2025-08-24', 3, 3, 3, 3, 'Correcto sin más', 'Bien situado pero sin nada memorable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (74, 9, '2025-11-10', 4, 4, 4, 4, 'Buena atención', 'Platos bien resueltos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (74, 40, '2026-01-31', 3, 0, 0, 0, 'Aceptable', 'Cumple para salir del paso.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (75, 80, '2025-07-07', 5, 5, 5, 5, 'Pasta fresca artesanal de diez', 'Carbonara auténtica sin nata y tiramisú espectacular.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (75, 10, '2025-10-17', 5, 5, 4, 4, 'Auténtica trattoria italiana', 'Masa de pizza fermentada 48 horas y súper ligera.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (75, 41, '2026-03-15', 4, 5, 4, 4, 'Delicioso', 'De los mejores italianos de Barcelona.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (76, 81, '2025-06-18', 5, 5, 4, 5, 'Vermutería con mucha solera', 'Banderillas, mejillones en escabeche y vermut casero top.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (76, 11, '2025-12-17', 4, 4, 4, 5, 'Planazo de sábado', 'Muy buen ambiente.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (76, 42, '2026-04-22', 4, 4, 4, 4, 'Clásico imprescindible', 'Siempre animado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (77, 82, '2025-08-02', 5, 5, 5, 4, 'Brasa impecable', 'Entraña y secreto ibérico en su punto justo.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (77, 12, '2025-11-29', 4, 5, 4, 4, 'Muy buena carne', 'Guarniciones caseras deliciosas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (77, 43, '2026-02-18', 5, 5, 4, 4, 'Repetiremos', 'Gran servicio.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (78, 83, '2025-07-27', 3, 3, 4, 3, 'Espacio amplio y tranquilo', 'Correcto para ir con niños.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (78, 13, '2025-10-24', 4, 4, 4, 4, 'Buena atención', 'Platos bien ejecutados.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (78, 44, '2026-03-04', 3, 3, 3, 3, 'Normalito', 'Cumple sin más.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (79, 84, '2025-06-21', 5, 5, 5, 4, 'Suquet de pescado memorable', 'Caldo intenso y pescado fresquísimo.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (79, 14, '2025-12-05', 5, 5, 4, 4, 'Cocina marinera de diez', 'Todo estaba exquisito.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (79, 45, '2026-04-13', 4, 5, 4, 4, 'Muy recomendable', 'Gran calidad.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (80, 85, '2025-08-13', 4, 4, 4, 4, 'Ideal antes del teatro', 'Servicio ágil y tapas muy ricas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (80, 15, '2025-11-01', 4, 4, 5, 4, 'Muy buen trato', 'Personal atento y rápido.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (80, 46, '2026-01-23', 4, 4, 4, 5, 'Buen precio', 'Volveremos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (81, 86, '2025-07-12', 5, 5, 5, 4, 'Cena romántica perfecta', 'Ambiente íntimo y platos muy cuidados.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (81, 16, '2025-10-31', 5, 5, 4, 4, 'Gran cocina', 'Todo en su punto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (81, 47, '2026-03-18', 4, 4, 5, 4, 'Servicio impecable', 'Muy recomendable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (82, 87, '2025-06-15', 4, 4, 4, 4, 'Dulces artesanales top', 'Milhojas crujiente recién montado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (82, 17, '2025-12-21', 5, 5, 5, 5, 'Espectacular', 'El mejor pastel de queso de la zona.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (82, 48, '2026-04-26', 4, 4, 4, 4, 'Muy rico', 'Buen café.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (83, 88, '2025-08-20', 4, 4, 4, 4, 'Buena experiencia en BCN', 'Platos mediterráneos frescos y ligeros.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (83, 18, '2025-11-07', 4, 4, 4, 4, 'Agradable', 'Servicio cordial.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (83, 49, '2026-02-25', 5, 5, 4, 5, 'Genial', 'Nos encantó.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (84, 89, '2025-07-04', 4, 4, 4, 5, 'Joyita en el Carmel', 'Trato cercano y comida casera abundante.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (84, 19, '2025-10-14', 4, 4, 4, 4, 'Muy bien', 'Buen precio.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (84, 50, '2026-03-09', 4, 5, 4, 5, 'Recomendable', 'Todo muy sabroso.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (85, 90, '2025-06-25', 5, 5, 5, 4, 'Tabla de quesos espectacular', 'Afinación perfecta y maridaje muy bien pensado.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (85, 20, '2025-12-12', 5, 5, 4, 4, 'Para amantes del queso', 'Gran conocimiento del producto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (85, 51, '2026-04-05', 4, 5, 4, 4, 'Muy original', 'Repetiremos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (86, 91, '2025-08-09', 3, 3, 3, 2, 'Mucho turista pero pasable', 'Cerca de Sagrada Família; platos correctos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (86, 21, '2025-11-20', 3, 4, 3, 3, 'Aceptable', 'Buena atención.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (86, 52, '2026-01-14', 4, 4, 4, 3, 'Mejor de lo esperado', 'Tapas bien hechas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (87, 92, '2025-07-18', 5, 5, 5, 5, 'Albóndigas con sepia de diez', 'Salsa para mojar una barra entera de pan.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (87, 22, '2025-10-26', 4, 4, 4, 5, 'Cocina casera top', 'Muy recomendable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (87, 53, '2026-03-25', 5, 5, 5, 4, 'De primera', 'Todo delicioso.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (88, 93, '2025-06-19', 5, 5, 5, 4, 'Elegante y acogedor', 'Servicio muy atento y cocina clásica impecable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (88, 23, '2025-12-08', 4, 5, 4, 4, 'Gran nivel', 'Platos muy bien ejecutados.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (88, 54, '2026-04-17', 5, 5, 5, 4, 'Excelente', 'Volveremos sin duda.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (89, 94, '2025-08-26', 5, 5, 4, 5, 'Tacos auténticos mexicanos', 'Tortillas de maíz nixtamalizado hechas al momento.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (89, 24, '2025-11-15', 4, 5, 4, 4, 'Salsas picantes de verdad', 'Cochinita pibil espectacular.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (89, 55, '2026-02-02', 5, 5, 5, 5, 'Brutal', 'De los mejores mexicanos de la ciudad.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (90, 95, '2025-07-06', 5, 5, 5, 5, 'Fonda catalana con alma', 'Guisos tradicionales a precios súper honestos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (90, 25, '2025-10-09', 4, 4, 4, 5, 'Un clásico', 'Siempre lleno de gente local.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (90, 56, '2026-03-13', 5, 5, 5, 5, 'Imprescindible', 'Trato familiar y comida de diez.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (91, 96, '2025-06-14', 5, 5, 5, 4, 'Marisco vivo de calidad', 'Gamba roja de la costa espectacular.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (91, 26, '2025-12-23', 4, 5, 4, 4, 'Muy fresco', 'Gran servicio.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (91, 57, '2026-04-29', 5, 5, 4, 4, 'Delicioso', 'Producto inmejorable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (92, 97, '2025-08-17', 4, 4, 4, 4, 'Crema catalana perfecta', 'Postres tradicionales muy bien hechos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (92, 27, '2025-11-06', 4, 4, 4, 4, 'Buen menú', 'Todo muy correcto.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (92, 58, '2026-01-28', 4, 0, 0, 0, 'Recomendable', 'Buena relación calidad-precio.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (93, 98, '2025-07-23', 5, 5, 5, 5, 'Trinxat de la Cerdanya de diez', 'Crujiente por fuera y meloso por dentro.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (93, 28, '2025-10-15', 5, 5, 4, 4, 'Cocina de montaña top', 'Carnes y setas de temporada increíbles.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (93, 59, '2026-03-20', 4, 5, 4, 4, 'Muy sabroso', 'Repetiremos seguro.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (94, 99, '2025-06-28', 4, 4, 4, 4, 'Buen sitio cerca del estadio', 'Ideal para comer antes del partido.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (94, 29, '2025-12-16', 4, 4, 4, 4, 'Rápido y rico', 'Buen ambiente.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (94, 60, '2026-04-01', 3, 3, 3, 4, 'Correcto', 'Cumple bien.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (95, 100, '2025-08-05', 5, 5, 5, 5, 'Pica-pica variado y delicioso', 'Ideal para probar muchas cosas distintas en grupo.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (95, 30, '2025-11-18', 4, 4, 4, 4, 'Muy buen rollo', 'Trato cercano y platos abundantes.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (95, 61, '2026-02-10', 5, 5, 5, 4, 'De diez', 'Todo riquísimo.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (96, 101, '2025-07-11', 5, 5, 5, 4, 'Técnica y producto excepcionales', 'Cada detalle está pensado al milímetro.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (96, 31, '2025-10-02', 5, 5, 5, 4, 'Sobresaliente', 'Experiencia gastronómica de primer nivel.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (96, 62, '2026-03-06', 4, 5, 5, 3, 'Magnífico', 'Servicio impecable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (97, 1, '2025-06-17', 4, 4, 4, 4, 'Buena cocina de mercado', 'Platos equilibrados y producto fresco.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (97, 32, '2025-12-14', 4, 4, 4, 4, 'Muy agradable', 'Local acogedor.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (97, 63, '2026-04-23', 5, 5, 4, 5, 'Gran acierto', 'Volveremos.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (98, 2, '2025-08-28', 5, 5, 5, 4, 'Arroces y fideuás top', 'Sabor a mar auténtico.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (98, 33, '2025-11-12', 4, 5, 4, 4, 'Muy bueno', 'Atención rápida y cordial.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (98, 64, '2026-02-15', 4, 4, 4, 4, 'Recomendable', 'Buen sitio.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (99, 3, '2025-07-19', 2, 2, 2, 2, 'Un poco caro para lo que es', 'Platos correctos pero raciones escasas.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (99, 34, '2025-10-27', 3, 3, 3, 2, 'Pasable', 'Sin grandes alardes.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (99, 65, '2026-03-31', 3, 3, 4, 3, 'Buen trato', 'La comida es mejorable.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (100, 4, '2025-06-30', 5, 5, 5, 5, 'Broche de oro gastronómico', 'Cocina catalana contemporánea de altísimo nivel.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (100, 35, '2025-12-29', 5, 5, 5, 4, 'Inolvidable', 'Un cierre de año espectacular en este restaurante.');
INSERT INTO resenyas (fk_restaurante, fk_cliente, fecha_resenya, puntuacion_global, puntuacion_comida, puntuacion_servicio, puntuacion_calidad_precio, titulo_resenya, texto_resenya) VALUES (100, 66, '2026-04-30', 5, 5, 5, 5, 'De diez en todo', 'Producto, técnica y sala impecables.');