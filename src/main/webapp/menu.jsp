<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true" import="com.productos.seguridad.*" %>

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
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Panel de Control - Mueblería</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/usuarios.css">
</head>

<body class="menu-body">

<div class="container">

  <header class="mb-4 border-bottom pb-2">
    <h1 class="titulo-panel">Panel Principal</h1>
    <p class="bienvenida">Hola, <strong><%= usuario %></strong> 👋  
      | Perfil: 
      <span class="badge bg-success">
        <%= (perfil == 1) ? "Administrador" : (perfil == 2) ? "Cliente" : "Vendedor" %>
      </span>
    </p>
  </header>

  <!-- MENÚ DINÁMICO -->
  <%
      Pagina pag = new Pagina();
      String menu = pag.mostrarMenu(perfil);
      out.print("<nav class='menu-nav'>" + menu + "</nav>");
  %>

  <section class="contenido">
    <h4>Bienvenido al sistema de gestión de Mueblería</h4>
    <p>
      Aquí podrás acceder a las opciones correspondientes a tu perfil.
      <br>Usa el menú superior para navegar por las secciones disponibles.
    </p>

    <div class="mt-4">
      <div class="card p-3 shadow-sm border-0">
        <h5 class="text-success mb-2">🛋️ Novedades</h5>
        <p>¡Gracias por formar parte de nuestra mueblería! Mantén tus datos actualizados y explora las nuevas funciones del sistema.</p>
      </div>
    </div>
  </section>

  <footer class="mt-4">
    <p>© <%= java.time.Year.now() %> Mueblería Colina | Sistema desarrollado por Kenneth</p>
  </footer>
</div>

</body>
</html>
