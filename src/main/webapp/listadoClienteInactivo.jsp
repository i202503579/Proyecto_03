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
Dao dao = new Dao();
List<Cliente> lista = dao.listarClientePorEstado(0);
%>

<div class="container mt-4">
    <h2 class="text-center mb-4">Listado de Clientes</h2>

    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered text-center align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>DNI</th>
                    <th>Estado</th>
                    <th>Cambiar Estado</th>
                </tr>
            </thead>
            <tbody>
                <% for (Cliente c : lista) { %>
                <tr>
                    <td><%= c.getId_cliente() %></td>
                    <td><%= c.getNombre() %></td>
                    <td><%= c.getDni() %></td>
                    <td>
                            <span class="badge bg-danger">Inactivo</span>
                    </td>
                    <td>
                    <a href="CambiarEstado?tabla=cliente&campo=id_cliente&id=<%=c.getId_cliente()%>&estado=1"
   class="btn btn-success btn-sm">
   Activar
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
        <a href="listadoCliente.jsp" class="btn btn-success">Ver Activos</a>
    </div>
</div>

</body>
</html>
