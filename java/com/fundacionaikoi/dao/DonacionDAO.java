package com.fundacionaikoi.dao;

import com.fundacionaikoi.model.Donacion;
import com.fundacionaikoi.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class DonacionDAO {
    public boolean insertarDonacion(Donacion donacion) {
        String sql = "INSERT INTO donaciones (nombre_donante, correo_donante, tipo, monto, descripcion, especie_item) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, donacion.getNombreDonante());
            stmt.setString(2, donacion.getCorreoDonante());
            stmt.setString(3, donacion.getTipo());
            stmt.setDouble(4, donacion.getMonto());
            stmt.setString(5, donacion.getDescripcion());
            stmt.setString(6, donacion.getEspecieItem());
            int filas = stmt.executeUpdate();
            return filas > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
