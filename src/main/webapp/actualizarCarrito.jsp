<%@ page import="java.util.*, com.productos.informacion.*" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    int cantidad = Integer.parseInt(request.getParameter("cantidad"));

    List<CarritoItem> carrito = (List<CarritoItem>) session.getAttribute("carrito");

    if (carrito == null) {
        response.sendRedirect("carrito.jsp");
        return;
    }

    for (CarritoItem item : carrito) {
        if (item.getProducto().getId() == id) {

            // Validar stock
            if (cantidad > item.getProducto().getCantidad()) {
                out.println("<script>alert('Cantidad supera el stock'); history.back();</script>");
                return;
            }

            item.setCantidad(cantidad);
            break;
        }
    }

    session.setAttribute("carrito", carrito);

    response.sendRedirect("carrito.jsp");
%>
