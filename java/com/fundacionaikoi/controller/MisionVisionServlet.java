package com.fundacionaikoi.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// No necesitas la anotación @WebServlet si lo vas a mapear en web.xml
public class MisionVisionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public MisionVisionServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Establece el título de la página para que lo use el header.jsp
        request.setAttribute("pageTitle", "Fundación Ai-Koi - Misión y Visión");
        // CAMBIO: Despacha la solicitud a la nueva ubicación de mision-vision.jsp
        request.getRequestDispatcher("/WEB-INF/views/mision-vision.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Por si acaso, redirigimos al doGet
        doGet(request, response);
    }
}