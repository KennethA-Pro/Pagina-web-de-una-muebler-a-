<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*,com.productos.seguridad.*" session="true" %>

<%

    Integer idSesion = (Integer) session.getAttribute("id_us");
    if (idSesion == null) {
        response.sendRedirect("iniciar.jsp?error=Debe iniciar sesión");
        return;
    }

    if (request.getParameter("guardar") != null) {

        int id = idSesion;
        String nombre = request.getParameter("nombre");
        String correo = request.getParameter("correo");
        String clave = request.getParameter("clave");
        int estado = Integer.parseInt(request.getParameter("estado"));

        Usuario u = new Usuario();

        // Para actualizar necesitamos también el perfil del usuario
        int perfil = (Integer) session.getAttribute("perfil");

        boolean actualizado = u.actualizarUsuario(id, nombre, correo, clave, estado, perfil);

        if (actualizado) {
            // Actualizar datos en sesión
            session.setAttribute("usuario", correo);
            session.setAttribute("nombre", nombre);

            response.sendRedirect("menu.jsp?msg=Perfil actualizado");
            return;
        } else {
            out.println("<h3 style='color:red'>❌ Error al actualizar sus datos.</h3>");
        }
    }

    Usuario u = new Usuario();
    ResultSet rs = u.obtenerUsuarioPorId(idSesion);

    if (rs == null || !rs.next()) {
        out.println("<h3 style='color:red'>No se encontraron sus datos.</h3>");
        return;
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Mi Perfil</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="p-4 bg-light">

<div class="container bg-white p-4 rounded shadow" style="max-width: 600px;">
  <h3 class="text-primary mb-4">🧑‍💼 Editar mi Perfil</h3>

  <form method="post">

    <div class="mb-3">
      <label class="form-label">Nombre</label>
      <input type="text" name="nombre" class="form-control"
             value="<%= rs.getString("nombre_us") %>" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Correo</label>
      <input type="email" name="correo" class="form-control"
             value="<%= rs.getString("correo_us") %>" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Clave</label>
      <input type="password" name="clave" class="form-control"
             value="<%= rs.getString("clave_us") %>" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Estado Civil</label>
      <select name="estado" class="form-select">
        <option value="1" <%= (rs.getInt("id_est")==1?"selected":"") %>>Divorciado</option>
        <option value="2" <%= (rs.getInt("id_est")==2?"selected":"") %>>Soltero</option>
        <option value="3" <%= (rs.getInt("id_est")==3?"selected":"") %>>Casado</option>
      </select>
    </div>

    <button type="submit" name="guardar" class="btn btn-success">💾 Guardar Cambios</button>
    <a href="menu.jsp" class="btn btn-secondary">↩️ Volver</a>

  </form>
</div>

</body>
</html>
