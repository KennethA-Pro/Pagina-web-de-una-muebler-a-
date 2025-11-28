<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true"
    import="com.productos.informacion.*,java.util.*" %>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Administrar Productos</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/usuarios.css">
</head>

<body class="menu-body">

<div class="container mt-4">

<%@ include file="componentes/header.jsp" %>

  <h1 class="titulo-panel">Gestión de Productos</h1>
  <p class="bienvenida">Administrador: <%= usuario %></p>

  <!-- FORMULARIO DE NUEVO PRODUCTO -->
  <div class="card p-4 mb-4 shadow-sm">
    <h4 class="mb-3 text-success">Agregar Nuevo Producto</h4>

    <form action="productos.jsp" method="post">
      <div class="row mb-3">
        <div class="col-md-6">
          <label class="form-label">Categoría</label>
          <select name="id_cat" class="form-select" required>
            <option value="">-- Seleccione --</option>
            <option value="1">Camas</option>
            <option value="2">Salas</option>
            <option value="3">Comedores</option>
            <option value="4">Colchones</option>
          </select>
        </div>

        <div class="col-md-6">
          <label class="form-label">Nombre del producto</label>
          <input type="text" name="nombre" class="form-control" required>
        </div>
      </div>

      <div class="row mb-3">
        <div class="col-md-6">
          <label class="form-label">Cantidad</label>
          <input type="number" name="cantidad" class="form-control" required>
        </div>

        <div class="col-md-6">
          <label class="form-label">Precio ($)</label>
          <input type="number" name="precio" class="form-control" step="0.01" required>
        </div>
      </div>

      <div class="mb-3">
        <label class="form-label">Nombre de la Imagen (solo archivo)</label>
        <input type="text" name="foto" class="form-control" placeholder="ej: cama1.jpg" required>
        <small class="text-muted">Debe existir en /imagenes/</small>
      </div>

      <div class="text-center">
        <button type="submit" class="btn btn-success px-4">💾 Guardar Producto</button>
      </div>
    </form>
  </div>

<!-- GUARDAR PRODUCTO -->
<%
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            Producto p = new Producto();
            p.setIdCategoria(Integer.parseInt(request.getParameter("id_cat")));
            p.setNombre(request.getParameter("nombre"));
            p.setCantidad(Integer.parseInt(request.getParameter("cantidad")));
            p.setPrecio(Double.parseDouble(request.getParameter("precio")));

            // Guardar solo el nombre de la imagen
            String nombreArchivo = request.getParameter("foto").trim();
            p.setFoto(nombreArchivo);

            if (p.guardarProducto()) {
                out.println("<div class='alert alert-success text-center mt-3'>Producto guardado correctamente.</div>");
            } else {
                out.println("<div class='alert alert-danger text-center mt-3'>No se pudo guardar el producto.</div>");
            }

        } catch (Exception e) {
            out.println("<div class='alert alert-danger text-center mt-3'>⚠ Error: " + e.getMessage() + "</div>");
        }
    }
%>

<!-- ELIMINAR PRODUCTO -->
<%
    if (request.getParameter("delete") != null) {

        try {
            int idEliminar = Integer.parseInt(request.getParameter("delete"));
            Producto prodDelete = new Producto();

            boolean ok = prodDelete.eliminarProducto(idEliminar);

            if (ok) {
                out.println(
                    "<div class=\"alert alert-success text-center mt-3\">" +
                    "🗑 Producto eliminado correctamente." +
                    "</div>"
                );
            } else {
                out.println(
                    "<div class=\"alert alert-danger text-center mt-3\">" +
                    "❌ Error al eliminar el producto." +
                    "</div>"
                );
            }

        } catch (Exception e) {
            out.println(
                "<div class=\"alert alert-danger text-center mt-3\">" +
                "⚠ Error al eliminar: " + e.getMessage() +
                "</div>"
            );
        }

    }
%>




  <!-- LISTA DE PRODUCTOS -->
  <h4 class="mt-5 mb-3">Listado de Productos</h4>
  <table class="table table-bordered table-hover text-center align-middle shadow-sm">
    <thead class="table-success">
      <tr>
        <th>ID</th>
        <th>Imagen</th>
        <th>Nombre</th>
        <th>Cantidad</th>
        <th>Precio</th>
        <th>Acciones</th>
      </tr>
    </thead>
    <tbody>
      <%
        Producto prod = new Producto();
        List<Producto> lista = prod.listarProductos();
        for (Producto pr : lista) {
      %>
      <tr>
        <td><%= pr.getId() %></td>
        <td><img src="imagenes/<%= pr.getFoto() %>" width="70"></td>
        <td><%= pr.getNombre() %></td>
        <td><%= pr.getCantidad() %></td>
        <td>$<%= pr.getPrecio() %></td>
        <td>
          <a href="editarProducto.jsp?id=<%= pr.getId() %>" class="btn btn-warning btn-sm">✏️ Editar</a>
       	<a href="productos.jsp?delete=<%= pr.getId() %>" 
		   onclick="return confirm('¿Seguro que deseas eliminar este producto?');" 
		   class="btn btn-danger btn-sm">🗑 Eliminar
	    </a>

        </td>
      </tr>
      <% } %>
    </tbody>
  </table>

</div>
</body>
</html>
