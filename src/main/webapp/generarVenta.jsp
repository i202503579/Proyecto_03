<%@ page import="java.util.List, Entidades.Cliente, Entidades.Producto, Dao.Dao" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Generar Venta</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%
Dao dao = new Dao();
List<Cliente> clientes = dao.listarClientePorEstado(1);
List<Producto> productos = dao.listarProductoPorEstado(1);
%>

<div class="container mt-4">

    <h2 class="text-center mb-4">Generar Venta</h2>

    <form action="GenerarVentas" method="post">

        <!-- CLIENTE -->
        <div class="mb-3">
            <label class="form-label">Cliente</label>
            <select name="idCliente" class="form-select" required>
                <option value="">Seleccione un cliente</option>
                <% for (Cliente c : clientes) { %>
                    <option value="<%=c.getId_cliente()%>">
                        <%=c.getNombre()%>
                    </option>
                <% } %>
            </select>
        </div>

        <!-- PRODUCTOS -->
        <h5 class="mt-4">Productos</h5>

        <table class="table table-bordered table-hover text-center align-middle">
            <thead class="table-dark">
                <tr>
                    <th>Producto</th>
                    <th>Precio</th>
                    <th>Stock</th>
                    <th>Cantidad</th>
                </tr>
            </thead>
            <tbody>
                <% for (Producto p : productos) { %>
                <tr>
                    <td>
                        <%= p.getNombre() %>
                        <input type="hidden" name="idProducto" value="<%=p.getId_producto()%>">
                    </td>
                    <td>S/ <%= p.getPrecio() %></td>
                    <td><%= p.getStock() %></td>
                    <td>
                        <input type="number"
                               name="cantidad"
                               class="form-control"
                               min="0"
                               max="<%=p.getStock()%>"
                               value="0">
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>

        <div class="text-center mt-4">
            <button type="submit" class="btn btn-success">
                Generar Venta
            </button>
            <a href="index.jsp" class="btn btn-secondary ms-2">
                Cancelar
            </a>
        </div>

    </form>

</div>

</body>
</html>
