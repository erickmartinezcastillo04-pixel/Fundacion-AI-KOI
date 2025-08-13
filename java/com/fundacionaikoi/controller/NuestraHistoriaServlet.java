package com.fundacionaikoi.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class NuestraHistoriaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public NuestraHistoriaServlet() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("pageTitle", "Fundación Ai-Koi - Nuestra Historia");
        // CAMBIO: Apunta a la nueva ubicación de nuestra-historia.jsp
        request.getRequestDispatcher("/WEB-INF/views/nuestra-historia.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}