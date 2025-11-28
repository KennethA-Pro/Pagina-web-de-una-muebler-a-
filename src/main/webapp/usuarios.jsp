<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true" import="java.sql.*,com.productos.seguridad.*" %>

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

    // ELIMINAR USUARIO SI SE ENVÍA UN ID POR GET
    if (request.getParameter("eliminar") != null) {
        int idEliminar = Integer.parseInt(request.getParameter("eliminar"));
        Usuario u = new Usuario();
        boolean ok = u.eliminarUsuario(idEliminar);
        if (ok) {
            out.println("<div class='alert alert-success text-center'>Usuario eliminado correctamente ✅</div>");
        } else {
            out.println("<div class='alert alert-danger text-center'>Error al eliminar el usuario ❌</div>");
        }
    }
    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("id") != null) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            String clave = request.getParameter("clave");
            int idEst = Integer.parseInt(request.getParameter("estado"));
            int idPer = Integer.parseInt(request.getParameter("perfil"));

            Usuario u = new Usuario();
            boolean actualizado = u.actualizarUsuario(id, nombre, correo, clave, idEst, idPer);

            if (actualizado) {
                response.sendRedirect("usuarios.jsp?msg=ok");
                return;
            } else {
                out.println("<div class='alert alert-danger text-center mt-3'>❌ No se actualizó ningún registro (revisa los datos).</div>");
            }
        } catch (Exception e) {
            out.println("<div class='alert alert-danger text-center mt-3'>⚠ Error al procesar edición: " + e.getMessage() + "</div>");
        }
    }
    
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Administrar Usuarios - Mueblería</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/usuarios.css">
</head>

<body class="menu-body">

<div class="container">
  <!-- ENCABEZADO -->
  <header class="mb-4 border-bottom pb-2">
    <h1 class="titulo-panel">Panel Principal</h1>
    <p class="bienvenida">
      Hola, <strong><%= usuario %></strong> 👋  
      | Perfil: <span class="badge bg-success">
        <%= (perfil == 1) ? "Administrador" : (perfil == 2) ? "Cliente" : "Vendedor" %>
      </span>
    </p>
  </header>

  <!-- MENÚ -->
  <%
      Pagina pag = new Pagina();
      String menu = pag.mostrarMenu(perfil);
      out.print("<nav class='menu-nav'>" + menu + "</nav>");
  %>

  <!-- CONTENIDO PRINCIPAL -->
  <section class="contenido">
    <h3 class="text-success mb-3">📋 Lista de Usuarios</h3>

    <div class="table-responsive">
      <table class="table table-hover table-bordered align-middle">
        <thead class="table-success text-center">
          <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Cédula</th>
            <th>Correo</th>
            <th>Perfil</th>
            <th>Estado Civil</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody>
          <%
              Usuario user = new Usuario();
              ResultSet rs = user.listarUsuarios();
              while (rs != null && rs.next()) {
                  int id = rs.getInt("id_us");
          %>
              <tr>
                <td class="text-center"><%= id %></td>
                <td><%= rs.getString("nombre_us") %></td>
                <td><%= rs.getString("cedula_us") %></td>
                <td><%= rs.getString("correo_us") %></td>
                <td class="text-center">
                  <%
                    int per = rs.getInt("id_per");
                    String perfilStr = (per == 1) ? "Administrador" : (per == 2) ? "Cliente" : "Vendedor";
                  %>
                  <span class="badge <%= (per == 1) ? "bg-danger" : (per == 2) ? "bg-primary" : "bg-warning" %>">
                    <%= perfilStr %>
                  </span>
                </td>
                <td class="text-center">
                  <%
                    int est = rs.getInt("id_est");
                    String estadoStr = (est == 1) ? "Divorciado" : (est == 2) ? "Soltero" : "Casado";
                  %>
                  <%= estadoStr %>
                </td>
                <td class="text-center">
                  <a href="editarUsuario.jsp?id=<%= id %>" class="btn btn-sm btn-outline-primary">✏️ Editar</a>
                  <a href="usuarios.jsp?eliminar=<%= id %>" class="btn btn-sm btn-outline-danger"
                     onclick="return confirm('¿Seguro que deseas eliminar este usuario?');">🗑️ Eliminar</a>
                </td>
              </tr>
          <%
              }
              if (rs != null) rs.close();
          %>
        </tbody>
      </table>
    </div>
  </section>
  
  <div class="text-center mt-4">
	  <a href="newAdmin.jsp" class="btn btn-success btn-lg">
	     Crear Usuario
	  </a>
</div>
  

  <footer class="mt-4">
    <p>© <%= java.time.Year.now() %> Mueblería Colina | Sistema desarrollado por Kenneth</p>
  </footer>
</div>

</body>
</html>
