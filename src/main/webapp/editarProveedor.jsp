<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="Dao.Dao, Entidades.Proveedor" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    Dao dao = new Dao();
    Proveedor p = dao.buscarProveedorPorId(id);
%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Editar Proveedor</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow">
                <div class="card-header bg-warning text-dark text-center">
                    <h4>Editar Proveedor</h4>
                </div>

                <div class="card-body">

                    <form action="Gestionar" method="post">
                        <input type="hidden" name="accion" value="ActualizarProveedor">
                        <input type="hidden" name="id" value="<%= p.getId_proveedor() %>">

                        <div class="mb-3">
                            <label class="form-label">Nombre</label>
                            <input type="text" name="nombre" class="form-control"
                                   value="<%= p.getNombre() %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">RUC</label>
                            <input type="text" name="ruc" class="form-control"
                                   value="<%= p.getRuc() %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Teléfono</label>
                            <input type="text" name="telefono" class="form-control"
                                   value="<%= p.getTelefono() %>">
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="listarProveedor.jsp" class="btn btn-secondary">⬅ Volver</a>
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
