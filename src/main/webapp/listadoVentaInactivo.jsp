<%@ page import="java.util.List, Entidades.Venta, Dao.Dao" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Ventas</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%
Dao dao = new Dao();
List<Venta> lista = dao.listarVentaPorEstado(0);
%>

<div class="container mt-4">
    <h2 class="text-center mb-4">Listado de Ventas</h2>

    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered text-center align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID Venta</th>
                    <th>Fecha</th>
                    <th>Total</th>
                    <th>ID Cliente</th>
                    <th>Estado</th>
                    <th>Detalle</th>
                    <th>Cambiar Estado</th>
                </tr>
            </thead>
            <tbody>
                <% for (Venta v : lista) { %>
                <tr>
                    <td><%= v.getId_venta() %></td>
                    <td><%= v.getFecha() %></td>
                    <td>S/ <%= v.getTotal() %></td>
                    <td><%= v.getId_cliente() %></td>
                    <td>                       
                            <span class="badge bg-danger">Anulado</span>
                    </td>
                    <td>
                        <a href="listadoDetalleVenta.jsp?idVenta=<%= v.getId_venta() %>" 
                           class="btn btn-sm btn-primary">
                           Ver Detalle
                        </a>
                    </td>
                    <td>
                    <a href="CambiarEstado?tabla=venta&campo=id_venta&id=<%=v.getId_venta()%>&estado=1"
   class="btn btn-success btn-sm">
   Activar
</a>
 </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <div class="text-center mt-3">
        <a href="index.jsp" class="btn btn-secondary">
             Volver al inicio
        </a>
        <a href="listadoVentas.jsp" class="btn btn-success">Ver Activos</a>
    </div>
    </div>
</div>

</body>
</html>
