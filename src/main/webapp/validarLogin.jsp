<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.productos.seguridad.*" session="true" %>

<%
String correo = request.getParameter("usuario");
    String clave = request.getParameter("clave");

    if (correo == null || clave == null || correo.isEmpty() || clave.isEmpty()) {
        response.sendRedirect("iniciar.jsp?error=Debe ingresar usuario y contraseña");
        return;
    }

    Usuario user = new Usuario();

    if (user.verificarUsuario(correo, clave)) {
    	
    	

        session.setAttribute("usuario", user.getCorreo());  
        session.setAttribute("nombre", user.getNombre()); 
        session.setAttribute("perfil", user.getPerfil());
        session.setAttribute("id_us", user.getId());
        
        
    	
    	
        int perfil = user.getPerfil();

        switch (perfil) {
            case 1: // Admin
                response.sendRedirect("menu.jsp");
                break;
            case 2: // Client
                response.sendRedirect("menu.jsp");
                break;
            case 3: // Vendedor
                response.sendRedirect("menu.jsp");
                break;
            default:
                response.sendRedirect("iniciar.jsp?error=Perfil no reconocido");
                break;
        }
    } else {
        response.sendRedirect("iniciar.jsp?error=Usuario o contrasena incorrectos");
    }
%>
