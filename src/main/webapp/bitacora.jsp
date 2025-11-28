<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*,com.productos.seguridad.*,com.productos.datos.*" %>

<%
    Conexion con = new Conexion();
    String sql = "SELECT b.id_bita, b.accion, b.fecha, u.nombre_us " +
                 "FROM tb_bitacora b INNER JOIN tb_usuario u ON b.id_us = u.id_us " +
                 "ORDER BY b.id_bita DESC";
    ResultSet rs = con.Consulta(sql);
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Bitácora del Sistema</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="p-4 bg-light">

<div class="container bg-white p-4 rounded shadow">

  <h3 class="text-primary mb-4">📘 Bitácora del Sistema</h3>

  <div class="table-responsive">
    <table class="table table-bordered table-striped">
      <thead class="table-primary">
        <tr>
          <th>ID</th>
          <th>Usuario</th>
          <th>Acción</th>
          <th>Fecha</th>
        </tr>
      </thead>
      <tbody>
        <% 
           while(rs.next()) { 
        %>
        <tr>
          <td><%= rs.getInt("id_bita") %></td>
          <td><%= rs.getString("nombre_us") %></td>
          <td><%= rs.getString("accion") %></td>
          <td><%= rs.getTimestamp("fecha") %></td>
        </tr>
        <% } %>
      </tbody>
    </table>
  </div>

  <a href="menu.jsp" class="btn btn-secondary">↩️ Volver</a>

</div>

</body>
</html>
