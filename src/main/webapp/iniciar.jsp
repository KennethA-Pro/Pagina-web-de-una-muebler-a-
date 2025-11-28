<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="true" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Iniciar Sesión - E-commerce</title>
  <link rel="stylesheet" href="css/general.css">
  <link rel="stylesheet" href="css/login.css">
</head>

<body>
  <main class="login-container">
    <section class="login-card">
      <h2 class="login-title">Ingreso al Sistema</h2>

      <!-- Mostrar error si existe -->
      <% if (request.getParameter("error") != null) { %>
        <p class="login-error"><%= request.getParameter("error") %></p>
      <% } %>

      <form action="validarLogin.jsp" method="post" class="login-form">
        <div class="form-group">
          <label for="usuario">Usuario (correo)</label>
          <input type="text" id="usuario" name="usuario" placeholder="Ingrese su usuario" required />
        </div>

        <div class="form-group">
          <label for="clave">Contraseña</label>
          <input type="password" id="clave" name="clave" placeholder="Ingrese su contraseña" required />
        </div>

        <div class="form-actions">
          <input type="submit" value="Ingresar" class="btn btn-primary">
          <input type="reset" value="Limpiar" class="btn btn-secondary">
        </div>

        <p class="registro-texto">
          ¿No tienes cuenta?
          <a href="registrar.jsp">Regístrate aquí</a>
        </p>
      </form>
    </section>
  </main>
</body>
</html>
