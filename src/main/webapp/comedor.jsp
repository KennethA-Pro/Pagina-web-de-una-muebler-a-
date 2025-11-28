<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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

</head>
<body>
	
  <header class="hero">
    <!-- TODO: Reemplaza la URL por tu imagen de encabezado -->
    <div class="hero-bg" style="--hero-img: url('img/encabezado.jpg');"></div>
    <div class="hero-overlay"></div>
    <div class="hero-content">
      <h1 class="brand">Carolina Mueblería Conocoto</h1>
      <p class="tagline">Diseño, calidad y confort para tu hogar</p>
    </div>
 </header>

  <nav class="categories">
    <a class="cat-btn" href="camas.jsp" aria-label="Ir a camas">Camas</a>
    <a class="cat-btn" href="colchones.jsp" aria-label="Ir a mesas">Colchones</a>
    <a class="cat-btn" href="index.jsp" aria-label="Ir a comedores">Pagina Principal</a>
    <a class="cat-btn" href="salas.jsp" aria-label="Ir a salas">Salas</a>
    <a class="cat-btn" href="comedor.jsp" aria-label="Ir a comedores">Comedores</a>
  </nav>
  	</br>
  	</br>
  	</br>
  	

<main class="gallery">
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
  </main>

<section class="block">
      <h2>Comedores</h2>
      <div class="grid">
        <model-viewer class="card"
          src="imagen3D/comedor.glb"
          alt="Comedor 3D"
          camera-controls auto-rotate shadow-intensity="1" exposure="1"
          ar ar-modes="webxr scene-viewer quick-look" loading="lazy">
        </model-viewer>

        <model-viewer class="card"
          src="imagen3D/silla.glb"
          alt="Silla 3D"
          camera-controls auto-rotate shadow-intensity="1" exposure="1"
          ar ar-modes="webxr scene-viewer quick-look" loading="lazy">
        </model-viewer>

        <model-viewer class="card"
          src="imagen3D/mesa.glb"
          alt="Juego de sillas 3D"
          camera-controls auto-rotate shadow-intensity="1" exposure="1"
          ar ar-modes="webxr scene-viewer quick-look" loading="lazy">
        </model-viewer>
      </div>
    </section>
	
  <footer class="footer">
    <p>© <span id="year"></span> Carolina Mueblería Conocoto — Todos los derechos reservados</p>
  </footer>

  <script>
    // Año dinámico
    document.getElementById('year').textContent = new Date().getFullYear();
  </script>
  
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>