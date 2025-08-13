package com.fundacionaikoi.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class ProgramasEducativosServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setAttribute("pageTitle", "Programas Educativos");
        
        // --- LÍNEA CORREGIDA ---
        request.getRequestDispatcher("/productos/programas-educativos.jsp").forward(request, response);
    }
}