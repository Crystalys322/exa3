package Modelo;

public class Usuario {
    private int id;
    private String usuario;
    private String clave;
    private String nombres;
    private String rol;
    private boolean activo;

    public Usuario() {
    }

    public Usuario(int id, String usuario, String clave, String nombres, String rol, boolean activo) {
        this.id = id;
        this.usuario = usuario;
        this.clave = clave;
        this.nombres = nombres;
        this.rol = rol;
        this.activo = activo;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsuario() {
        return usuario;
    }

    public void setUsuario(String usuario) {
        this.usuario = usuario;
    }

    public String getClave() {
        return clave;
    }

    public void setClave(String clave) {
        this.clave = clave;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getRol() {
        return rol;
    }

    public void setRol(String rol) {
        this.rol = rol;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }
}
