package com.fundacionaikoi.dao;

import com.fundacionaikoi.model.Evento;
import java.math.BigDecimal;
import java.sql.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

public class EventoDAO {
    private final String jdbcURL = "jdbc:mysql://localhost:3306/fundacion_aikoi?useSSL=false&serverTimezone=UTC";
    private final String jdbcUser = "root";
    private final String jdbcPass = "";

    // Insertar un nuevo evento
    public boolean insertar(Evento evento) {
        String sql = "INSERT INTO eventos (titulo, descripcion, fecha_evento, hora_inicio, hora_fin, " +
                    "ubicacion, direccion, capacidad_maxima, costo, categoria, tipo_evento, " +
                    "contacto_responsable, telefono_contacto, email_contacto, requisitos, beneficios, " +
                    "fecha_limite_inscripcion) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return false;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, evento.getTitulo());
            stmt.setString(2, evento.getDescripcion());
            stmt.setDate(3, Date.valueOf(evento.getFechaEvento()));
            stmt.setTime(4, Time.valueOf(evento.getHoraInicio()));
            stmt.setTime(5, evento.getHoraFin() != null ? Time.valueOf(evento.getHoraFin()) : null);
            stmt.setString(6, evento.getUbicacion());
            stmt.setString(7, evento.getDireccion());
            stmt.setObject(8, evento.getCapacidadMaxima());
            stmt.setBigDecimal(9, evento.getCosto());
            stmt.setString(10, evento.getCategoria());
            stmt.setString(11, evento.getTipoEvento());
            stmt.setString(12, evento.getContactoResponsable());
            stmt.setString(13, evento.getTelefonoContacto());
            stmt.setString(14, evento.getEmailContacto());
            stmt.setString(15, evento.getRequisitos());
            stmt.setString(16, evento.getBeneficios());
            stmt.setDate(17, evento.getFechaLimiteInscripcion() != null ? 
                         Date.valueOf(evento.getFechaLimiteInscripcion()) : null);
            
            int filas = stmt.executeUpdate();
            
            if (filas > 0) {
                ResultSet generatedKeys = stmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    evento.setId(generatedKeys.getInt(1));
                }
                System.out.println("Evento guardado exitosamente con ID: " + evento.getId());
                return true;
            }
        } catch (SQLException e) {
            System.err.println("Error al insertar evento:");
            e.printStackTrace();
        }
        
        return false;
    }

    // Obtener todos los eventos activos
    public List<Evento> obtenerEventosActivos() {
        List<Evento> eventos = new ArrayList<>();
        String sql = "SELECT * FROM eventos WHERE activo = TRUE ORDER BY fecha_evento ASC";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return eventos;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                eventos.add(mapearEvento(rs));
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener eventos activos:");
            e.printStackTrace();
        }
        
        return eventos;
    }

    // Obtener eventos próximos (siguientes 30 días)
    public List<Evento> obtenerEventosProximos() {
        List<Evento> eventos = new ArrayList<>();
        String sql = "SELECT * FROM eventos WHERE activo = TRUE AND fecha_evento >= CURDATE() " +
                    "AND fecha_evento <= DATE_ADD(CURDATE(), INTERVAL 30 DAY) " +
                    "ORDER BY fecha_evento ASC";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return eventos;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                eventos.add(mapearEvento(rs));
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener eventos próximos:");
            e.printStackTrace();
        }
        
        return eventos;
    }

    // Obtener evento por ID
    public Evento obtenerPorId(int id) {
        String sql = "SELECT * FROM eventos WHERE id = ?";
        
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
                return mapearEvento(rs);
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener evento por ID:");
            e.printStackTrace();
        }
        
        return null;
    }

    // Obtener eventos por categoría
    public List<Evento> obtenerPorCategoria(String categoria) {
        List<Evento> eventos = new ArrayList<>();
        String sql = "SELECT * FROM eventos WHERE activo = TRUE AND categoria = ? ORDER BY fecha_evento ASC";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return eventos;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, categoria);
            ResultSet rs = stmt.executeQuery();
            
            while (rs.next()) {
                eventos.add(mapearEvento(rs));
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener eventos por categoría:");
            e.printStackTrace();
        }
        
        return eventos;
    }

    // Actualizar estado del evento
    public boolean actualizarEstado(int id, String nuevoEstado) {
        String sql = "UPDATE eventos SET estado = ? WHERE id = ?";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return false;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, nuevoEstado);
            stmt.setInt(2, id);
            
            int filas = stmt.executeUpdate();
            System.out.println("Estado actualizado. Filas afectadas: " + filas);
            return filas > 0;
        } catch (SQLException e) {
            System.err.println("Error al actualizar estado del evento:");
            e.printStackTrace();
        }
        
        return false;
    }

    // Desactivar evento (borrado lógico)
    public boolean desactivarEvento(int id) {
        String sql = "UPDATE eventos SET activo = FALSE WHERE id = ?";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Driver MySQL no encontrado: " + e.getMessage());
            return false;
        }
        
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUser, jdbcPass);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, id);
            int filas = stmt.executeUpdate();
            return filas > 0;
        } catch (SQLException e) {
            System.err.println("Error al desactivar evento:");
            e.printStackTrace();
        }
        
        return false;
    }

    // Método auxiliar para mapear ResultSet a objeto Evento
    private Evento mapearEvento(ResultSet rs) throws SQLException {
        Evento evento = new Evento();
        evento.setId(rs.getInt("id"));
        evento.setTitulo(rs.getString("titulo"));
        evento.setDescripcion(rs.getString("descripcion"));
        evento.setFechaEvento(rs.getDate("fecha_evento").toLocalDate());
        evento.setHoraInicio(rs.getTime("hora_inicio").toLocalTime());
        
        Time horaFin = rs.getTime("hora_fin");
        if (horaFin != null) {
            evento.setHoraFin(horaFin.toLocalTime());
        }
        
        evento.setUbicacion(rs.getString("ubicacion"));
        evento.setDireccion(rs.getString("direccion"));
        evento.setCapacidadMaxima((Integer) rs.getObject("capacidad_maxima"));
        evento.setCosto(rs.getBigDecimal("costo"));
        evento.setCategoria(rs.getString("categoria"));
        evento.setTipoEvento(rs.getString("tipo_evento"));
        evento.setEstado(rs.getString("estado"));
        evento.setImagenUrl(rs.getString("imagen_url"));
        evento.setContactoResponsable(rs.getString("contacto_responsable"));
        evento.setTelefonoContacto(rs.getString("telefono_contacto"));
        evento.setEmailContacto(rs.getString("email_contacto"));
        evento.setRequisitos(rs.getString("requisitos"));
        evento.setBeneficios(rs.getString("beneficios"));
        
        Date fechaLimite = rs.getDate("fecha_limite_inscripcion");
        if (fechaLimite != null) {
            evento.setFechaLimiteInscripcion(fechaLimite.toLocalDate());
        }
        
        Timestamp fechaCreacion = rs.getTimestamp("fecha_creacion");
        if (fechaCreacion != null) {
            evento.setFechaCreacion(fechaCreacion.toLocalDateTime());
        }
        
        Timestamp fechaActualizacion = rs.getTimestamp("fecha_actualizacion");
        if (fechaActualizacion != null) {
            evento.setFechaActualizacion(fechaActualizacion.toLocalDateTime());
        }
        
        evento.setActivo(rs.getBoolean("activo"));
        
        return evento;
    }
}
