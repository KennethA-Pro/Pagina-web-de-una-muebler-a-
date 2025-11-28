package com.productos.seguridad;

import java.sql.ResultSet;
import java.sql.SQLException;
import com.productos.datos.Conexion;

public class Pagina {
    public String mostrarMenu(Integer nperfil) {
        StringBuilder menu = new StringBuilder();
        String sql = "SELECT pag.id_pag, pag.descripcion_pag, pag.path_pag " +
                     "FROM tb_pagina pag " +
                     "JOIN tb_perfilpagina pper ON pag.id_pag = pper.id_pag " +
                     "WHERE pper.id_per = " + nperfil;

        Conexion con = new Conexion();
        ResultSet rs = null;

        try {
            rs = con.Consulta(sql);
            menu.append("<nav class='menu-container'>");
            while (rs.next()) {
                menu.append("<a class='menu-link' href='")
                    .append(rs.getString("path_pag"))
                    .append("' accesskey='")
                    .append(rs.getInt("id_pag"))
                    .append("'>")
                    .append(rs.getString("descripcion_pag"))
                    .append("</a>");
            }
            menu.append("</nav>");

        } catch (SQLException e) {
            System.out.println("❌ Error generando menú: " + e.getMessage());
        }

        return menu.toString();
    }
}
