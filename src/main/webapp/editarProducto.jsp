<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="Dao.Dao, Entidades.Producto" %>
<%
    String idParam = request.getParameter("id");

    if (idParam == null || idParam.isEmpty()) {
        response.sendRedirect("listarProducto.jsp");
        return;
    }

    int id = Integer.parseInt(idParam);
    Dao dao = new Dao();
    Producto p = dao.buscarProductoPorId(id);
%>


<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<title>Editar Producto</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow">
                <div class="card-header bg-warning text-dark text-center">
                    <h4 class="mb-0">Editar Producto</h4>
                </div>

                <div class="card-body">

                    <form action="Gestionar" method="post">
                        <input type="hidden" name="accion" value="ActualizarProducto">
                        <input type="hidden" name="id" value="<%= p.getId_producto() %>">

                        <div class="mb-3">
                            <label class="form-label">Nombre</label>
                            <input type="text" name="nombre" class="form-control"
                                   value="<%= p.getNombre() %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Precio</label>
                            <input type="number" step="0.01" name="precio"
                                   class="form-control"
                                   value="<%= p.getPrecio() %>" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Stock</label>
                            <input type="number" name="stock"
                                   class="form-control"
                                   value="<%= p.getStock() %>" required>
                        </div>

                        <div class="d-flex justify-content-between">
                            <a href="listadoProducto.jsp" class="btn btn-secondary">
                                ⬅ Volver
                            </a>

                            <button type="submit" class="btn btn-success">
                                💾 Guardar Cambios
                            </button>
                        </div>

                    </form>

                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
