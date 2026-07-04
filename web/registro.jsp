<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Registro de Usuario</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>

<div class="tarjeta">

    <h2>Crear cuenta</h2>

    <% if (request.getAttribute("error") != null) { %>
        <div class="error">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <form method="post" action="SRegistro">

        <input type="text"  name="tfNombre"          placeholder="Nombre(s)" required>
        <input type="text"  name="tfApellidoPaterno" placeholder="Apellido Paterno" required>
        <input type="text"  name="tfApellidoMaterno" placeholder="Apellido Materno" required>
        <input type="email" name="tfCorreo"          placeholder="Correo electrónico" required>
        
        <div class="campo-password">
            <input type="password" id="pass1" name="tfPassword" placeholder="Contraseña" required>
            <button type="button" class="btn-ver-password" onclick="togglePassword('pass1')">👀</button>
        </div>

        <div class="campo-password">
            <input type="password" id="pass2" name="tfPassword2" placeholder="Confirmar contraseña" required>
            <button type="button" class="btn-ver-password" onclick="togglePassword('pass2')">👀</button>
        </div>

        <input type="submit" value="Registrarme">
    </form>

    <div class="footer">
        ¿Ya tienes cuenta?
        <a href="login.jsp">Inicia sesión</a>
    </div>

</div>

<script>
function togglePassword(inputId) 
{
    var input = document.getElementById(inputId);
    
    if (input.type === "password") 
    {
        input.type = "text";
    } else {
        input.type = "password";
    }
}
</script>

</body>
</html>