<%@ page import="java.util.List, Entidades.Proveedor, Dao.Dao" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Proveedores</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<%
Dao dao = new Dao();
List<Proveedor> lista = dao.listarProveedorPorEstado(0);
%>

<div class="container mt-4">
    <h2 class="text-center mb-4">Listado de Proveedores</h2>

    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered text-center align-middle">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>RUC</th>
                    <th>Teléfono</th>
                    <th>Estado</th>
                    <th>Cambiar Estado</th>
                </tr>
            </thead>
            <tbody>
                <% for (Proveedor p : lista) { %>
                <tr>
                    <td><%= p.getId_proveedor() %></td>
                    <td><%= p.getNombre() %></td>
                    <td><%= p.getRuc() %></td>
                    <td><%= p.getTelefono() %></td>
                    <td>
                            <span class="badge bg-danger">Inactivo</span>
                    </td>
                    <td>
                    <a href="CambiarEstado?tabla=proveedor&campo=id_proveedor&id=<%=p.getId_proveedor()%>&estado=1"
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
        <a href="listadoProveedor.jsp" class="btn btn-success">Ver Activos</a>
    </div>
</div>

</body>
</html>
