package es.salvadorgadea.inventario.controller;

import es.salvadorgadea.inventario.service.InventarioService;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.web.bind.annotation.*;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.Map;

@RestController
@RequestMapping("/api/inventario")
@CrossOrigin(origins = "*")
public class InventarioController {
    private final InventarioService service;

    public InventarioController(InventarioService service) {
        this.service = service;
    }

    @GetMapping
    public Map<String, Object> buscar(
            @RequestParam(defaultValue = "") String q,
            @RequestParam(defaultValue = "") String departamento,
            @RequestParam(defaultValue = "") String procedencia,
            @RequestParam(defaultValue = "") String ubicacion,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "25") int size) {
        return service.buscar(q, departamento, procedencia, ubicacion, page, size);
    }

    @GetMapping("/filtros")
    public Map<String, Object> filtros() {
        return service.obtenerFiltros();
    }

    @GetMapping("/estadisticas")
    public Map<String, Object> estadisticas() {
        return service.obtenerEstadisticas();
    }

    @GetMapping("/exportar")
    public void exportar(
            @RequestParam(defaultValue = "") String q,
            @RequestParam(defaultValue = "") String departamento,
            @RequestParam(defaultValue = "") String procedencia,
            @RequestParam(defaultValue = "") String ubicacion,
            HttpServletResponse response) throws IOException {
        response.setContentType("text/csv; charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=inventario.csv");
        response.getOutputStream().write(new byte[]{(byte)0xEF, (byte)0xBB, (byte)0xBF});
        response.getOutputStream().write(service.exportarCsv(q, departamento, procedencia, ubicacion)
                .getBytes(StandardCharsets.UTF_8));
    }
}
