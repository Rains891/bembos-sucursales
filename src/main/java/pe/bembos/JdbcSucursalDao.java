package pe.bembos;

import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import org.h2.tools.RunScript;

public class JdbcSucursalDao implements SucursalDao {
    private final String url;

    public JdbcSucursalDao(String url) { this.url = url; }

    private Connection conectar() throws SQLException {
        return DriverManager.getConnection(url, "sa", "");
    }

    public void inicializar() throws Exception {
        Class.forName("org.h2.Driver");
        try (InputStream sql = getClass().getResourceAsStream("/sucursales.sql");
             Connection cn = conectar()) {
            if (sql == null) throw new IllegalStateException("Falta sucursales.sql");
            RunScript.execute(cn, new InputStreamReader(sql, StandardCharsets.UTF_8));
        }
    }

    @Override
    public void registrar(Sucursal s) throws SQLException {
        String sql = """
            INSERT INTO sucursal (nombre, region, provincia, distrito,
                                  direccion, gerente, dni, abierta)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            """;
        try (Connection cn = conectar(); PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, s.nombre());
            ps.setString(2, s.region());
            ps.setString(3, s.provincia());
            ps.setString(4, s.distrito());
            ps.setString(5, s.direccion());
            ps.setString(6, s.gerente());
            ps.setString(7, s.dni());
            ps.setBoolean(8, s.abierta());
            ps.executeUpdate();
        }
    }

    @Override
    public List<Sucursal> listar() throws SQLException {
        String sql = """
            SELECT id, nombre, region, provincia, distrito, direccion,
                   fecha_registro, gerente, dni, abierta FROM sucursal ORDER BY id DESC
            """;
        List<Sucursal> sucursales = new ArrayList<>();
        try (Connection cn = conectar(); PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                sucursales.add(new Sucursal(rs.getLong("id"), rs.getString("nombre"),
                    rs.getString("region"), rs.getString("provincia"), rs.getString("distrito"),
                    rs.getString("direccion"), rs.getObject("fecha_registro", LocalDate.class),
                    rs.getString("gerente"), rs.getString("dni"), rs.getBoolean("abierta")));
            }
        }
        return sucursales;
    }
}
