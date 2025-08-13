package com.fundacionaikoi.dao;

import com.fundacionaikoi.model.DonacionEspecie;
import java.sql.*;

public class DonacionEspecieDAO {
    private final String jdbcURL = "jdbc:mysql://localhost:3306/fundacion_aikoi?useSSL=false&serverTimezone=UTC";
    private final String jdbcUser = "root";
    private final String jdbcPass = "";

    public boolean insertar(DonacionEspecie donacion) {
        String sql = "INSERT INTO donaciones_especie (nombre, correo, especie, descripcion) VALUES (?, ?, ?, ?)";
        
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
            String nombre = donacion.getNombre() != null ? donacion.getNombre() : "";
            String correo = donacion.getCorreo() != null ? donacion.getCorreo() : "";
            String especie = donacion.getEspecie() != null ? donacion.getEspecie() : "";
            String descripcion = donacion.getDescripcion() != null ? donacion.getDescripcion() : "";
            
            System.out.println("Insertando donación:");
            System.out.println("Nombre: " + nombre);
            System.out.println("Correo: " + correo);
            System.out.println("Especie: " + especie);
            System.out.println("Descripción: " + descripcion);
            
            stmt.setString(1, nombre);
            stmt.setString(2, correo);
            stmt.setString(3, especie);
            stmt.setString(4, descripcion);
            
            int filas = stmt.executeUpdate();
            System.out.println("Donación guardada exitosamente. Filas afectadas: " + filas);
            return filas > 0;
        } catch (SQLException e) {
            System.err.println("Error al insertar donación en especie:");
            System.err.println("URL: " + jdbcURL);
            System.err.println("Usuario: " + jdbcUser);
            e.printStackTrace();
            return false;
        }
    }
}
