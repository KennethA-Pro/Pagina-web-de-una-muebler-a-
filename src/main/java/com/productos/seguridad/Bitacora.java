package com.productos.seguridad;

import com.productos.datos.Conexion;

public class Bitacora {

    public static void registrar(int idUsuario, String accion) {
        try {
            Conexion con = new Conexion();

            accion = accion.replace("'", "''");

            String sql = "INSERT INTO tb_bitacora (id_us, accion) VALUES (" 
                         + idUsuario + ", '" + accion + "')";

            con.Ejecutar(sql);

            System.out.println("📌 Bitácora registrada: " + accion);

        } catch (Exception e) {
            System.out.println("❌ Error en bitácora: " + e.getMessage());
        }
    }
}
