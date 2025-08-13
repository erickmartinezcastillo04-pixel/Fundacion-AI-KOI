package com.fundacionaikoi.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Timestamp;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet para procesar las inscripciones a eventos
 * Maneja los datos enviados desde los modales de eventos.jsp
 */
public class InscripcionEventoServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Configuración de la base de datos
    private static final String DB_URL = "jdbc:mysql://localhost:3306/fundacion_aikoi?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Configurar respuesta
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        PrintWriter out = response.getWriter();
        
        try {
            // Obtener parámetros del formulario
            String eventoIdStr = request.getParameter("evento_id");
            String nombreCompleto = request.getParameter("nombre");
            String correoElectronico = request.getParameter("email");
            String telefono = request.getParameter("telefono");
            String edadStr = request.getParameter("edad");
            String ocupacion = request.getParameter("ocupacion");
            String motivoParticipacion = request.getParameter("motivo");
            String necesidadesEspeciales = request.getParameter("necesidades");
            String aceptaTerminosStr = request.getParameter("terminos");
            String aceptaComunicacionesStr = request.getParameter("comunicaciones");
            String tipoAccion = request.getParameter("tipo_accion");
            
            // Debug: Mostrar todos los parámetros recibidos
            System.out.println("=== PARÁMETROS RECIBIDOS EN SERVLET ===");
            System.out.println("evento_id: '" + eventoIdStr + "'");
            System.out.println("nombre: '" + nombreCompleto + "'");
            System.out.println("email: '" + correoElectronico + "'");
            System.out.println("telefono: '" + telefono + "'");
            System.out.println("edad: '" + edadStr + "'");
            System.out.println("ocupacion: '" + ocupacion + "'");
            System.out.println("motivo: '" + motivoParticipacion + "'");
            System.out.println("necesidades: '" + necesidadesEspeciales + "'");
            System.out.println("terminos: '" + aceptaTerminosStr + "'");
            System.out.println("comunicaciones: '" + aceptaComunicacionesStr + "'");
            System.out.println("tipo_accion: '" + tipoAccion + "'");
            
            // Mostrar todos los parámetros disponibles en el request
            System.out.println("=== TODOS LOS PARÁMETROS EN REQUEST ===");
            java.util.Enumeration<String> paramNames = request.getParameterNames();
            while (paramNames.hasMoreElements()) {
                String paramName = paramNames.nextElement();
                String paramValue = request.getParameter(paramName);
                System.out.println(paramName + " = '" + paramValue + "'");
            }
            System.out.println("================================");
            
            // Validar datos obligatorios
            if (eventoIdStr == null || eventoIdStr.trim().isEmpty() || 
                nombreCompleto == null || nombreCompleto.trim().isEmpty() || 
                correoElectronico == null || correoElectronico.trim().isEmpty() || 
                telefono == null || telefono.trim().isEmpty() || 
                tipoAccion == null || tipoAccion.trim().isEmpty()) {
                
                System.out.println("VALIDACIÓN FALLIDA - Datos obligatorios faltantes:");
                System.out.println("  evento_id: " + (eventoIdStr == null ? "null" : "'" + eventoIdStr + "'"));
                System.out.println("  nombre: " + (nombreCompleto == null ? "null" : "'" + nombreCompleto + "'"));
                System.out.println("  email: " + (correoElectronico == null ? "null" : "'" + correoElectronico + "'"));
                System.out.println("  telefono: " + (telefono == null ? "null" : "'" + telefono + "'"));
                System.out.println("  tipo_accion: " + (tipoAccion == null ? "null" : "'" + tipoAccion + "'"));
                
                enviarRespuestaError(out, "Faltan datos obligatorios para procesar la inscripción.");
                return;
            }
            
            // Convertir tipos de datos
            int eventoId;
            Integer edad = null;
            boolean aceptaTerminos = "on".equals(aceptaTerminosStr) || "true".equals(aceptaTerminosStr);
            boolean aceptaComunicaciones = "on".equals(aceptaComunicacionesStr) || "true".equals(aceptaComunicacionesStr);
            
            try {
                eventoId = Integer.parseInt(eventoIdStr);
                if (edadStr != null && !edadStr.trim().isEmpty()) {
                    edad = Integer.parseInt(edadStr);
                }
            } catch (NumberFormatException e) {
                enviarRespuestaError(out, "Formato de datos incorrecto.");
                return;
            }
            
            // Validar email básico
            if (!correoElectronico.contains("@") || !correoElectronico.contains(".")) {
                enviarRespuestaError(out, "El formato del correo electrónico no es válido.");
                return;
            }
            
            // Guardar en base de datos
            boolean exito = guardarInscripcion(
                eventoId, nombreCompleto, correoElectronico, telefono, edad,
                ocupacion, motivoParticipacion, necesidadesEspeciales,
                aceptaTerminos, aceptaComunicaciones, tipoAccion
            );
            
            if (exito) {
                // Respuesta exitosa
                out.println("{");
                out.println("  \"success\": true,");
                out.println("  \"message\": \"¡Inscripción registrada exitosamente!\",");
                out.println("  \"titulo\": \"Inscripción Confirmada\",");
                out.println("  \"detalle\": \"Hemos recibido tu inscripción. Te contactaremos pronto con más detalles.\"");
                out.println("}");
            } else {
                enviarRespuestaError(out, "No se pudo procesar la inscripción. Por favor intenta nuevamente.");
            }
            
        } catch (Exception e) {
            System.err.println("Error en InscripcionEventoServlet: " + e.getMessage());
            e.printStackTrace();
            enviarRespuestaError(out, "Error interno del servidor. Por favor intenta más tarde.");
        }
    }
    
    /**
     * Guarda la inscripción en la base de datos
     */
    private boolean guardarInscripcion(int eventoId, String nombreCompleto, String correoElectronico,
            String telefono, Integer edad, String ocupacion, String motivoParticipacion,
            String necesidadesEspeciales, boolean aceptaTerminos, boolean aceptaComunicaciones,
            String tipoAccion) {
        
        String sql = "INSERT INTO inscripciones_eventos (" +
                    "evento_id, nombre_completo, correo_electronico, telefono, edad, " +
                    "ocupacion, motivo_participacion, necesidades_especiales, " +
                    "acepta_terminos, acepta_comunicaciones, tipo_accion, " +
                    "estado_inscripcion, fecha_inscripcion" +
                    ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'pendiente', ?)";
        
        try {
            // Cargar driver MySQL
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement stmt = conn.prepareStatement(sql)) {
                
                // Establecer parámetros
                stmt.setInt(1, eventoId);
                stmt.setString(2, nombreCompleto);
                stmt.setString(3, correoElectronico);
                stmt.setString(4, telefono);
                
                if (edad != null) {
                    stmt.setInt(5, edad);
                } else {
                    stmt.setNull(5, java.sql.Types.INTEGER);
                }
                
                stmt.setString(6, ocupacion);
                stmt.setString(7, motivoParticipacion);
                stmt.setString(8, necesidadesEspeciales);
                stmt.setBoolean(9, aceptaTerminos);
                stmt.setBoolean(10, aceptaComunicaciones);
                stmt.setString(11, tipoAccion);
                stmt.setTimestamp(12, new Timestamp(System.currentTimeMillis()));
                
                // Ejecutar inserción
                int filasAfectadas = stmt.executeUpdate();
                
                if (filasAfectadas > 0) {
                    System.out.println("✅ Inscripción guardada exitosamente para: " + nombreCompleto + 
                                     " - Evento ID: " + eventoId);
                    return true;
                } else {
                    System.err.println("❌ No se pudo guardar la inscripción");
                    return false;
                }
                
            }
            
        } catch (SQLException e) {
            System.err.println("❌ Error SQL al guardar inscripción: " + e.getMessage());
            
            // Verificar si es error de duplicado
            if (e.getMessage().contains("Duplicate entry")) {
                System.err.println("   - Error: Ya existe una inscripción para este email en este evento");
            }
            
            e.printStackTrace();
            return false;
            
        } catch (ClassNotFoundException e) {
            System.err.println("❌ Error: No se encontró el driver MySQL: " + e.getMessage());
            return false;
        }
    }
    
    /**
     * Envía una respuesta de error en formato JSON
     */
    private void enviarRespuestaError(PrintWriter out, String mensaje) {
        out.println("{");
        out.println("  \"success\": false,");
        out.println("  \"message\": \"" + mensaje + "\",");
        out.println("  \"titulo\": \"Error en la Inscripción\"");
        out.println("}");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirigir GET a la página de eventos
        response.sendRedirect(request.getContextPath() + "/eventos");
    }
}
