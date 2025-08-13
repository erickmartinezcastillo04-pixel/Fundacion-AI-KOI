package com.fundacionaikoi.model;

import java.time.LocalDateTime;

public class DonacionEspecie {
    private int id;
    private String nombre;
    private String correo;
    private String especie;
    private String descripcion;
    private LocalDateTime fecha;

    public DonacionEspecie() {}

    public DonacionEspecie(String nombre, String correo, String especie, String descripcion) {
        this.nombre = nombre;
        this.correo = correo;
        this.especie = especie;
        this.descripcion = descripcion;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getCorreo() { return correo; }
    public void setCorreo(String correo) { this.correo = correo; }

    public String getEspecie() { return especie; }
    public void setEspecie(String especie) { this.especie = especie; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public LocalDateTime getFecha() { return fecha; }
    public void setFecha(LocalDateTime fecha) { this.fecha = fecha; }
}
