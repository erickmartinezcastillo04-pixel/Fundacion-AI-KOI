package com.fundacionaikoi.dao;

import com.fundacionaikoi.model.Contacto;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContactoDAO {
    private final String jdbcURL = "jdbc:mysql://localhost:3306/fundacion_aikoi?useSSL=false&serverTimezone=UTC";
    private final String jdbcUser = "root";
    private final String jdbcPass = "";

    public boolean insertar(Contacto contacto) {
        String sql = "INSERT INTO contactos (nombre, correo, telefono, asunto, mensaje) VALUES (?, ?, ?, ?, ?)";
        
        try {
            // Cargar el driver de MySQL explícitamente
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return false;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            // Verificar que los datos no sean null
            String nombre = contacto.getNombre() != null ? contacto.getNombre() : "";
            String correo = contacto.getCorreo() != null ? contacto.getCorreo() : "";
            String telefono = contacto.getTelefono() != null ? contacto.getTelefono() : "";
            String asunto = contacto.getAsunto() != null ? contacto.getAsunto() : "";
            String mensaje = contacto.getMensaje() != null ? contacto.getMensaje() : "";
            
            System.out.println("Insertando contacto:");
            System.out.println("Nombre: " + nombre);
            System.out.println("Correo: " + correo);
            System.out.println("Teléfono: " + telefono);
            System.out.println("Asunto: " + asunto);
            System.out.println("Mensaje: " + mensaje.substring(0, Math.min(50, mensaje.length())) + "...");
            
            stmt.setString(1, nombre);
            stmt.setString(2, correo);
            stmt.setString(3, telefono);
            stmt.setString(4, asunto);
            stmt.setString(5, mensaje);
            
            int filas = stmt.executeUpdate();
            System.out.println("Contacto guardado exitosamente. Filas afectadas: " + filas);
            return filas > 0;
        } catch (SQLException e) {
            System.err.println("Error al insertar contacto:");
            System.err.println("URL: " + jdbcURL);
            System.err.println("Usuario: " + jdbcUser);
            e.printStackTrace();
            return false;
        }
    }

    public List<Contacto> obtenerTodos() {
        List<Contacto> contactos = new ArrayList<>();
        String sql = "SELECT * FROM contactos ORDER BY fecha DESC";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return contactos;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Contacto contacto = new Contacto();
                contacto.setId(rs.getInt("id"));
                contacto.setNombre(rs.getString("nombre"));
                contacto.setCorreo(rs.getString("correo"));
                contacto.setTelefono(rs.getString("telefono"));
                contacto.setAsunto(rs.getString("asunto"));
                contacto.setMensaje(rs.getString("mensaje"));
                contacto.setFecha(rs.getTimestamp("fecha").toLocalDateTime());
                contacto.setEstado(rs.getString("estado"));
                contactos.add(contacto);
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener contactos:");
            e.printStackTrace();
        }
        
        return contactos;
    }

    public Contacto obtenerPorId(int id) {
        String sql = "SELECT * FROM contactos WHERE id = ?";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return null;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();
            
            if (rs.next()) {
                Contacto contacto = new Contacto();
                contacto.setId(rs.getInt("id"));
                contacto.setNombre(rs.getString("nombre"));
                contacto.setCorreo(rs.getString("correo"));
                contacto.setTelefono(rs.getString("telefono"));
                contacto.setAsunto(rs.getString("asunto"));
                contacto.setMensaje(rs.getString("mensaje"));
                contacto.setFecha(rs.getTimestamp("fecha").toLocalDateTime());
                contacto.setEstado(rs.getString("estado"));
                return contacto;
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener contacto por ID:");
            e.printStackTrace();
        }
        
        return null;
    }

    public boolean actualizarEstado(int id, String estado) {
        String sql = "UPDATE contactos SET estado = ? WHERE id = ?";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return false;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, estado);
            stmt.setInt(2, id);
            
            int filas = stmt.executeUpdate();
            System.out.println("Estado actualizado. Filas afectadas: " + filas);
            return filas > 0;
        } catch (SQLException e) {
            System.err.println("Error al actualizar estado del contacto:");
            e.printStackTrace();
            return false;
        }
    }
}
