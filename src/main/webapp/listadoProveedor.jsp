<%@ page import="java.util.List, Entidades.Proveedor, Dao.Dao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Proveedores Activos</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

</head>
<body class="bg-light">

<%
List<Proveedor> lista = (List<Proveedor>) request.getAttribute("lista");

if (lista == null) {
    Dao dao = new Dao();
    lista = dao.listarProveedorPorEstado(1);
}
%>
	<div class="container mt-4">
		<h3 class="text-center">Proveedores Activos</h3>
	<a href="nuevoProveedor.jsp" class="btn btn-success mb-3">
    + Nuevo Proveedor
</a>
<form action="Gestionar" method="get" class="d-flex mb-3">
    <input type="hidden" name="accion" value="BuscarProveedor">
    <input type="text" name="ruc" class="form-control me-2"
           placeholder="Buscar proveedor">
    <button class="btn btn-success">Buscar</button>
</form>
		<table class="table table-bordered table-hover text-center">
			<thead class="table-dark">
				<tr>
					<th>ID</th>
					<th>Nombre</th>
					<th>RUC</th>
					<th>Telefono</th>
					<th>Estado</th>
					<th>Cambiar Estado</th>
					<th>Editar Proveedor</th>
				</tr>
			</thead>
			<tbody>
				<%
				for (Proveedor p : lista) {
				%>
				<tr>
					<td><%=p.getId_proveedor()%></td>
					<td><%=p.getNombre()%></td>
					<td><%=p.getRuc()%></td>
					<td><%=p.getTelefono()%></td>
					<td><span class="badge bg-success">Activo</span></td>
					<td>
                    <a href="CambiarEstado?tabla=proveedor&campo=id_proveedor&id=<%=p.getId_proveedor()%>&estado=0"
   class="btn btn-danger btn-sm">
   Desactivar
</a>
 </td>
 <td>
<a href="editarProveedor.jsp?id=<%= p.getId_proveedor() %>" 
   class="btn btn-warning btn-sm">
   ✏ Editar
</a>

</td>
				</tr>
				<%
				}
				%>
			</tbody>
		</table>
		<div class="text-center mt-3">
			<a href="index.jsp" class="btn btn-secondary"> Volver al inicio </a>
			<a href="listadoProveedorInactivo.jsp" class="btn btn-danger">Ver
				Inactivos</a>
		</div>
	</div>
</body>
</html>
