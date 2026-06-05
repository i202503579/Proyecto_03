<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="Dao.Dao" %>
<%@ page import="Entidades.Usuario" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));
    Dao dao = new Dao();
    Usuario u = dao.buscarUsuarioPorId(id);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Editar Usuario</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">
<div class="container mt-4">

    <h3 class="text-center mb-4">Editar Usuario</h3>

    <form action="Gestionar" method="post" class="card p-4 shadow">

        <input type="hidden" name="accion" value="ActualizarUsuario">
        <input type="hidden" name="id" value="<%= u.getId_usuario() %>">

        <div class="mb-3">
            <label class="form-label">Username</label>
            <input type="text" name="username" class="form-control"
                   value="<%= u.getUsername() %>" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Rol</label>
            <select name="rol" class="form-select">
                <option value="admin" <%= u.getRol().equals("admin")?"selected":"" %>>Admin</option>
                <option value="empleado" <%= u.getRol().equals("empleado")?"selected":"" %>>Empleado</option>
            </select>
        </div>

        <div class="text-center">
            <button class="btn btn-success">Guardar</button>
            <a href="Gestionar?accion=Usuario&estado=1" class="btn btn-secondary">Cancelar</a>
        </div>

    </form>

</div>
</body>
</html>
