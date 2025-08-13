package com.fundacionaikoi.model;

public class Alianza {

    private String nombre;
    private String logoUrl;
    private String sitioWebUrl;

    // Constructor sin argumentos (Java Bean) para compatibilidad.
    public Alianza() {
    }

    // Constructor con argumentos para facilitar la creación de objetos.
    public Alianza(String nombre, String logoUrl, String sitioWebUrl) {
        this.nombre = nombre;
        this.logoUrl = logoUrl;
        this.sitioWebUrl = sitioWebUrl;
    }

    // Getters y Setters
    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getLogoUrl() {
        return logoUrl;
    }

    public void setLogoUrl(String logoUrl) {
        this.logoUrl = logoUrl;
    }

    public String getSitioWebUrl() {
        return sitioWebUrl;
    }

    public void setSitioWebUrl(String sitioWebUrl) {
        this.sitioWebUrl = sitioWebUrl;
    }
}