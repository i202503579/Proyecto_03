<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">

<title>Login - Sistema Tambo</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, Helvetica, sans-serif;
        background: linear-gradient(120deg, #4e73df, #1cc88a);
        height: 100vh;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .login-box {
        background: #ffffff;
        width: 350px;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }

    .login-box h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }

    .login-box input {
        width: 100%;
        padding: 10px;
        margin-bottom: 15px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
    }

    .login-box input:focus {
        outline: none;
        border-color: #4e73df;
    }

    .login-box button {
        width: 100%;
        padding: 10px;
        background: #4e73df;
        border: none;
        color: #fff;
        font-size: 15px;
        border-radius: 5px;
        cursor: pointer;
        transition: background 0.3s;
    }

    .login-box button:hover {
        background: #2e59d9;
    }

    .login-box .footer {
        margin-top: 15px;
        text-align: center;
        font-size: 13px;
        color: #777;
    }

    .error {
        color: red;
        text-align: center;
        margin-bottom: 10px;
        font-size: 14px;
    }
</style>

</head>
<body>

<div class="login-box">

    <h2>Ingreso al Sistema</h2>

    <%
        String error = request.getParameter("error");
        if (error != null) {
    %>
        <div class="error">Usuario o contraseña incorrectos</div>
    <%
        }
    %>

    <form action="Login" method="post">
        <input type="text" name="username" placeholder="Usuario" required>
        <input type="password" name="password" placeholder="Contraseña" required>
        <button type="submit">Ingresar</button>
    </form>

    <div class="footer">
        Sistema de Gestión - Tambo
    </div>

</div>

</body>
</html>
