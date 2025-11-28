<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="com.productos.seguridad.Pagina" %>

<%
    HttpSession sesion = request.getSession();
    String usuario;
    int perfil;

    if (sesion.getAttribute("usuario") == null) {
        response.sendRedirect("../paginas/iniciar.jsp?error=Debe iniciar sesión primero");
        return;
    } else {
        usuario = (String) sesion.getAttribute("usuario");
        perfil = (Integer) sesion.getAttribute("perfil");
    }
%>

<header class="mb-4 border-bottom pb-2">
    <h1 class="titulo-panel">Panel Principal</h1>

    <p class="bienvenida">
      Hola, <strong><%= usuario %></strong> 👋  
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
