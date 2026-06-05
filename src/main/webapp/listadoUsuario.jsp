<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="Entidades.Usuario" %>

<%
    ArrayList<Usuario> lista = (ArrayList<Usuario>) request.getAttribute("lista");
    if (lista == null) {
        response.sendRedirect("Gestionar?accion=Usuario&estado=1");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Listado de Usuarios</title>

    <!-- BOOTSTRAP -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-4">

    <h2 class="text-center mb-4">Listado de Usuarios</h2>
<a href="nuevoUsuario.jsp" class="btn btn-outline-dark mb-3">
            + Agregar Usuarios
        </a>
    <div class="row mb-3">

        <!-- BUSCAR -->
        <div class="col-md-6">
            <form action="Gestionar" method="get" class="d-flex">
                <input type="hidden" name="accion" value="BuscarUsuario">
                <input type="text" name="texto" class="form-control me-2"
                       placeholder="Buscar por username">
                <button class="btn btn-primary">Buscar</button>
            </form>
        </div>

        <!-- FILTRO ESTADO -->
        <div class="col-md-6 text-end">
            <form action="Gestionar" method="get" class="d-inline-flex">
                <input type="hidden" name="accion" value="Usuario">
                <select name="estado" class="form-select me-2">
                    <option value="1">Activos</option>
                    <option value="0">Inactivos</option>
                </select>
                <button class="btn btn-secondary">Filtrar</button>
            </form>
        </div>

    </div>

    <table class="table table-bordered table-hover text-center align-middle">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Username</th>
                <th>Rol</th>
                <th>Estado</th>
                <th>Acción</th>
            </tr>
        </thead>

        <tbody>
        <%
            for (Usuario u : lista) {
        %>
            <tr>
                <td><%= u.getId_usuario() %></td>
                <td><%= u.getUsername() %></td>
                <td><%= u.getRol() %></td>
                <td>
                    <span class="badge <%= u.getEstado()==1 ? "bg-success" : "bg-danger" %>">
                        <%= u.getEstado()==1 ? "Activo" : "Inactivo" %>
                    </span>
                </td>
                <td>
                <a class="btn btn-sm btn-warning"
   href="editarUsuario.jsp?id=<%= u.getId_usuario() %>">
   Editar
</a>
                
                    <a class="btn btn-sm <%= u.getEstado()==1 ? "btn-danger" : "btn-success" %>"
                       href="CambiarEstado?tabla=usuario&campo=id_usuario&id=<%=u.getId_usuario()%>&estado=<%= u.getEstado()==1?0:1 %>">
                        <%= u.getEstado()==1 ? "Desactivar" : "Activar" %>
                    </a>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
<div class="text-center mt-3">
        <a href="index.jsp" class="btn btn-secondary">
             Volver al inicio
        </a>
    </div>
</div>

</body>
</html>
