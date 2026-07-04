<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>Iniciar Sesión</title>
<link rel="stylesheet" type="text/css" href="css/style.css">
</head>

<body>

<div class="tarjeta">

    <h2>Iniciar sesión</h2>

    <% if (request.getAttribute("error") != null) { %>
        <div class="error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <% if (request.getAttribute("mensaje") != null) { %>
        <div class="ok">
            <%= request.getAttribute("mensaje") %>
        </div>
    <% } %>

    <form method="post" action="SLogin">

        <input type="email"    name="tfCorreo"   placeholder="Correo electrónico" required>
        <input type="password" name="tfPassword" placeholder="Contraseña"         required>
        <input type="submit" value="Entrar">

    </form>

    <div class="footer">
        ¿No tienes cuenta?
        <a href="registro.jsp">Regístrate</a>
    </div>

</div>

</body>
</html>