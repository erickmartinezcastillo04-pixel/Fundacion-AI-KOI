package com.fundacionaikoi.util;

import com.fundacionaikoi.model.Donacion;
import com.fundacionaikoi.dao.DonacionDAO;

public class TestInsertDonacion {
    public static void main(String[] args) {
        Donacion donacion = new Donacion(
            "Juan Pérez",
            "juan.perez@email.com",
            "monetaria",
            500.00,
            "Donación de apoyo general",
            null // o "" si prefieres
    );
        DonacionDAO dao = new DonacionDAO();
        boolean exito = dao.insertarDonacion(donacion);
        if (exito) {
            System.out.println("Donación insertada correctamente.");
        } else {
            System.out.println("Error al insertar la donación.");
        }
    }
}
