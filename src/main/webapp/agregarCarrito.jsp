<%@ page import="java.util.*,com.productos.informacion.*" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    // JSP ya tiene session, NO declararla de nuevo
    List<CarritoItem> carrito = (List<CarritoItem>) session.getAttribute("carrito");

    if (carrito == null) {
        carrito = new ArrayList<>();
    }

    Producto p = new Producto().obtenerProducto(id);

    if (p == null) {
        out.println("<script>alert('Producto no encontrado.'); history.back();</script>");
        return;
    }

    boolean existe = false;

    for (CarritoItem item : carrito) {
        if (item.getProducto().getId() == id) {

            // VALIDAR STOCK
            if (item.getCantidad() + 1 > p.getCantidad()) {
                out.println("<script>alert('❌ No puedes agregar más. Solo hay "
                            + p.getCantidad() + " unidades en stock.'); history.back();</script>");
                return;
            }

            item.setCantidad(item.getCantidad() + 1);
            existe = true;
            break;
        }
    }

    if (!existe) {
        if (p.getCantidad() < 1) {
            out.println("<script>alert('❌ Producto sin stock.'); history.back();</script>");
            return;
        }
        carrito.add(new CarritoItem(p, 1));
    }

    session.setAttribute("carrito", carrito);
    response.sendRedirect(request.getContextPath() + "/carrito.jsp");

%>
