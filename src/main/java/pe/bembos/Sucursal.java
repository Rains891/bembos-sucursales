package pe.bembos;

import java.time.LocalDate;

public record Sucursal(long id, String nombre, String region, String provincia,
                       String distrito, String direccion, LocalDate fechaRegistro,
                       String gerente, String dni, boolean abierta) {
    // Los accesores JavaBeans exponen las propiedades a las vistas JSP.
    public long getId() { return id; }
    public String getNombre() { return nombre; }
    public String getRegion() { return region; }
    public String getProvincia() { return provincia; }
    public String getDistrito() { return distrito; }
    public String getDireccion() { return direccion; }
    public LocalDate getFechaRegistro() { return fechaRegistro; }
    public String getGerente() { return gerente; }
    public String getDni() { return dni; }
    public boolean isAbierta() { return abierta; }
}
