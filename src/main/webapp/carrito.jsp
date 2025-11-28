<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="java.util.*, com.productos.informacion.Producto,
            com.productos.informacion.CarritoItem,
            com.productos.seguridad.Pagina" %>

<%
    // ============================================
    // VALIDAR SESIÓN
    // ============================================
    String usuario = (String) session.getAttribute("nombre");
    Integer perfil = (Integer) session.getAttribute("perfil");

    if (usuario == null) {
        response.sendRedirect("iniciar.jsp?error=Debe iniciar sesión");
        return;
    }

    // ============================================
    // CARGAR / CREAR CARRITO
    // ============================================
    List<CarritoItem> carrito = (List<CarritoItem>) session.getAttribute("carrito");
    if (carrito == null) carrito = new ArrayList<>();

    String accion = request.getParameter("accion");

    if (accion != null) {

        // -------- AGREGAR --------
        if (accion.equals("agregar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            int cantidad = Integer.parseInt(request.getParameter("cantidad"));

            Producto p = new Producto().obtenerProducto(id);
            boolean existe = false;

            for (CarritoItem item : carrito) {
                if (item.getProducto().getId() == id) {
                    if (item.getCantidad() + cantidad <= p.getCantidad()) {
                        item.setCantidad(item.getCantidad() + cantidad);
                    } else {
                        out.println("<script>alert('Stock insuficiente');</script>");
                    }
                    existe = true;
                    break;
                }
            }

            if (!existe) carrito.add(new CarritoItem(p, cantidad));
        }

        // -------- ACTUALIZAR --------
        if (accion.equals("actualizar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            int cantidad = Integer.parseInt(request.getParameter("cantidad"));

            for (CarritoItem item : carrito) {
                if (item.getProducto().getId() == id) {
                    if (cantidad <= item.getProducto().getCantidad()) {
                        item.setCantidad(cantidad);
                    } else {
                        out.println("<script>alert('Stock insuficiente');</script>");
                    }
                    break;
                }
            }
        }

        // -------- ELIMINAR --------
        if (accion.equals("eliminar")) {
            int id = Integer.parseInt(request.getParameter("id"));
            carrito.removeIf(item -> item.getProducto().getId() == id);
        }

        session.setAttribute("carrito", carrito);
    }

    // ============================================
    // CARGAR PRODUCTOS
    // ============================================
    Producto prod = new Producto();
    List<Producto> listaProductos = prod.listarProductos();

    double total = 0;
    for (CarritoItem item : carrito) total += item.getSubtotal();
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Carrito de Compras</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="css/usuarios.css">
</head>

<body class="menu-body">

<div class="container mt-4">

    <!-- ============================================
                     HEADER DEL PANEL
    ============================================ -->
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

    <!-- ============================================
                     MENÚ DINÁMICO
    ============================================ -->
    <%
        Pagina pag = new Pagina();
        String menu = pag.mostrarMenu(perfil);
        out.print("<nav class='menu-nav'>" + menu + "</nav>");
    %>

    <h1 class="mb-4">🛒 Carrito de Compras</h1>

    <div class="row">

        <!-- ============================================
             LISTA DE PRODUCTOS DISPONIBLES
        ============================================ -->
        <div class="col-md-8">

            <h3 class="mb-3">Productos Disponibles</h3>

            <div class="row">

            <% for (Producto p : listaProductos) { %>

                <div class="col-md-4 mb-4">
                    <div class="card shadow h-100">

                        <img src="imagenes/<%= p.getFoto() %>"
                             class="card-img-top"
                             style="height: 180px; object-fit: cover;">

                        <div class="card-body">
                            <h5><%= p.getNombre() %></h5>
                            <p class="text-muted mb-1">Stock: <%= p.getCantidad() %></p>
                            <p class="fw-bold text-success">$ <%= p.getPrecio() %></p>

                            <form method="post">
                                <input type="hidden" name="accion" value="agregar">
                                <input type="hidden" name="id" value="<%= p.getId() %>">
                                <input type="hidden" name="cantidad" value="1">
                                <button class="btn btn-primary w-100 mt-2">Agregar al carrito</button>
                            </form>

                        </div>
                    </div>
                </div>

            <% } %>

            </div>

            <hr>

            <!-- ============================================
                 PRODUCTOS EN EL CARRITO
            ============================================ -->
            <h3 class="mb-3">Productos en tu Carrito</h3>

            <% if (carrito.size() == 0) { %>

                <p class="text-muted">No hay productos en tu carrito.</p>

            <% } else { %>

            <table class="table table-bordered text-center">
                <thead class="table-dark">
                    <tr>
                        <th>Producto</th>
                        <th>Cant.</th>
                        <th>Precio</th>
                        <th>Subtotal</th>
                        <th>Eliminar</th>
                    </tr>
                </thead>
                <tbody>

                <% for (CarritoItem item : carrito) { %>
                <tr>
                    <td><%= item.getProducto().getNombre() %></td>

                    <td>
                        <form method="post">
                            <input type="hidden" name="accion" value="actualizar">
                            <input type="hidden" name="id" value="<%= item.getProducto().getId() %>">

                            <input type="number"
                                   name="cantidad"
                                   min="1"
                                   max="<%= item.getProducto().getCantidad() %>"
                                   value="<%= item.getCantidad() %>"
                                   class="form-control form-control-sm"
                                   onchange="this.form.submit()">
                        </form>
                    </td>

                    <td>$ <%= item.getProducto().getPrecio() %></td>
                    <td>$ <%= item.getSubtotal() %></td>

                    <td>
                        <form method="post">
                            <input type="hidden" name="accion" value="eliminar">
                            <input type="hidden" name="id" value="<%= item.getProducto().getId() %>">
                            <button type="submit" class="btn btn-danger btn-sm">X</button>
                        </form>
                    </td>
                </tr>
                <% } %>

                </tbody>
            </table>

            <% } %>

        </div>

        <!-- ============================================
              RESUMEN DE FACTURA
        ============================================ -->
        <div class="col-md-4">
            <div class="card shadow">
                <div class="card-header bg-dark text-white">
                    🧾 Resumen de Factura
                </div>

                <div class="card-body">

                    <% if (carrito.size() == 0) { %>

                        <p class="text-center text-muted mt-3">Tu carrito está vacío 🛒</p>
                        <h2 class="text-success text-center">$ 0.00</h2>

                    <% } else { %>

                        <ul class="list-group mb-3">
                            <% for (CarritoItem item : carrito) { %>
                                <li class="list-group-item d-flex justify-content-between align-items-center">
                                    <div>
                                        <strong><%= item.getProducto().getNombre() %></strong><br>
                                        <small>Cant: <%= item.getCantidad() %></small>
                                    </div>
                                    <span class="fw-bold">$ <%= item.getSubtotal() %></span>
                                </li>
                            <% } %>
                        </ul>

                        <p><strong>Total productos:</strong> <%= carrito.size() %></p>

                        <h4>Total a pagar:</h4>
                        <h2 class="text-success">$ <%= total %></h2>

                        <form action="confirmarCompra.jsp" method="post">
                            <button class="btn btn-primary w-100 mt-3">Proceder al pago</button>
                        </form>

                    <% } %>

                </div>
            </div>
        </div>

    </div>

</div>

</body>
</html>
