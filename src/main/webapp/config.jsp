<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="java.sql.*,com.productos.seguridad.*,com.productos.datos.*" %>

<%
    HttpSession sesion = request.getSession();
    String usuario;
    int perfil;

    if (sesion.getAttribute("usuario") == null) {
        response.sendRedirect("iniciar.jsp?error=Debe iniciar sesión primero");
        return;
    } else {
        usuario = (String) sesion.getAttribute("usuario");
        perfil = (Integer) sesion.getAttribute("perfil");
    }

    Usuario u = new Usuario();
    Conexion con = new Conexion();

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        int id = Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String correoNuevo = request.getParameter("correo");
        String clave = request.getParameter("clave");
        int estado = Integer.parseInt(request.getParameter("estado"));

        boolean actualizado = u.actualizarUsuario(id, nombre, correoNuevo, clave, estado, 2);

        if (actualizado) {
            sesion.setAttribute("usuario", correoNuevo);
            out.println("<div class='alert alert-success text-center mt-3'>✅ Datos actualizados correctamente.</div>");
        } else {
            out.println("<div class='alert alert-danger text-center mt-3'>❌ No se pudo actualizar la información.</div>");
        }
    }

    String sql = "SELECT * FROM tb_usuario WHERE correo_us='" + usuario + "'";
    ResultSet rs = con.Consulta(sql);

    if (rs != null && rs.next()) {
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Mi Perfil - Cliente</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/usuarios.css">
</head>

<body class="menu-body">

<div class="container">
  <header class="mb-4 border-bottom pb-2">
    <h1 class="titulo-panel">Panel del Cliente</h1>
    <p class="bienvenida">
      Hola, <strong><%= rs.getString("nombre_us") %></strong> 👋  
      | Perfil: <span class="badge bg-primary">Cliente</span>
    </p>
  </header>

  <%
      Pagina pag = new Pagina();
      String menu = pag.mostrarMenu(perfil);
      out.print("<nav class='menu-nav'>" + menu + "</nav>");
  %>

  <section class="contenido">
    <h3 class="text-success mb-3">👤 Editar Mi Información</h3>

    <form action="config.jsp" method="post">
      <input type="hidden" name="id" value="<%= rs.getInt("id_us") %>">

      <div class="mb-3">
        <label class="form-label">Nombre</label>
        <input type="text" name="nombre" class="form-control" value="<%= rs.getString("nombre_us") %>" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Correo</label>
        <input type="email" name="correo" class="form-control" value="<%= rs.getString("correo_us") %>" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Clave</label>
        <input type="text" name="clave" class="form-control" value="<%= rs.getString("clave_us") %>" required>
      </div>

      <div class="mb-3">
        <label class="form-label">Estado Civil</label>
        <select name="estado" class="form-select">
          <option value="1" <%= (rs.getInt("id_est")==1?"selected":"") %>>Divorciado</option>
          <option value="2" <%= (rs.getInt("id_est")==2?"selected":"") %>>Soltero</option>
          <option value="3" <%= (rs.getInt("id_est")==3?"selected":"") %>>Casado</option>
        </select>
      </div>

      <div class="text-center mt-4">
        <button type="submit" class="btn btn-success px-4">💾 Guardar Cambios</button>
        <a href="menu.jsp" class="btn btn-secondary px-4">↩️ Volver</a>
      </div>
    </form>
  </section>

  <footer class="mt-4">
    <p>© <%= java.time.Year.now() %> Mueblería Colina | Sistema desarrollado por Kenneth</p>
  </footer>
</div>

</body>
</html>

<%
    } else {
        out.println("<div class='alert alert-danger text-center mt-5'> No se encontró información del cliente.</div>");
    }

    if (rs != null) rs.close();
%>
