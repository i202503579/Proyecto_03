<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tambo</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
    .bg-amarillo {
        background-color: #FFFF00; 
    }
    .text-morado {
        color: #6f42c1; 
		font-weight: 700;
    }
    
    .text-1{
    	font-weight: 700;
    	color: #6f42c1;
    	background-color: #E5F213
    }
     .text-2 {
    	font-weight: 700;
    	color: #E5F213;
    	 background-color: #6f42c1
    }
    .footer-tambo {
    background-color: #FFF112;
    border-top: 4px solid #6f42c1;
}

.footer-title {
    font-weight: 700;
    color: #6f42c1;
    margin-bottom: 15px;
    letter-spacing: 1px;
}

.footer-list {
    list-style: none;
    padding: 0;
}

.footer-list li {
    margin-bottom: 8px;
}

.footer-list a {
    text-decoration: none;
    color: #000;
    font-weight: 500;
}

.footer-list a:hover {
    text-decoration: underline;
    color: #6f42c1;
}

.footer-logo {
    max-width: 180px;
}

.footer-copy {
    font-size: 13px;
    color: #333;
}

 
</style>

</head>
<body class="bg-light d-flex flex-column min-vh-100">

<div class="container mt-5 flex-grow-1">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-sm">
                <div class="card-header bg-amarillo text-center">
                    <h3 class="mb-0 text-morado">Tambo</h3>
                </div>

                <div class="card-body">

                    <form action="Gestionar" method="post">

                        <table class="table table-borderless">
                            <tr>
                                <td colspan="2" class="text-center">
                                    <input type="submit" value="Producto" name="accion" class="text-1">
                                    <input type="submit" value="Proveedor" name="accion" class="text-2">
                                    <input type="submit" value="Cliente" name="accion" class="text-1">
                                    <input type="submit" value="Venta" name="accion" class="text-2">
                                    <%
Entidades.Usuario u = (Entidades.Usuario) session.getAttribute("usuario");
if (u != null && u.getRol().equals("ADMIN")) {
%>

<tr>
    <td colspan="2" class="text-center mt-3">
        <hr>
        <span class="fw-bold text-morado">Administración</span><br><br>
        <a href="listadoUsuario.jsp" class="btn btn-outline-dark">
            + Gestionar Usuarios
        </a>
    </td>
</tr>

<%
}
%>
                                    
                                </td>
                            </tr>
                        </table>

                    </form>

                </div>
            </div>

        </div>
    </div>
</div>
  <footer class="footer-tambo mt-auto">
    <div class="container py-5">

        <div class="row">

            <!-- Columna 1 -->
            <div class="col-md-4 mb-4">
                <h6 class="footer-title">SÍGUENOS</h6>
                <ul class="footer-list">
                    <li><a href="https://www.instagram.com/tiendas_tambo/" target="_blank">Instagram</a></li>
                    <li><a href="https://www.facebook.com/PractitiendasTambo" target="_blank">Facebook</a></li>
                    <li><a href="https://www.tiktok.com/@tiendas_tambo" target="_blank">TikTok</a></li>
                </ul>
            </div>

            <!-- Columna 2 -->
            <div class="col-md-4 mb-4">
                <h6 class="footer-title">CONÓCENOS</h6>
                <ul class="footer-list">
                    <li><a href="#">Zonas de despacho</a></li>
                    <li><a href="#">Trabaja con nosotros</a></li>
                    <li><a href="#">Términos y condiciones</a></li>
                    <li><a href="#">Política de privacidad</a></li>
                </ul>
            </div>

            <!-- Columna 3 -->
            <div class="col-md-4 text-center">
                <img src="img/tambo.png" alt="Tambo" class="footer-logo">
                <p class="footer-copy mt-3">
                    © 2025 Tambo Perú<br>
                    Proyecto académico
                </p>
            </div>

        </div>
    </div>
</footer>


</body>
</html>
