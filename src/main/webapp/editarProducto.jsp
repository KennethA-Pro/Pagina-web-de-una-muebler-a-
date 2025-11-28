<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="com.productos.informacion.*" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    Producto p = new Producto().obtenerProducto(id);

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            p.setId(Integer.parseInt(request.getParameter("id")));
            p.setIdCategoria(Integer.parseInt(request.getParameter("id_cat")));
            p.setNombre(request.getParameter("nombre"));
            p.setCantidad(Integer.parseInt(request.getParameter("cantidad")));
            p.setPrecio(Double.parseDouble(request.getParameter("precio")));

            // Actualizar solo el nombre del archivo
            String nuevaFoto = request.getParameter("foto").trim();
            p.setFoto(nuevaFoto);

            if (p.actualizarProducto()) {
                response.sendRedirect("productos.jsp?msg=editok");
                return;
            } else {
                out.println("<div class='alert alert-danger text-center mt-3'>❌ No se pudo actualizar el producto.</div>");
            }

        } catch (Exception e) {
            out.println("<div class='alert alert-danger text-center mt-3'>⚠ Error: " + e.getMessage() + "</div>");
        }
    }
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Editar Producto</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">
<div class="container mt-5 p-4 bg-white shadow rounded">

  <h2 class="text-success mb-4">✏️ Editar Producto</h2>

  <form action="editarProducto.jsp?id=<%= p.getId() %>" method="post">

    <input type="hidden" name="id" value="<%= p.getId() %>">

    <div class="mb-3">
      <label class="form-label">Categoría</label>
      <select name="id_cat" class="form-select">
        <option value="1" <%= (p.getIdCategoria()==1?"selected":"") %>>Camas</option>
        <option value="2" <%= (p.getIdCategoria()==2?"selected":"") %>>Salas</option>
        <option value="3" <%= (p.getIdCategoria()==3?"selected":"") %>>Comedores</option>
        <option value="4" <%= (p.getIdCategoria()==4?"selected":"") %>>Colchones</option>
      </select>
    </div>

    <div class="mb-3">
      <label class="form-label">Nombre</label>
      <input type="text" name="nombre" class="form-control" value="<%= p.getNombre() %>" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Cantidad</label>
      <input type="number" name="cantidad" class="form-control" value="<%= p.getCantidad() %>" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Precio</label>
      <input type="number" step="0.01" name="precio" class="form-control" value="<%= p.getPrecio() %>" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Imagen actual</label><br>
      <img src="../imagenes/<%= p.getFoto() %>" width="120" class="rounded border">
    </div>

    <div class="mb-3">
      <label class="form-label">Nuevo nombre de Imagen</label>
      <input type="text" name="foto" value="<%= p.getFoto() %>" class="form-control">
      <small class="text-muted">Debe existir en /imagenes/</small>
    </div>

    <div class="text-center">
      <button type="submit" class="btn btn-success px-4">💾 Actualizar</button>
      <a href="productos.jsp" class="btn btn-secondary ms-2">↩ Volver</a>
    </div>

  </form>
</div>
</body>
</html>
