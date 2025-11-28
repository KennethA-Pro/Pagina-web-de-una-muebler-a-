package com.productos.informacion;

import java.io.IOException;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import com.productos.informacion.CarritoItem;
import com.productos.informacion.Producto;


public class CarritoControlador extends HttpServlet {

    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {

        HttpSession sesion = request.getSession();

        // Cargar carrito existente o crear uno nuevo
        List<CarritoItem> carrito = (List<CarritoItem>) sesion.getAttribute("carrito");
        if (carrito == null) {
            carrito = new ArrayList<>();
        }

        String accion = request.getParameter("accion");

        if (accion == null) accion = "";

        Producto prod = new Producto();

        // ======== AGREGAR AL CARRITO =========
        if (accion.equals("agregar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            Producto p = prod.obtenerProducto(id);

            if (p != null) {
                int cantidad = Integer.parseInt(request.getParameter("cantidad"));

                // Validar stock
                if (cantidad > p.getCantidad()) {
                    sesion.setAttribute("errorCarrito", "No hay suficiente stock disponible");
                    response.sendRedirect("paginas/carrito.jsp");
                    return;
                }

                boolean existe = false;

                for (CarritoItem item : carrito) {
                    if (item.getProducto().getId() == p.getId()) {
                        int nuevaCantidad = item.getCantidad() + cantidad;

                        if (nuevaCantidad > p.getCantidad()) {
                            sesion.setAttribute("errorCarrito", "Stock insuficiente");
                            response.sendRedirect("paginas/carrito.jsp");
                            return;
                        }

                        item.setCantidad(nuevaCantidad);
                        existe = true;
                        break;
                    }
                }

                if (!existe) {
                    carrito.add(new CarritoItem(p, cantidad));
                }
            }
        }

        // ======== ELIMINAR ITEM =========
        if (accion.equals("eliminar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            carrito.removeIf(item -> item.getProducto().getId() == id);
        }

        // ======== MODIFICAR CANTIDAD =========
        if (accion.equals("actualizar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            int cantidad = Integer.parseInt(request.getParameter("cantidad"));

            for (CarritoItem item : carrito) {
                if (item.getProducto().getId() == id) {

                    if (cantidad > item.getProducto().getCantidad()) {
                        sesion.setAttribute("errorCarrito", "Cantidad supera el stock");
                        response.sendRedirect("paginas/carrito.jsp");
                        return;
                    }

                    item.setCantidad(cantidad);
                    break;
                }
            }
        }

        sesion.setAttribute("carrito", carrito);
        response.sendRedirect("paginas/carrito.jsp");
    }
}

