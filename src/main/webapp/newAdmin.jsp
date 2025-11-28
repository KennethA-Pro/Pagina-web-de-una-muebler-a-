<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.productos.seguridad.*" %>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Crear Usuario - Mueblería</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light p-5">

<div class="container bg-white p-4 rounded shadow-sm" style="max-width: 700px;">
  <h2 class="text-success mb-4 text-center">➕ Crear Nuevo Usuario</h2>

  <%
    // Si el formulario fue enviado
    boolean guardado = false;
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            String clave = request.getParameter("clave");
            String cedula = request.getParameter("cedula");
            int perfil = Integer.parseInt(request.getParameter("perfil"));
            int estado = Integer.parseInt(request.getParameter("estado"));

            Usuario nuevo = new Usuario();
            nuevo.setNombre(nombre);
            nuevo.setCorreo(correo);
            nuevo.setClave(clave);
            nuevo.setCedula(cedula);
            nuevo.setPerfil(perfil);
            nuevo.setEstadoCivil(estado);

            guardado = nuevo.guardarUsuario();

            if (guardado) {
                response.sendRedirect("usuarios.jsp?msg=creado");
                return;
            } else {
                out.println("<div class='alert alert-danger text-center'>❌ No se pudo crear el usuario.</div>");
            }
        } catch (Exception e) {
            out.println("<div class='alert alert-danger text-center'>⚠ Error: " + e.getMessage() + "</div>");
        }
    }
  %>

  <form method="post" class="needs-validation" novalidate>
    <div class="mb-3">
      <label class="form-label">Nombre</label>
      <input type="text" name="nombre" class="form-control" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Correo</label>
      <input type="email" name="correo" class="form-control" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Clave</label>
      <input type="password" name="clave" class="form-control" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Cédula</label>
      <input type="text" name="cedula" maxlength="10" class="form-control" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Perfil</label>
      <select name="perfil" class="form-select" required>
        <option value="1">Administrador</option>
        <option value="2">Cliente</option>
        <option value="3">Vendedor</option>
      </select>
    </div>

    <div class="mb-3">
      <label class="form-label">Estado Civil</label>
      <select name="estado" class="form-select" required>
        <option value="1">Divorciado</option>
        <option value="2" selected>Soltero</option>
        <option value="3">Casado</option>
      </select>
    </div>

    <div class="text-center mt-4">
      <button type="submit" class="btn btn-success btn-lg">💾 Guardar Usuario</button>
      <a href="usuarios.jsp" class="btn btn-secondary btn-lg">↩️ Volver</a>
    </div>
  </form>
</div>

</body>
</html>
