package com.fundacionaikoi.model;

import java.util.Date;


public class Donacion {
    private int id;
    private String nombreDonante;
    private String correoDonante;
    private String tipo;
    private double monto;
    private String descripcion;
    private String especieItem; // Nuevo campo para donación en especie
    private Date fecha;

    // Constructor vacío
    public Donacion() {}

    // Constructor con parámetros

    public Donacion(String nombreDonante, String correoDonante, String tipo, double monto, String descripcion, String especieItem) {
        this.nombreDonante = nombreDonante;
        this.correoDonante = correoDonante;
        this.tipo = tipo;
        this.monto = monto;
        this.descripcion = descripcion;
        this.especieItem = especieItem;
    }
    public String getEspecieItem() { return especieItem; }
    public void setEspecieItem(String especieItem) { this.especieItem = especieItem; }

    // Getters y setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getNombreDonante() { return nombreDonante; }
    public void setNombreDonante(String nombreDonante) { this.nombreDonante = nombreDonante; }

    public String getCorreoDonante() { return correoDonante; }
    public void setCorreoDonante(String correoDonante) { this.correoDonante = correoDonante; }

    public String getTipo() { return tipo; }
    public void setTipo(String tipo) { this.tipo = tipo; }

    public double getMonto() { return monto; }
    public void setMonto(double monto) { this.monto = monto; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public Date getFecha() { return fecha; }
    public void setFecha(Date fecha) { this.fecha = fecha; }
}
