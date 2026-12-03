package pe.bembos;

import java.sql.SQLException;
import java.util.List;

public interface SucursalDao {
    void registrar(Sucursal sucursal) throws SQLException;
    List<Sucursal> listar() throws SQLException;
}
