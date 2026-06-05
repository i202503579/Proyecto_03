<%@ page import="java.util.List, Entidades.DetalleVenta, Dao.Dao" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Detalle de Venta</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%
int idVenta = Integer.parseInt(request.getParameter("idVenta"));

Dao dao = new Dao();
List<DetalleVenta> lista = dao.listarDetalleVenta(idVenta);
%>

<div class="container mt-4">

    <h3 class="text-center mb-4">Detalle de Venta N° <%= idVenta %></h3>

    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered text-center align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID Detalle</th>
                    <th>Producto</th>
                    <th>Precio</th>
                    <th>Cantidad</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>
                <% for (DetalleVenta d : lista) { %>
                <tr>
                    <td><%= d.getId_detalle() %></td>
                    <td><%= d.getNombreProducto() %></td>
                    <td>S/ <%= d.getPrecio() %></td>
                    <td><%= d.getCantidad() %></td>
                    <td>S/ <%= d.getSubtotal() %></td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>

    <div class="text-center mt-3">
        <a href="listadoVentas.jsp" class="btn btn-secondary">
             Volver a Ventas
        </a>
    </div>

</div>

</body>
</html>
