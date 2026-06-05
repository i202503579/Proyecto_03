<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Nuevo Producto</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">
    <div class="card shadow">
        <div class="card-header bg-primary text-white text-center">
            <h4>Registrar Producto</h4>
        </div>

        <div class="card-body">
            <form action="Gestionar" method="post">

                <input type="hidden" name="accion" value="InsertarUsuario">

                <div class="mb-3">
                    <label>Username</label>
                    <input type="text" name="user" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label>Password</label>
                    <input type="text" name="password" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label>Rol</label>
                    <input type="text" name="rol" class="form-control">
                </div>


                <div class="text-center">
                    <button type="submit" class="btn btn-success">Guardar</button>
                    <a href="listadoUsuario.jsp" class="btn btn-secondary">Cancelar</a>
                </div>

            </form>
        </div>
    </div>
</div>

</body>
</html>
