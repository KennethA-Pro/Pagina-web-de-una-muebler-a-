<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Carolina Mueblería Conocoto</title>
  <link rel="stylesheet" href="css/styles.css" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
  <script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/4.0.0/model-viewer.min.js"></script>
</head>

<body>
	<nav class="categories">
    <a class="cat-btn" href="registrar.jsp">Registrate</a>
    <a class="cat-btn" href="iniciar.jsp">Iniciar sesión</a>
    <a class="cat-btn" href="servicios.jsp">Servicios</a>
  </nav>

  <header class="hero">
    <div class="hero-bg"></div>
    <div class="hero-overlay"></div>
    <div class="hero-content">
      <h1 class="brand">Carolina Mueblería Conocoto</h1>
      <p class="tagline">Diseño, calidad y confort para tu hogar</p>
    </div>
 </header>

  <nav class="categories">
    <a class="cat-btn" href="camas.jsp">Camas</a>
    <a class="cat-btn" href="colchones.jsp">Colchones</a>
    <a class="cat-btn" href="index.jsp">Página Principal</a>
    <a class="cat-btn" href="salas.jsp">Salas</a>
    <a class="cat-btn" href="comedor.jsp">Comedores</a>
  </nav>

  <br><br><br>
  
  <h2 style="color: white;">Mascota</h2>
	<img src="imagen3D/pro1.gif" alt="Animación simple" style="width:200px; height:auto;">

  <jsp:include page="carrusel.jsp" />

  <main class="gallery">
    <!-- DESTACADAS -->
    <section class="block">
	  <h2>Destacadas</h2>
	  <div class="grid">
	    <div class="card has-info" style="--img:url('../imagenes/cama.jpg');">
	      <div class="card-info">
	        <span class="card-title">Cama Moderna</span>
	        <span class="card-price">$480</span>
	      </div>
	    </div>
	
	    <div class="card has-info" style="--img:url('../imagenes/espejo.jpg');">
	      <div class="card-info">
	        <span class="card-title">Espejo Decorativo</span>
	        <span class="card-price">$95</span>
	      </div>
	    </div>
	
	    <div class="card has-info" style="--img:url('../imagenes/sala2.jpg');">
	      <div class="card-info">
	        <span class="card-title">Sala Esquinera</span>
	        <span class="card-price">$890</span>
	      </div>
	    </div>
	  </div>
	</section>

	<!-- CAMAS -->
	<section class="block">
	  <h2>Camas</h2>
	  <div class="grid">
	    <div class="card has-info" style="--img:url('../imagenes/cama.jpg');">
	      <div class="card-info">
	        <span class="card-title">Cama Queen Size</span>
	        <span class="card-price">$520</span>
	      </div>
	    </div>
	    <div class="card has-info" style="--img:url('../imagenes/cama1.jpg');">
	      <div class="card-info">
	        <span class="card-title">Cama Matrimonial</span>
	        <span class="card-price">$460</span>
	      </div>
	    </div>
	    <div class="card has-info" style="--img:url('../imagenes/cama2.jpg');">
	      <div class="card-info">
	        <span class="card-title">Cama Individual</span>
	        <span class="card-price">$380</span>
	      </div>
	    </div>
	  </div>
	</section>
	
	<!-- COLCHONES -->
	<section class="block">
	  <h2>Colchones</h2>
	  <div class="grid">
	    <div class="card has-info" style="--img:url('../imagenes/col1.jpg');">
	      <div class="card-info">
	        <span class="card-title">Colchón Ortopédico</span>
	        <span class="card-price">$250</span>
	      </div>
	    </div>
	    <div class="card has-info" style="--img:url('../imagenes/col2.jpg');">
	      <div class="card-info">
	        <span class="card-title">Colchón Premium</span>
	        <span class="card-price">$310</span>
	      </div>
	    </div>
	    <div class="card has-info" style="--img:url('../imagenes/col3.jpg');">
	      <div class="card-info">
	        <span class="card-title">Colchón Estándar</span>
	        <span class="card-price">$190</span>
	      </div>
	    </div>
	  </div>
	</section>
	
	<!-- COMEDORES -->
	<section class="block">
	  <h2>Comedores</h2>
	  <div class="grid">
	    <div class="card has-info" style="--img:url('../imagenes/sala.jpg');">
	      <div class="card-info">
	        <span class="card-title">Comedor 4 puestos</span>
	        <span class="card-price">$560</span>
	      </div>
	    </div>
	    <div class="card has-info" style="--img:url('../imagenes/sala2.jpg');">
	      <div class="card-info">
	        <span class="card-title">Comedor 6 puestos</span>
	        <span class="card-price">$690</span>
	      </div>
	    </div>
	    <div class="card has-info" style="--img:url('../imagenes/sala3.jpg');">
	      <div class="card-info">
	        <span class="card-title">Comedor de Lujo</span>
	        <span class="card-price">$850</span>
	      </div>
	    </div>
	  </div>
	</section>
	
	<!-- SALAS -->
	<section class="block">
	  <h2>Salas</h2>
	  <div class="grid">
	    <div class="card has-info" style="--img:url('../imagenes/lol1.jpg');">
	      <div class="card-info">
	        <span class="card-title">Sala Clásica</span>
	        <span class="card-price">$700</span>
	      </div>
	    </div>
	    <div class="card has-info" style="--img:url('../imagenes/lol2.jpg');">
	      <div class="card-info">
	        <span class="card-title">Sala Minimalista</span>
	        <span class="card-price">$820</span>
	      </div>
	    </div>
	    <div class="card has-info" style="--img:url('../imagenes/lol3.jpg');">
	      <div class="card-info">
	        <span class="card-title">Sala Moderna</span>
	        <span class="card-price">$950</span>
	      </div>
	    </div>
	  </div>
	</section>
  </main>

  <br><br>

  <div style="display: flex; justify-content: center; align-items: center;">
    <model-viewer 
      src="imagen3D/toy.glb"
      ar 
      ar-scale="fixed" 
      camera-controls 
      touch-action="pan-y"
      alt="Modelo 3D"
      shadow-intensity="2"
      skybox-image="imagenes/fon5.jpg"
      skybox-height="0.8m"
      camera-orbit="0deg 75deg 2.8m"
      min-camera-orbit="auto auto 2m"
      max-camera-orbit="auto 90deg 3.5m"
      scale="0.2 0.2 0.2"
      style="width: 500px; height: 500px;">
    </model-viewer>
  </div>

  <footer class="mt-5 text-center">
    <section class="ubicacion">
      <h2 style="text-align:center; margin-bottom:1rem; color:white;">Encuéntranos</h2>
      <div style="display:flex; justify-content:center;">
        <iframe 
          src="https://www.google.com/maps/d/u/0/embed?mid=10XIGBjbslqj4OLA2rEDNIZCVL53sn20&ehbc=2E312F" 
          width="640" height="480" 
          style="border:0; border-radius:12px; box-shadow:0 4px 20px rgba(0,0,0,0.5);" 
          allowfullscreen="" 
          loading="lazy">
        </iframe>
      </div>  
    </section>

    <footer class="footer">
      <p>© <span id="year"></span> Carolina Mueblería Conocoto — Todos los derechos reservados</p>
      <ul>
         <li><a href="https://www.facebook.com/share/1Ao6fPUWbh/">Facebook</a></li>
         <li><a href="https://www.instagram.com/dav_.lies?igsh=bDFnb3NhMmsxajY2">Instagram</a></li>
         <li><a href="https://x.com/hiltonhotels?lang=en">Twitter</a></li>
      </ul>
    </footer>
  </footer>

  <script>
    document.getElementById('year').textContent = new Date().getFullYear();
  </script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
  
</body>
</html>
