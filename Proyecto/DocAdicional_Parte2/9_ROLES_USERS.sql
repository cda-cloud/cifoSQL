USE restaurantes;

-- ============================================================================
-- APARTADO 4: ROLES Y USUARIOS (SEGURIDAD Y CONTROL DE ACCESO)
-- ============================================================================

-- 1. Limpieza previa (por si se reejecuta el script)
DROP USER IF EXISTS 'admin_bcn'@'localhost';
DROP USER IF EXISTS 'usuario_bcn'@'localhost';
DROP ROLE IF EXISTS 'rol_administrador';
DROP ROLE IF EXISTS 'rol_usuario';

-- ============================================================================
-- 2. CREACIÓN DE ROLES Y ASIGNACIÓN DE PRIVILEGIOS
-- ============================================================================

-- ROL 1: rol_administrador
-- Objetivo : Control total sobre la base de datos 'restaurantes' (DDL, DML,
-- rutinas, triggers, eventos y vistas) para tareas de administración y mantenimiento.
CREATE ROLE 'rol_administrador';

GRANT ALL PRIVILEGES ON restaurantes.* TO 'rol_administrador';


-- ROL 2: rol_usuario
-- Objetivo : Acceso operativo restringido bajo el principio de mínimo privilegio.
-- Permite consultar toda la información pública y publicar/editar reseñas, pero
-- impide alterar la estructura de la BBDD o modificar datos maestros.
CREATE ROLE 'rol_usuario';

-- Permiso de lectura en toda la base de datos (tablas y vistas)
GRANT SELECT ON restaurantes.* TO 'rol_usuario';

-- Permiso para dar de alta nuevos clientes críticos y publicar/editar reseñas
GRANT INSERT, UPDATE ON restaurantes.clientes_criticos TO 'rol_usuario';
GRANT INSERT, UPDATE ON restaurantes.resenyas TO 'rol_usuario';

-- Permiso para ejecutar las funciones almacenadas (UDF) de consulta
GRANT EXECUTE ON FUNCTION restaurantes.fn_nota_real_resenya TO 'rol_usuario';
GRANT EXECUTE ON FUNCTION restaurantes.fn_clasificacion_restaurante TO 'rol_usuario';
GRANT EXECUTE ON FUNCTION restaurantes.fn_antiguedad_restaurante TO 'rol_usuario';
GRANT EXECUTE ON FUNCTION restaurantes.fn_resumen_cliente TO 'rol_usuario';


-- ============================================================================
-- 3. CREACIÓN DE USUARIOS Y ASIGNACIÓN DE ROLES
-- ============================================================================

-- USUARIO 1: Administrador del sistema
CREATE USER 'admin_bcn'@'localhost' IDENTIFIED BY 'AdminBcn_2026$';
GRANT 'rol_administrador' TO 'admin_bcn'@'localhost';
SET DEFAULT ROLE 'rol_administrador' TO 'admin_bcn'@'localhost';

-- USUARIO 2: Usuario estándar / aplicación cliente
CREATE USER 'usuario_bcn'@'localhost' IDENTIFIED BY 'UserBcn_2026$';
GRANT 'rol_usuario' TO 'usuario_bcn'@'localhost';
SET DEFAULT ROLE 'rol_usuario' TO 'usuario_bcn'@'localhost';

-- Aplicar cambios de privilegios en memoria
FLUSH PRIVILEGES;
