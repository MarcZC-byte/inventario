USE `inventario`;

-- ============================================================
-- 1. IMAGEN PERSONAL
-- ============================================================

INSERT INTO `inv_imagen_personal_2026`
(`hoja_origen`, `ref_fila`, `departamento`, `descripcion`, `unidades`,
 `ubicacion`, `procedencia`, `num_serie_isbn`, `observaciones`,
 `readme_especialidad`, `readme_responsable`, `readme_tipo`,
 `readme_concepto_general`, `readme_introducido`, `archivo_origen`)
VALUES
    ('Inventario', 'IP-001', 'Imagen Personal', 'Secador profesional de cabello', '5',
     'Aula 101', 'Compra', 'SEC-2026-001', 'Buen estado',
     'Peluquería', 'María López', 'Equipamiento', 'Material de peluquería', 'Sí',
     'Inventario_Imagen_Personal.xlsx'),
    ('Inventario', 'IP-002', 'Imagen Personal', 'Lavacabezas profesional', '2',
     'Aula 102', 'Donación', 'LAV-2026-002', 'Revisar grifería',
     'Estética', 'María López', 'Mobiliario', 'Equipamiento de aula', 'Sí',
     'Inventario_Imagen_Personal.xlsx');


-- ============================================================
-- 2. FILOSOFÍA
-- ============================================================

INSERT INTO `inv_filosofia_2026_27`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('FIL-001', 'Filosofía', 'Historia de la filosofía occidental', '10',
     'Departamento de Filosofía', 'Compra', '978-84-0001-001',
     'Buen estado', 'Inventario_Filosofia.ods'),
    ('FIL-002', 'Filosofía', 'Diccionario de filosofía', '5',
     'Biblioteca', 'Compra', '978-84-0001-002',
     'Consultar disponibilidad', 'Inventario_Filosofia.ods');


-- ============================================================
-- 3. EMPRÉN
-- ============================================================

INSERT INTO `inv_empren_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('EMP-001', 'Emprén', 'Ordenador portátil para proyectos', '4',
     'Aula Emprén', 'Compra', 'LEN-EMP-001',
     'Funcionamiento correcto', 'Inventario_Empren.ods'),
    ('EMP-002', 'Emprén', 'Pizarra blanca magnética', '2',
     'Aula Emprén', 'Compra', 'PIZ-EMP-002',
     'Buen estado', 'Inventario_Empren.ods');


-- ============================================================
-- 4. BIOLOGÍA Y GEOLOGÍA
-- ============================================================

INSERT INTO `inv_biologia_geologia_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('BIO-001', 'Biología y Geología', 'Microscopio óptico', '12',
     'Laboratorio de Biología', 'Compra', 'MIC-BIO-001',
     'Buen estado', 'Inventario_Biologia.xlsx'),
    ('BIO-002', 'Biología y Geología', 'Modelo anatómico del cuerpo humano', '2',
     'Laboratorio de Biología', 'Donación', 'ANA-BIO-002',
     'Completo', 'Inventario_Biologia.xlsx');


-- ============================================================
-- 5. CULTURA CLÁSICA
-- ============================================================

INSERT INTO `inv_cultura_clasica_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('CC-001', 'Cultura Clásica', 'Diccionario de latín', '15',
     'Departamento de Cultura Clásica', 'Compra', '978-84-0002-001',
     'Buen estado', 'Inventario_Cultura_Clasica.ods'),
    ('CC-002', 'Cultura Clásica', 'Atlas histórico del mundo antiguo', '8',
     'Biblioteca', 'Compra', '978-84-0002-002',
     'Buen estado', 'Inventario_Cultura_Clasica.ods');


-- ============================================================
-- 6. ECONOMÍA
-- ============================================================

INSERT INTO `inv_economia_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('ECO-001', 'Economía', 'Calculadora financiera', '10',
     'Aula de Economía', 'Compra', 'CAL-ECO-001',
     'Buen estado', 'Inventario_Economia.ods'),
    ('ECO-002', 'Economía', 'Ordenador de sobremesa', '6',
     'Aula de Informática', 'Compra', 'PC-ECO-002',
     'Revisar uno de los equipos', 'Inventario_Economia.ods');


-- ============================================================
-- 7. FOL
-- ============================================================

INSERT INTO `inv_fol_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('FOL-001', 'FOL', 'Manual de orientación laboral', '20',
     'Departamento de FOL', 'Compra', '978-84-0003-001',
     'Buen estado', 'Inventario_FOL.ods'),
    ('FOL-002', 'FOL', 'Proyector multimedia', '2',
     'Aula FOL', 'Compra', 'PRO-FOL-002',
     'Uno necesita revisión', 'Inventario_FOL.ods');


-- ============================================================
-- 8. FRANCÉS
-- ============================================================

INSERT INTO `inv_frances_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('FRA-001', 'Francés', 'Diccionario francés-español', '12',
     'Departamento de Francés', 'Compra', '978-84-0004-001',
     'Buen estado', 'Inventario_Frances.xlsx'),
    ('FRA-002', 'Francés', 'Altavoces para aula', '4',
     'Aula de Francés', 'Compra', 'ALT-FRA-002',
     'Buen estado', 'Inventario_Frances.xlsx');


-- ============================================================
-- 9. FÍSICA Y QUÍMICA
-- ============================================================

INSERT INTO `inv_fyq_2026`
(`hoja_origen`, `ref_fila`, `departamento`, `descripcion`, `unidades`,
 `ubicacion`, `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('Material', 'FYQ-001', 'Física y Química', 'Balanza de precisión', '5',
     'Laboratorio de Física y Química', 'Compra', 'BAL-FYQ-001',
     'Buen estado', 'Inventario_FyQ.ods'),
    ('Material', 'FYQ-002', 'Física y Química', 'Juego de probetas graduadas', '20',
     'Laboratorio de Química', 'Compra', 'PRO-FYQ-002',
     'Completo', 'Inventario_FyQ.ods');


-- ============================================================
-- 10. MATEMÁTICAS
-- ============================================================

INSERT INTO `inv_matematicas_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`,
 `columna_extra_8`, `columna_extra_9`, `archivo_origen`)
VALUES
    ('MAT-001', 'Matemáticas', 'Calculadora científica', '25',
     'Departamento de Matemáticas', 'Compra', 'CAL-MAT-001',
     'Buen estado', 'Casio', 'Modelo FX-82', 'Inventario_Matematicas.xlsx'),
    ('MAT-002', 'Matemáticas', 'Pizarra digital interactiva', '2',
     'Aula de Matemáticas', 'Compra', 'PDI-MAT-002',
     'Instalada', 'Promethean', 'Modelo ActivPanel', 'Inventario_Matematicas.xlsx');


-- ============================================================
-- 11. ORIENTACIÓN
-- ============================================================

INSERT INTO `inv_orientacion_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('ORI-001', 'Orientación', 'Test de evaluación psicopedagógica', '5',
     'Departamento de Orientación', 'Compra', 'TEST-ORI-001',
     'Material completo', 'Inventario_Orientacion.ods'),
    ('ORI-002', 'Orientación', 'Ordenador portátil', '2',
     'Despacho de Orientación', 'Compra', 'PC-ORI-002',
     'Buen estado', 'Inventario_Orientacion.ods');


-- ============================================================
-- 12. DIBUJO
-- ============================================================

INSERT INTO `inv_dibujo_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('DIB-001', 'Dibujo', 'Caballetes de pintura', '15',
     'Aula de Dibujo', 'Compra', 'CAB-DIB-001',
     'Buen estado', 'Inventario_Dibujo.xlsx'),
    ('DIB-002', 'Dibujo', 'Tableta gráfica digital', '8',
     'Aula de Dibujo', 'Compra', 'TAB-DIB-002',
     'Funcionamiento correcto', 'Inventario_Dibujo.xlsx');


-- ============================================================
-- 13. INFORMÁTICA
-- ============================================================

INSERT INTO `inv_informatica_2026`
(`hoja_origen`, `ref_fila`, `departamento`, `descripcion`, `unidades`,
 `ubicacion`, `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('Equipos', 'INF-001', 'Informática', 'Ordenador de sobremesa HP', '20',
     'Aula de Informática 1', 'Compra', 'HP-INF-001',
     'Buen estado', 'Inventario_Informatica.ods'),
    ('Equipos', 'INF-002', 'Informática', 'Monitor LED de 24 pulgadas', '20',
     'Aula de Informática 1', 'Compra', 'MON-INF-002',
     'Buen estado', 'Inventario_Informatica.ods');


-- ============================================================
-- 14. INGLÉS
-- ============================================================

INSERT INTO `inv_ingles_2026`
(`ref_fila`, `departamento`, `descripcion`, `unidades`, `ubicacion`,
 `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('ING-001', 'Inglés', 'Diccionario Oxford Advanced Learner', '15',
     'Departamento de Inglés', 'Compra', '978-84-0005-001',
     'Buen estado', 'Inventario_Ingles.xlsx'),
    ('ING-002', 'Inglés', 'Auriculares con micrófono', '25',
     'Aula de Idiomas', 'Compra', 'AUR-ING-002',
     'Buen estado', 'Inventario_Ingles.xlsx');


-- ============================================================
-- 15. PLANTILLA
-- ============================================================

INSERT INTO `inv_plantilla_xxx_2026`
(`hoja_origen`, `ref_fila`, `departamento`, `descripcion`, `unidades`,
 `ubicacion`, `procedencia`, `num_serie_isbn`, `observaciones`, `archivo_origen`)
VALUES
    ('Inventario', 'XXX-001', 'Departamento de prueba',
     'Mesa de profesor', '3', 'Aula 001', 'Compra',
     'MES-XXX-001', 'Buen estado', 'Plantilla_Inventario.ods'),
    ('Inventario', 'XXX-002', 'Departamento de prueba',
     'Silla de oficina', '10', 'Aula 001', 'Compra',
     'SIL-XXX-002', 'Buen estado', 'Plantilla_Inventario.ods');


-- ============================================================
-- FIN DE LOS DATOS DE PRUEBA
-- ============================================================