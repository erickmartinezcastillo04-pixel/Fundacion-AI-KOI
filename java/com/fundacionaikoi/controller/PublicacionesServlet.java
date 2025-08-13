package com.fundacionaikoi.controller;

import com.fundacionaikoi.model.Publicacion;
import com.fundacionaikoi.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


public class PublicacionesServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Publicacion> publicaciones = new ArrayList<>();

        // El bloque 'if (false)' sigue aquí para que no necesites configurar la BD aún.
        // Para reactivar, cambia 'if (false)' a 'if (true)'.
        if (false) {
            // CORREGIDO: La consulta SQL ahora pide los campos que sí existen en el modelo Publicacion.
            String sql = "SELECT titulo, contenido, imagenUrl, fecha_publicacion FROM publicaciones";

            try (Connection conn = DBConnection.getConnection();
                 PreparedStatement stmt = conn.prepareStatement(sql);
                 ResultSet rs = stmt.executeQuery()) {

                while (rs.next()) {
                    Publicacion publicacion = new Publicacion();
                    publicacion.setTitulo(rs.getString("titulo"));
                    publicacion.setContenido(rs.getString("contenido"));
                    publicacion.setImagenUrl(rs.getString("imagenUrl")); // CORREGIDO
                    publicacion.setFechaPublicacion(rs.getDate("fecha_publicacion"));
                    // La línea con setAutor ha sido eliminada.
                    publicaciones.add(publicacion);
                }
            } catch (Exception e) {
                e.printStackTrace();
                throw new ServletException("Error al consultar la base de datos para las publicaciones.", e);
            }
        }

        request.setAttribute("publicaciones", publicaciones);
        request.getRequestDispatcher("/publicaciones.jsp").forward(request, response);
    }
}