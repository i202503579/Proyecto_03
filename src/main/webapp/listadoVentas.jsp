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
List<Venta> lista = (List<Venta>) request.getAttribute("lista");
if (lista == null) {
    Dao dao = new Dao();
    lista = dao.listarVentaPorEstado(1);
}
double totalGeneral = 0;
for (Venta v : lista) {
    if (v.getEstado() == 1) {
        totalGeneral += v.getTotal();
    }
}
%>

<div class="container mt-4">
    <h2 class="text-center mb-4">Listado de Ventas</h2>
<a href="generarVenta.jsp" class="btn btn-success mb-3">
           	Generar Venta
        </a>
        <form action="Gestionar" method="get" class="d-flex mb-3">
    <input type="hidden" name="accion" value="BuscarVenta">
    <input type="number" name="idVenta" class="form-control me-2"
           placeholder="ID Venta">
    <button class="btn btn-success">Buscar</button>
</form>
        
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
                            <span class="badge bg-success">Activa</span>
                    </td>
                    <td>
                        <a href="listadoDetalleVenta.jsp?idVenta=<%= v.getId_venta() %>" 
                           class="btn btn-sm btn-primary">
                           Ver Detalle
                        </a>
                    </td>
                    <td>
                    <a href="CambiarEstado?tabla=venta&campo=id_venta&id=<%=v.getId_venta()%>&estado=0"
   class="btn btn-sm btn-danger">
   Anular
</a>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
        <div class="row mt-4">
        <div class="col-md-4 mx-auto">
            <div class="card text-center shadow">
                <div class="card-header bg-dark text-white">
                    Total General de Ventas
                </div>
                <div class="card-body">
                    <h4 class="card-title text-success">
                        S/. <%= String.format("%.2f", totalGeneral) %>
                    </h4>
                </div>
            </div>
        </div>
    </div>
        
        <div class="text-center mt-3">
        <a href="index.jsp" class="btn btn-secondary">
             Volver al inicio
        </a>
        <a href="listadoVentaInactivo.jsp" class="btn btn-danger">Ver Inactivos</a>
    </div>
    </div>
</div>

</body>
</html>
