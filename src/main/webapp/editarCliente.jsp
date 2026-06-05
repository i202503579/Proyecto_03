<%@ page import="Dao.Dao, Entidades.Cliente" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    Dao dao = new Dao();
    Cliente c = dao.buscarClientePorId(id);
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Editar Cliente</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow">
                <div class="card-header bg-warning text-dark text-center">
                    <h4>Editar Cliente</h4>
                </div>

                <div class="card-body">

                    <form action="Gestionar" method="post">
                        <input type="hidden" name="accion" value="ActualizarCliente">
                        <input type="hidden" name="id" value="<%= c.getId_cliente() %>">

                        <div class="mb-3">
                            <label class="form-label">Nombre</label>
                            <input type="text" name="nombre" class="form-control"
                                   value="<%= c.getNombre() %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">DNI</label>
                            <input type="text" name="dni" class="form-control"
                                   value="<%= c.getDni() %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Teléfono</label>
                            <input type="text" name="telefono" class="form-control"
                                   value="<%= c.getTelefono() %>">
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="listadoCliente.jsp" class="btn btn-secondary">⬅ Volver</a>
                            <button type="submit" class="btn btn-success">💾 Guardar</button>
                        </div>

                    </form>

                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
