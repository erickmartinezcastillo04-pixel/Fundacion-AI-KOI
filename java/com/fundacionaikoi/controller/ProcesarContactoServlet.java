package com.fundacionaikoi.controller;

import com.fundacionaikoi.dao.ContactoDAO;
import com.fundacionaikoi.model.Contacto;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/ProcesarContactoServlet")
public class ProcesarContactoServlet extends HttpServlet {
    private ContactoDAO contactoDAO;

    @Override
    public void init() throws ServletException {
        contactoDAO = new ContactoDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Configurar la codificación para caracteres especiales
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html; charset=UTF-8");
        
        try {
            // Obtener parámetros del formulario
            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            String telefono = request.getParameter("telefono");
            String asunto = request.getParameter("asunto");
            String mensaje = request.getParameter("mensaje");
            
            System.out.println("=== PROCESANDO CONTACTO ===");
            System.out.println("Nombre: " + nombre);
            System.out.println("Correo: " + correo);
            System.out.println("Teléfono: " + telefono);
            System.out.println("Asunto: " + asunto);
            System.out.println("Mensaje: " + (mensaje != null ? mensaje.substring(0, Math.min(50, mensaje.length())) + "..." : "null"));
            
            // Validaciones básicas
            if (nombre == null || nombre.trim().isEmpty()) {
                request.setAttribute("error", "El nombre es obligatorio");
                request.getRequestDispatcher("/WEB-INF/views/contacto.jsp").forward(request, response);
                return;
            }
            
            if (correo == null || correo.trim().isEmpty()) {
                request.setAttribute("error", "El correo electrónico es obligatorio");
                request.getRequestDispatcher("/WEB-INF/views/contacto.jsp").forward(request, response);
                return;
            }
            
            if (asunto == null || asunto.trim().isEmpty()) {
                request.setAttribute("error", "El asunto es obligatorio");
                request.getRequestDispatcher("/WEB-INF/views/contacto.jsp").forward(request, response);
                return;
            }
            
            if (mensaje == null || mensaje.trim().isEmpty()) {
                request.setAttribute("error", "El mensaje es obligatorio");
                request.getRequestDispatcher("/WEB-INF/views/contacto.jsp").forward(request, response);
                return;
            }
            
            // Crear objeto Contacto
            Contacto contacto = new Contacto(
                nombre.trim(),
                correo.trim(), 
                telefono != null ? telefono.trim() : "",
                asunto.trim(),
                mensaje.trim()
            );
            
            // Guardar en la base de datos
            boolean exito = contactoDAO.insertar(contacto);
            
            if (exito) {
                System.out.println("Contacto guardado exitosamente");
                request.setAttribute("exito", "¡Gracias por contactarnos! Tu mensaje ha sido enviado correctamente. Nos pondremos en contacto contigo pronto.");
                // Limpiar el formulario después del envío exitoso
                request.removeAttribute("nombre");
                request.removeAttribute("correo");
                request.removeAttribute("telefono");
                request.removeAttribute("asunto");
                request.removeAttribute("mensaje");
                request.getRequestDispatcher("/WEB-INF/views/contacto.jsp").forward(request, response);
            } else {
                System.err.println("Error al guardar contacto");
                request.setAttribute("error", "Ocurrió un problema al enviar tu mensaje. Por favor intenta nuevamente.");
                request.getRequestDispatcher("/WEB-INF/views/contacto.jsp").forward(request, response);
            }
        } catch (Exception e) {
            System.err.println("Error inesperado en ProcesarContactoServlet:");
            e.printStackTrace();
            request.setAttribute("error", "Ocurrió un error inesperado. Por favor intenta nuevamente.");
            request.getRequestDispatcher("/WEB-INF/views/contacto.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirigir al formulario de contacto
        request.getRequestDispatcher("/WEB-INF/views/contacto.jsp").forward(request, response);
    }
}
