package com.fundacionaikoi.model;

import java.util.Date;

public class Publicacion {

    private String titulo;
    private String contenido;
    private String imagenUrl;
    private Date fechaPublicacion;

    // Constructor sin argumentos
    public Publicacion() {
    }

    // Constructor con argumentos
    public Publicacion(String titulo, String contenido, String imagenUrl, Date fechaPublicacion) {
        this.titulo = titulo;
        this.contenido = contenido;
        this.imagenUrl = imagenUrl;
        this.fechaPublicacion = fechaPublicacion;
    }

    // Getters y Setters
    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getContenido() {
        return contenido;
    }

    public void setContenido(String contenido) {
        this.contenido = contenido;
    }

    public String getImagenUrl() {
        return imagenUrl;
    }

    public void setImagenUrl(String imagenUrl) {
        this.imagenUrl = imagenUrl;
    }

    public Date getFechaPublicacion() {
        return fechaPublicacion;
    }

    public void setFechaPublicacion(Date fechaPublicacion) {
        this.fechaPublicacion = fechaPublicacion;
    }
}