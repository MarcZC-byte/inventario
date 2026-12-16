-- ============================================================
-- BASE DE DATOS: INVENTARIO 2026
-- 15 tablas, una por archivo de origen.
-- Motor: InnoDB
-- Codificación: utf8mb4
-- ============================================================

CREATE DATABASE IF NOT EXISTS `inventario`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `inventario`;

-- ============================================================
-- 1. IMAGEN PERSONAL
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_imagen_personal_2026` (
                                                          `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                          `hoja_origen` VARCHAR(120) NOT NULL,
    `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `readme_especialidad` VARCHAR(255) NULL,
    `readme_responsable` VARCHAR(255) NULL,
    `readme_tipo` VARCHAR(255) NULL,
    `readme_concepto_general` TEXT NULL,
    `readme_introducido` VARCHAR(100) NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 2. FILOSOFÍA
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_filosofia_2026_27` (
                                                       `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                       `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 3. EMPRÉN
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_empren_2026` (
                                                 `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                 `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 4. BIOLOGÍA Y GEOLOGÍA
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_biologia_geologia_2026` (
                                                            `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                            `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 5. CULTURA CLÁSICA
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_cultura_clasica_2026` (
                                                          `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                          `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 6. ECONOMÍA
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_economia_2026` (
                                                   `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                   `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 7. FOL
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_fol_2026` (
                                              `id` INT AUTO_INCREMENT PRIMARY KEY,
                                              `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 8. FRANCÉS
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_frances_2026` (
                                                  `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                  `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 9. FÍSICA Y QUÍMICA (FYQ)
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_fyq_2026` (
                                              `id` INT AUTO_INCREMENT PRIMARY KEY,
                                              `hoja_origen` VARCHAR(120) NOT NULL,
    `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 10. MATEMÁTICAS
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_matematicas_2026` (
                                                      `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                      `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `columna_extra_8` TEXT NULL,
    `columna_extra_9` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 11. ORIENTACIÓN
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_orientacion_2026` (
                                                      `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                      `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 12. DIBUJO
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_dibujo_2026` (
                                                 `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                 `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 13. INFORMÁTICA
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_informatica_2026` (
                                                      `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                      `hoja_origen` VARCHAR(120) NOT NULL,
    `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 14. INGLÉS
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_ingles_2026` (
                                                 `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                 `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


-- ============================================================
-- 15. PLANTILLA
-- ============================================================

CREATE TABLE IF NOT EXISTS `inv_plantilla_xxx_2026` (
                                                        `id` INT AUTO_INCREMENT PRIMARY KEY,
                                                        `hoja_origen` VARCHAR(120) NOT NULL,
    `ref_fila` VARCHAR(255) NULL,
    `departamento` VARCHAR(255) NULL,
    `descripcion` TEXT NULL,
    `unidades` VARCHAR(120) NULL,
    `ubicacion` VARCHAR(255) NULL,
    `procedencia` VARCHAR(255) NULL,
    `num_serie_isbn` VARCHAR(255) NULL,
    `observaciones` TEXT NULL,
    `archivo_origen` VARCHAR(255) NOT NULL
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================
-- FIN DEL ESQUEMA
-- ============================================================