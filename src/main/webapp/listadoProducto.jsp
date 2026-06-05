<%@ page import="java.util.List, Entidades.Producto, Dao.Dao" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Listado de Productos</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">
<%
List<Producto> lista = (List<Producto>) request.getAttribute("lista");

if (lista == null) {
    Dao dao = new Dao();
    lista = dao.listarProductoPorEstado(1);
}
%>



<div class="container mt-4">

    <h2 class="text-center mb-4">Listado de Productos Activos</h2>
	<a href="nuevoProducto.jsp" class="btn btn-success mb-3">
    + Nuevo Producto
</a>
	<form action="Gestionar" method="get" class="mb-3">
    <input type="hidden" name="accion" value="BuscarProducto">
    <input type="text" name="nombre" class="form-control"
           placeholder="Buscar producto...">
</form>
	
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
                    <th>Editar Producto</th>
                </tr>
            </thead>

            <tbody>
            <%
                if (lista == null || lista.isEmpty()) {
            %>
                <tr>
                    <td colspan="6" class="text-muted">No hay productos activos</td>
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
                        <span class="badge bg-success">Activo</span>
                    </td>
                    <td>
                    <a href="CambiarEstado?tabla=producto&campo=id_producto&id=<%=p.getId_producto()%>&estado=0"
   class="btn btn-sm btn-danger">
   Desactivar
</a>
</td>
<td>
<a href="editarProducto.jsp?id=<%= p.getId_producto() %>" 
   class="btn btn-warning btn-sm">
   ✏ Editar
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
        <a href="index.jsp" class="btn btn-secondary">
            Volver al inicio
        </a>
        <a href="listarProductosInactivos.jsp" class="btn btn-danger">
            Ver Inactivos
        </a>
    </div>

</div>

</body>
</html>
