<%@ page import="java.util.List, Entidades.Producto, Dao.Dao" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Productos Inactivos</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%
Dao dao = new Dao();
/* SOLO PRODUCTOS INACTIVOS */
List<Producto> lista = dao.listarProductoPorEstado(0);
%>

<div class="container mt-4">

    <h2 class="text-center mb-4 text-danger">Listado de Productos Inactivos</h2>

    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered align-middle text-center">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Precio</th>
                    <th>Categoría</th>
                    <th>Stock</th>
                    <th>Estado</th>
                    <th>Cambiar Estado</th>
                </tr>
            </thead>

            <tbody>
            <%
                if (lista == null || lista.isEmpty()) {
            %>
                <tr>
                    <td colspan="6" class="text-muted">No hay productos inactivos</td>
                </tr>
            <%
                } else {
                    for (Producto p : lista) {
            %>
                <tr>
                    <td><%= p.getId_producto() %></td>
                    <td><%= p.getNombre() %></td>
                    <td>S/ <%= p.getPrecio() %></td>
                    <td><%= p.getCategoria() %></td>
                    <td><%= p.getStock() %></td>
                    <td>
                        <span class="badge bg-danger">Inactivo</span>
                    </td>
                    <td>
                    <a href="CambiarEstado?tabla=producto&campo=id_producto&id=<%=p.getId_producto()%>&estado=1"
   class="btn btn-success btn-sm">
   Activar
</a>
                    
                    </td>
                </tr>
            <%
                    }
                }
            %>
            </tbody>

        </table>
    </div>

    <div class="text-center mt-3">
        <a href="listadoProducto.jsp" class="btn btn-success">
            Ver Activos
        </a>
        <a href="index.jsp" class="btn btn-secondary">
            Volver al inicio
        </a>
    </div>

</div>

</body>
</html>
