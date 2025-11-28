<%@ page import="java.util.*, com.productos.informacion.*" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    List<CarritoItem> carrito = (List<CarritoItem>) session.getAttribute("carrito");

    if (carrito == null) {
        response.sendRedirect("carrito.jsp");
        return;
    }

    carrito.removeIf(item -> item.getProducto().getId() == id);

    session.setAttribute("carrito", carrito);

    response.sendRedirect("carrito.jsp");
%>
