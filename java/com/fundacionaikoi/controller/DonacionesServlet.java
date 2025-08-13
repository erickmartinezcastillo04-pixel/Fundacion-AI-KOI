package com.fundacionaikoi.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


public class DonacionesServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Establecer la codificación de caracteres para la solicitud y respuesta
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        // Redirigir a la página de donaciones
        request.getRequestDispatcher("/donaciones.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Establecer la codificación de caracteres para la solicitud y respuesta
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        String tipoDonacion = request.getParameter("tipoDonacion");
        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");

        System.out.println("---- NUEVA DONACIÓN RECIBIDA ----");
        System.out.println("Tipo de Donación: " + tipoDonacion);
        System.out.println("Nombre: " + nombre);
        System.out.println("Correo: " + correo);

        if ("Dinero".equals(tipoDonacion)) {
            String monto = request.getParameter("monto");
            System.out.println("Monto: " + monto);
        } else {
            String descripcion = request.getParameter("descripcion");
            System.out.println("Descripción: " + descripcion);
        }
        System.out.println("---------------------------------");

        response.sendRedirect(request.getContextPath() + "/?donacion=exito");
    }
}