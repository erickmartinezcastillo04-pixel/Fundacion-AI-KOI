package com.fundacionaikoi.model;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

public class Evento {
    private int id;
    private String titulo;
    private String descripcion;
    private LocalDate fechaEvento;
    private LocalTime horaInicio;
    private LocalTime horaFin;
    private String ubicacion;
    private String direccion;
    private Integer capacidadMaxima;
    private BigDecimal costo;
    private String categoria;
    private String tipoEvento; // presencial, virtual, hibrido
    private String estado; // programado, en_curso, finalizado, cancelado
    private String imagenUrl;
    private String contactoResponsable;
    private String telefonoContacto;
    private String emailContacto;
    private String requisitos;
    private String beneficios;
    private LocalDate fechaLimiteInscripcion;
    private LocalDateTime fechaCreacion;
    private LocalDateTime fechaActualizacion;
    private boolean activo;

    // Constructor vacío
    public Evento() {
        this.activo = true;
        this.costo = BigDecimal.ZERO;
        this.estado = "programado";
        this.categoria = "General";
        this.tipoEvento = "presencial";
    }

    // Constructor principal para crear eventos
    public Evento(String titulo, String descripcion, LocalDate fechaEvento, 
                  LocalTime horaInicio, String ubicacion, String contactoResponsable) {
        this();
        this.titulo = titulo;
        this.descripcion = descripcion;
        this.fechaEvento = fechaEvento;
        this.horaInicio = horaInicio;
        this.ubicacion = ubicacion;
        this.contactoResponsable = contactoResponsable;
    }

    // Constructor completo
    public Evento(String titulo, String descripcion, LocalDate fechaEvento, LocalTime horaInicio,
                  LocalTime horaFin, String ubicacion, String direccion, Integer capacidadMaxima,
                  BigDecimal costo, String categoria, String tipoEvento, String contactoResponsable,
                  String telefonoContacto, String emailContacto, String requisitos, String beneficios,
                  LocalDate fechaLimiteInscripcion) {
        this();
        this.titulo = titulo;
        this.descripcion = descripcion;
        this.fechaEvento = fechaEvento;
        this.horaInicio = horaInicio;
        this.horaFin = horaFin;
        this.ubicacion = ubicacion;
        this.direccion = direccion;
        this.capacidadMaxima = capacidadMaxima;
        this.costo = costo;
        this.categoria = categoria;
        this.tipoEvento = tipoEvento;
        this.contactoResponsable = contactoResponsable;
        this.telefonoContacto = telefonoContacto;
        this.emailContacto = emailContacto;
        this.requisitos = requisitos;
        this.beneficios = beneficios;
        this.fechaLimiteInscripcion = fechaLimiteInscripcion;
    }

    // Getters y Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public LocalDate getFechaEvento() {
        return fechaEvento;
    }

    public void setFechaEvento(LocalDate fechaEvento) {
        this.fechaEvento = fechaEvento;
    }

    public LocalTime getHoraInicio() {
        return horaInicio;
    }

    public void setHoraInicio(LocalTime horaInicio) {
        this.horaInicio = horaInicio;
    }

    public LocalTime getHoraFin() {
        return horaFin;
    }

    public void setHoraFin(LocalTime horaFin) {
        this.horaFin = horaFin;
    }

    public String getUbicacion() {
        return ubicacion;
    }

    public void setUbicacion(String ubicacion) {
        this.ubicacion = ubicacion;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public Integer getCapacidadMaxima() {
        return capacidadMaxima;
    }

    public void setCapacidadMaxima(Integer capacidadMaxima) {
        this.capacidadMaxima = capacidadMaxima;
    }

    public BigDecimal getCosto() {
        return costo;
    }

    public void setCosto(BigDecimal costo) {
        this.costo = costo;
    }

    public String getCategoria() {
        return categoria;
    }

    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }

    public String getTipoEvento() {
        return tipoEvento;
    }

    public void setTipoEvento(String tipoEvento) {
        this.tipoEvento = tipoEvento;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getImagenUrl() {
        return imagenUrl;
    }

    public void setImagenUrl(String imagenUrl) {
        this.imagenUrl = imagenUrl;
    }

    public String getContactoResponsable() {
        return contactoResponsable;
    }

    public void setContactoResponsable(String contactoResponsable) {
        this.contactoResponsable = contactoResponsable;
    }

    public String getTelefonoContacto() {
        return telefonoContacto;
    }

    public void setTelefonoContacto(String telefonoContacto) {
        this.telefonoContacto = telefonoContacto;
    }

    public String getEmailContacto() {
        return emailContacto;
    }

    public void setEmailContacto(String emailContacto) {
        this.emailContacto = emailContacto;
    }

    public String getRequisitos() {
        return requisitos;
    }

    public void setRequisitos(String requisitos) {
        this.requisitos = requisitos;
    }

    public String getBeneficios() {
        return beneficios;
    }

    public void setBeneficios(String beneficios) {
        this.beneficios = beneficios;
    }

    public LocalDate getFechaLimiteInscripcion() {
        return fechaLimiteInscripcion;
    }

    public void setFechaLimiteInscripcion(LocalDate fechaLimiteInscripcion) {
        this.fechaLimiteInscripcion = fechaLimiteInscripcion;
    }

    public LocalDateTime getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(LocalDateTime fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public LocalDateTime getFechaActualizacion() {
        return fechaActualizacion;
    }

    public void setFechaActualizacion(LocalDateTime fechaActualizacion) {
        this.fechaActualizacion = fechaActualizacion;
    }

    public boolean isActivo() {
        return activo;
    }

    public void setActivo(boolean activo) {
        this.activo = activo;
    }

    // Métodos de utilidad
    public boolean esGratuito() {
        return costo == null || costo.compareTo(BigDecimal.ZERO) == 0;
    }

    public boolean tieneCapacidadLimitada() {
        return capacidadMaxima != null && capacidadMaxima > 0;
    }

    public boolean estaProximoAVencer() {
        if (fechaLimiteInscripcion == null) return false;
        LocalDate hoy = LocalDate.now();
        return fechaLimiteInscripcion.isBefore(hoy.plusDays(3));
    }

    public boolean yaTermino() {
        LocalDate hoy = LocalDate.now();
        return fechaEvento.isBefore(hoy) || "finalizado".equals(estado);
    }

    @Override
    public String toString() {
        return "Evento{" +
                "id=" + id +
                ", titulo='" + titulo + '\'' +
                ", fechaEvento=" + fechaEvento +
                ", horaInicio=" + horaInicio +
                ", ubicacion='" + ubicacion + '\'' +
                ", categoria='" + categoria + '\'' +
                ", tipoEvento='" + tipoEvento + '\'' +
                ", estado='" + estado + '\'' +
                ", costo=" + costo +
                ", activo=" + activo +
                '}';
    }
}
