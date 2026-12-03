package pe.bembos;

import java.io.IOException;
import java.nio.file.*;
import java.sql.SQLException;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(urlPatterns = "/sucursales", loadOnStartup = 1)
public class SucursalesServlet extends HttpServlet {
    private SucursalDao dao;

    @Override
    public void init() throws ServletException {
        try {
            Path datos = Path.of(System.getProperty("catalina.base"), "data", "bembos");
            Files.createDirectories(datos);
            JdbcSucursalDao jdbc = new JdbcSucursalDao("jdbc:h2:file:" + datos.resolve("sucursales"));
            jdbc.inicializar();
            dao = jdbc;
        } catch (Exception e) {
            throw new ServletException("No se pudo inicializar la base de sucursales.", e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        if ("nueva".equals(req.getParameter("accion"))) {
            formulario(req, res);
            return;
        }
        try {
            req.setAttribute("sucursales", dao.listar());
            req.getRequestDispatcher("/WEB-INF/lista.jsp").forward(req, res);
        } catch (SQLException e) {
            throw new ServletException("No se pudo consultar el listado.", e);
        }
    }

    private void formulario(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/formulario.jsp").forward(req, res);
    }

    private String campo(HttpServletRequest req, String clave, int maximo,
                         Map<String, String> errores) {
        String parametro = req.getParameter(clave);
        String valor = parametro == null ? "" : parametro.strip();
        if (valor.isEmpty()) errores.put(clave, "Completa este campo.");
        else if (valor.length() > maximo) errores.put(clave, "Máximo " + maximo + " caracteres.");
        return valor;
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        Map<String, String> errores = new LinkedHashMap<>();
        String nombre = campo(req, "nombre", 100, errores);
        String region = campo(req, "region", 80, errores);
        String provincia = campo(req, "provincia", 80, errores);
        String distrito = campo(req, "distrito", 80, errores);
        String direccion = campo(req, "direccion", 180, errores);
        String gerente = campo(req, "gerente", 100, errores);
        String dni = campo(req, "dni", 8, errores);
        if (!dni.isEmpty() && !dni.matches("[0-9]{8}")) {
            errores.put("dni", "Escribe los ocho dígitos del DNI.");
        }
        String estado = req.getParameter("estado");
        if (!"true".equals(estado) && !"false".equals(estado)) {
            errores.put("estado", "Selecciona Abierta o Cerrada.");
        }
        if (!errores.isEmpty()) {
            req.setAttribute("errores", errores);
            res.setStatus(400);
            formulario(req, res);
            return;
        }
        Sucursal nueva = new Sucursal(0, nombre, region, provincia, distrito, direccion,
                null, gerente, dni, Boolean.parseBoolean(estado));
        try {
            dao.registrar(nueva);
        } catch (SQLException e) {
            throw new ServletException("No se pudo registrar la sucursal.", e);
        }
        res.sendRedirect(res.encodeRedirectURL(req.getContextPath() + "/sucursales?guardada=1"));
    }
}
