package es.salvadorgadea.inventario.service;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

import java.util.*;

@Service
public class InventarioService {
    private final JdbcTemplate jdbc;

    /*
     * Tablas exactas del esquema facilitado. Se mantienen separadas en MySQL,
     * pero la aplicación las consulta como un único inventario mediante UNION ALL.
     * Los nombres son constantes controladas por la aplicación (nunca vienen del usuario).
     */

    private static final List<String> TABLAS = List.of(
            "inv_imagen_personal_2026",
            "inv_filosofia_2026_27",
            "inv_empren_2026",
            "inv_biologia_geologia_2026",
            "inv_cultura_clasica_2026",
            "inv_economia_2026",
            "inv_fol_2026",
            "inv_frances_2026",
            "inv_fyq_2026",
            "inv_matematicas_2026",
            "inv_orientacion_2026",
            "inv_dibujo_2026",
            "inv_informatica_2026",
            "inv_ingles_2026",
            "inv_plantilla_xxx_2026"
    );

    public InventarioService(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }


    private static final String COLLATION = "utf8mb4_0900_ai_ci";

    private String textoSql(String columna) {
        return "CONVERT(CAST(" + columna + " AS CHAR) USING utf8mb4) COLLATE "
                + COLLATION;
    }

    private String textoNuloSql() {
        return "CAST(NULL AS CHAR CHARACTER SET utf8mb4) COLLATE " + COLLATION;
    }



    private String unionSql() {
        List<String> selects = new ArrayList<>();

        for (String tabla : TABLAS) {

            boolean tieneHoja = tabla.equals(TABLAS.get(0))
                    || tabla.equals(TABLAS.get(8))
                    || tabla.equals(TABLAS.get(12))
                    || tabla.equals(TABLAS.get(14));

            boolean tieneExtras = tabla.equals(TABLAS.get(9));

            String hoja = tieneHoja
                    ? textoSql("hoja_origen")
                    : textoNuloSql();

            String extra8 = tieneExtras
                    ? textoSql("columna_extra_8")
                    : textoNuloSql();

            String extra9 = tieneExtras
                    ? textoSql("columna_extra_9")
                    : textoNuloSql();

            String select = "SELECT "
                    + "id, "
                    + hoja + " AS hoja_origen, "
                    + textoSql("ref_fila") + " AS ref_fila, "
                    + textoSql("departamento") + " AS departamento, "
                    + textoSql("descripcion") + " AS descripcion, "
                    + "unidades, "
                    + textoSql("ubicacion") + " AS ubicacion, "
                    + textoSql("procedencia") + " AS procedencia, "
                    + textoSql("num_serie_isbn") + " AS num_serie_isbn, "
                    + textoSql("observaciones") + " AS observaciones, "
                    + extra8 + " AS columna_extra_8, "
                    + extra9 + " AS columna_extra_9, "
                    + textoSql("archivo_origen") + " AS archivo_origen, "
                    + "CONVERT('" + tabla + "' USING utf8mb4) COLLATE "
                    + COLLATION + " AS tabla_origen "
                    + "FROM " + tabla;

            selects.add(select);
        }

        return String.join(" UNION ALL ", selects);
    }


    private static class Filtro {
        final String sql;
        final List<Object> args;
        Filtro(String sql, List<Object> args) { this.sql = sql; this.args = args; }
    }

    private Filtro construirFiltro(String q, String departamento, String procedencia, String ubicacion) {
        StringBuilder where = new StringBuilder(" WHERE 1=1 ");
        List<Object> args = new ArrayList<>();
        if (q != null && !q.isBlank()) {
            where.append(" AND (LOWER(COALESCE(descripcion,'')) LIKE ? OR LOWER(COALESCE(num_serie_isbn,'')) LIKE ?")
                 .append(" OR LOWER(COALESCE(observaciones,'')) LIKE ? OR LOWER(COALESCE(departamento,'')) LIKE ?")
                 .append(" OR LOWER(COALESCE(archivo_origen,'')) LIKE ?) ");
            String like = "%" + q.trim().toLowerCase(Locale.ROOT) + "%";
            for (int i = 0; i < 5; i++) args.add(like);
        }
        if (departamento != null && !departamento.isBlank()) {
            where.append(" AND departamento = ? ");
            args.add(departamento);
        }
        if (procedencia != null && !procedencia.isBlank()) {
            where.append(" AND procedencia = ? ");
            args.add(procedencia);
        }
        if (ubicacion != null && !ubicacion.isBlank()) {
            where.append(" AND ubicacion = ? ");
            args.add(ubicacion);
        }
        return new Filtro(where.toString(), args);
    }

    public Map<String, Object> buscar(String q, String departamento, String procedencia,
                                      String ubicacion, int page, int size) {
        int pagina = Math.max(0, page);
        int tamano = Math.min(100, Math.max(1, size));
        String base = "SELECT * FROM (" + unionSql() + ") inventario ";
        Filtro f = construirFiltro(q, departamento, procedencia, ubicacion);
        Long total = jdbc.queryForObject("SELECT COUNT(*) FROM (" + unionSql() + ") inventario " + f.sql,
                Long.class, f.args.toArray());
        List<Object> args = new ArrayList<>(f.args);
        args.add(tamano);
        args.add(pagina * tamano);
        List<Map<String, Object>> resultados = jdbc.queryForList(base + f.sql +
                " ORDER BY departamento, descripcion LIMIT ? OFFSET ?", args.toArray());
        Map<String, Object> respuesta = new LinkedHashMap<>();
        respuesta.put("contenido", resultados);
        respuesta.put("pagina", pagina);
        respuesta.put("tamano", tamano);
        respuesta.put("total", total == null ? 0 : total);
        respuesta.put("totalPaginas", total == null ? 0 : (int)Math.ceil(total / (double)tamano));
        return respuesta;
    }

    public Map<String, Object> obtenerFiltros() {
        String base = "SELECT * FROM (" + unionSql() + ") inventario ";
        Map<String, Object> datos = new LinkedHashMap<>();
        datos.put("departamentos", jdbc.queryForList("SELECT DISTINCT departamento AS valor FROM (" +
                unionSql() + ") x WHERE departamento IS NOT NULL AND TRIM(departamento) <> '' ORDER BY valor"));
        datos.put("procedencias", jdbc.queryForList("SELECT DISTINCT procedencia AS valor FROM (" +
                unionSql() + ") x WHERE procedencia IS NOT NULL AND TRIM(procedencia) <> '' ORDER BY valor"));
        datos.put("ubicaciones", jdbc.queryForList("SELECT DISTINCT ubicacion AS valor FROM (" +
                unionSql() + ") x WHERE ubicacion IS NOT NULL AND TRIM(ubicacion) <> '' ORDER BY valor"));
        return datos;
    }

    public Map<String, Object> obtenerEstadisticas() {
        String u = "(" + unionSql() + ") x ";
        Map<String, Object> datos = new LinkedHashMap<>();
        datos.put("totalRegistros", jdbc.queryForObject("SELECT COUNT(*) FROM " + u, Long.class));
        datos.put("porDepartamento", jdbc.queryForList("SELECT COALESCE(departamento,'Sin departamento') AS etiqueta, COUNT(*) AS cantidad FROM " +
                u + " GROUP BY departamento ORDER BY cantidad DESC"));
        datos.put("porProcedencia", jdbc.queryForList("SELECT COALESCE(procedencia,'Sin procedencia') AS etiqueta, COUNT(*) AS cantidad FROM " +
                u + " GROUP BY procedencia ORDER BY cantidad DESC"));
        return datos;
    }

    public String exportarCsv(String q, String departamento, String procedencia, String ubicacion) {
        Filtro f = construirFiltro(q, departamento, procedencia, ubicacion);
        List<Map<String, Object>> filas = jdbc.queryForList("SELECT * FROM (" + unionSql() + ") inventario " +
                f.sql + " ORDER BY departamento, descripcion", f.args.toArray());
        StringBuilder csv = new StringBuilder();
        csv.append("ID;Departamento;Descripción;Unidades;Ubicación;Procedencia;Nº serie/ISBN;Observaciones;Archivo origen;Hoja;Fila;Tabla\r\n");
        for (Map<String, Object> fila : filas) {
            Object[] valores = {fila.get("id"), fila.get("departamento"), fila.get("descripcion"),
                    fila.get("unidades"), fila.get("ubicacion"), fila.get("procedencia"),
                    fila.get("num_serie_isbn"), fila.get("observaciones"), fila.get("archivo_origen"),
                    fila.get("hoja_origen"), fila.get("ref_fila"), fila.get("tabla_origen")};
            for (int i = 0; i < valores.length; i++) {
                if (i > 0) csv.append(';');
                String valor = valores[i] == null ? "" : valores[i].toString();
                csv.append('"').append(valor.replace("\"", "\"\"")).append('"');

            }
            csv.append("\r\n");
        }
        return csv.toString();
    }
}
