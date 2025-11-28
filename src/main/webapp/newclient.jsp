<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.productos.seguridad.*" %>

<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Registro de Cliente - Hotel Sambrano</title>
  <link rel="stylesheet" href="css/registro.css">
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light p-4">

<%
    // 1️⃣ Obtener los datos del formulario
    String nombre      = request.getParameter("txtNombre");
    String cedula      = request.getParameter("txtCedula");
    String estadoCivil = request.getParameter("cmbEstado");
    String residencia  = request.getParameter("rdResidencia");
    String fecha       = request.getParameter("mFecha");
    String color       = request.getParameter("cColor");
    String correo      = request.getParameter("txtEmail");
    String clave       = request.getParameter("txtClave");

    boolean guardado = false;

    if (nombre != null && correo != null && clave != null) {
        try {
            // 2️⃣ Crear y llenar el objeto Usuario
            Usuario nuevo = new Usuario();
            nuevo.setNombre(nombre);
            nuevo.setCedula(cedula);
            nuevo.setCorreo(correo);
            nuevo.setClave(clave);

            // 🔹 SIEMPRE se registra como cliente
            nuevo.setPerfil(2); // id_per = 2

            // 🔹 Mapear estado civil (texto → id_est)
            int idEstado = 2; // por defecto soltero
            if ("Casado".equalsIgnoreCase(estadoCivil)) idEstado = 3;
            else if ("Divorciado".equalsIgnoreCase(estadoCivil)) idEstado = 1;

            nuevo.setEstadoCivil(idEstado);

            // 3️⃣ Llamar a tu método ya existente
            guardado = nuevo.guardarUsuario();

        } catch (Exception e) {
            out.println("<div class='alert alert-danger text-center'>Error al guardar: " + e.getMessage() + "</div>");
        }
    }
%>

<div class="container mt-5">
  <div class="card shadow p-4">
    <h2 class="text-center text-success mb-3">Registro de Cliente</h2>

    <% if (guardado) { %>
      <div class="alert alert-success text-center">
        ✅ El cliente <strong><%= nombre %></strong> ha sido registrado correctamente.
      </div>
    <% } else { %>
      <div class="alert alert-danger text-center">
        ❌ No se pudo registrar el cliente. Verifique los datos e intente nuevamente.
      </div>
    <% } %>

    <h4 class="mt-4">Resumen de los datos enviados:</h4>
    <ul>
      <li><strong>Nombre:</strong> <%= nombre %></li>
      <li><strong>Cédula:</strong> <%= cedula %></li>
      <li><strong>Estado civil:</strong> <%= estadoCivil %></li>
      <li><strong>Residencia:</strong> <%= residencia %></li>
      <li><strong>Correo:</strong> <%= correo %></li>
      <li><strong>Color favorito:</strong> <%= color %></li>
      <li><strong>Fecha nacimiento:</strong> <%= fecha %></li>
    </ul>

    <div class="d-flex justify-content-center gap-3 mt-4">
      <a href="registrar.jsp" class="btn btn-outline-primary">Registrar otro cliente</a>
      <a href="index.jsp" class="btn btn-success">Volver al inicio</a>
    </div>
  </div>
</div>

</body>
</html>
