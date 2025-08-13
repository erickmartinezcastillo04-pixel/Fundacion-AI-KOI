package com.fundacionaikoi.controller;

import com.fundacionaikoi.model.Alianza;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class AlianzasServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Alianza> alianzas = new ArrayList<>();
        alianzas.add(new Alianza("Metropolis Seguridad", "images/logo-placeholder.png", "#"));
        alianzas.add(new Alianza("Instituto Psicooncología", "images/logo-placeholder.png", "#"));
        alianzas.add(new Alianza("Industriales Unidos", "images/logo-placeholder.png", "#"));
        
        request.setAttribute("alianzas", alianzas);
        request.getRequestDispatcher("/alianzas.jsp").forward(request, response);
    }
}