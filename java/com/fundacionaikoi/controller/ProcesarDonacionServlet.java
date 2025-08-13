package com.fundacionaikoi.controller;

import com.fundacionaikoi.model.Donacion;
import com.fundacionaikoi.dao.DonacionDAO;
import com.fundacionaikoi.model.DonacionEspecie;
import com.fundacionaikoi.dao.DonacionEspecieDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/procesarDonacion")
public class ProcesarDonacionServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String tipo = request.getParameter("tipo");
        if ("especie".equals(tipo)) {
            String nombre = request.getParameter("nombreDonante");
            String correo = request.getParameter("correoDonante");
            String especie = request.getParameter("especieItem");
            String especificacion = request.getParameter("especificacionItem");
            
            // Crear descripción basada en la especificación o usar valor por defecto
            String descripcion = "";
            if ("otros".equals(especie) && especificacion != null && !especificacion.trim().isEmpty()) {
                descripcion = "Artículo específico: " + especificacion.trim();
                especie = "otros";
            } else {
                descripcion = "Donación de " + (especie != null ? especie : "artículos varios");
            }
            
            DonacionEspecie donacion = new DonacionEspecie(nombre, correo, especie, descripcion);
            DonacionEspecieDAO dao = new DonacionEspecieDAO();
            boolean exito = dao.insertar(donacion);
            if (exito) {
                response.sendRedirect("donaciones.jsp?exito=1");
            } else {
                response.sendRedirect("donaciones.jsp?error=1");
            }
        } else {
            String nombre = request.getParameter("nombreDonante");
            String correo = request.getParameter("correoDonante");
            String montoStr = request.getParameter("monto");
            String descripcion = request.getParameter("descripcion");
            double monto = 0.0;
            try {
                if (montoStr != null && !montoStr.isEmpty()) {
                    monto = Double.parseDouble(montoStr);
                }
            } catch (NumberFormatException e) {
                monto = 0.0;
            }
            String especieItem = request.getParameter("especieItem");
            Donacion donacion = new Donacion(nombre, correo, tipo, monto, descripcion, especieItem);
            DonacionDAO dao = new DonacionDAO();
            boolean exito = dao.insertarDonacion(donacion);
            if (exito) {
                response.sendRedirect("donar.jsp?exito=1");
            } else {
                response.sendRedirect("donar.jsp?error=1");
            }
        }
    }
}
