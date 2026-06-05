<%@ page import="java.util.List, Entidades.Cliente, Dao.Dao" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Clientes</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%
List<Cliente> lista = (List<Cliente>) request.getAttribute("lista");

if (lista == null) {
    Dao dao = new Dao();
    lista = dao.listarClientePorEstado(1);
}
%>

<div class="container mt-4">
    <h2 class="text-center mb-4">Listado de Clientes</h2>
<a href="nuevoUsuario.jsp" class="btn btn-success mb-3">
    + Nuevo Usuario
</a>
 <form action="Gestionar" method="get" class="d-flex mb-3">
                <input type="hidden" name="accion" value="BuscarCliente">
                <input type="text" name="dni" class="form-control me-2"
                       placeholder="Buscar cliente">
                <button class="btn btn-primary">Buscar</button>
            </form>
    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered text-center align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>DNI</th>
                    <th>Telefono</th>
                    <th>Estado</th>
                    <th>Cambiar Estado</th>
                    <th>Editar Cliente</th>
                </tr>
            </thead>
            <tbody>
                <% for (Cliente c : lista) { %>
                <tr>
                    <td><%= c.getId_cliente() %></td>
                    <td><%= c.getNombre() %></td>
                    <td><%= c.getDni() %></td>
                    <td><%= c.getTelefono() %></td>
                    <td>
                            <span class="badge bg-success">Activo</span>
                    </td>
                    <td>
                    <a href="CambiarEstado?tabla=cliente&campo=id_cliente&id=<%=c.getId_cliente()%>&estado=0"
   class="btn btn-danger btn-sm">
   Desactivar
</a>
 </td>
 <td>
<a href="editarCliente.jsp?id=<%= c.getId_cliente() %>" 
   class="btn btn-warning btn-sm">
   ✏ Editar
</a>

</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    <div class="text-center mt-3">
        <a href="index.jsp" class="btn btn-secondary">
             Volver al inicio
        </a>
        <a href="listadoClienteInactivo.jsp" class="btn btn-danger">Ver Inactivos</a>
    </div>
</div>

</body>
</html>
