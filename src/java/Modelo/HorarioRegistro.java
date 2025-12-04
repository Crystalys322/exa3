package Modelo;

import java.time.LocalDateTime;

public class HorarioRegistro {
    private int id;
    private int usuarioId;
    private LocalDateTime ingreso;
    private LocalDateTime salida;
    private String observacion;

    public HorarioRegistro() {
    }

    public HorarioRegistro(int id, int usuarioId, LocalDateTime ingreso, LocalDateTime salida, String observacion) {
        this.id = id;
        this.usuarioId = usuarioId;
        this.ingreso = ingreso;
        this.salida = salida;
        this.observacion = observacion;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUsuarioId() {
        return usuarioId;
    }

    public void setUsuarioId(int usuarioId) {
        this.usuarioId = usuarioId;
    }

    public LocalDateTime getIngreso() {
        return ingreso;
    }

    public void setIngreso(LocalDateTime ingreso) {
        this.ingreso = ingreso;
    }

    public LocalDateTime getSalida() {
        return salida;
    }

    public void setSalida(LocalDateTime salida) {
        this.salida = salida;
    }

    public String getObservacion() {
        return observacion;
    }

    public void setObservacion(String observacion) {
        this.observacion = observacion;
    }
}
