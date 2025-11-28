<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.util.*,com.productos.informacion.*,com.productos.datos.*" %>

<%
    List<CarritoItem> carrito = (List<CarritoItem>) session.getAttribute("carrito");

    if (carrito == null || carrito.isEmpty()) {
        out.println("<script>alert('Tu carrito está vacío'); window.location='carrito.jsp';</script>");
        return;
    }

    Conexion con = new Conexion();

    // VALIDAMOS STOCK
    for (CarritoItem item : carrito) {
        Producto p = item.getProducto();
        int stockActual = p.getCantidad();

        if (item.getCantidad() > stockActual) {
            out.println("<script>alert('❌ No hay suficiente stock de "
                        + p.getNombre() + ". Disponible: " + stockActual + "'); history.back();</script>");
            return;
        }
    }

    // DESCONTAR STOCK
    for (CarritoItem item : carrito) {
        Producto p = item.getProducto();
        int nuevoStock = p.getCantidad() - item.getCantidad();

        String sql = "UPDATE tb_producto SET cantidad_pr=" + nuevoStock +
                     " WHERE id_pr=" + p.getId();
        con.Ejecutar(sql);
    }

    session.removeAttribute("carrito");

    out.println("<script>alert('✔ Compra realizada con éxito. Gracias!'); window.location='carrito.jsp';</script>");
%>
