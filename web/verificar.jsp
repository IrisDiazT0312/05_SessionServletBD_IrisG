<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Verificar Correo</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>
    <body>
        <div class="verificacion">
            <h2>Verifica tu correo</h2>
            
            <p>Enviamos un código de 6 dígitos a tu correo. Ingrésalo abajo para activar tu cuenta.</p>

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

            <%
                String correo = (request.getAttribute("correo") != null)
                        ? (String) request.getAttribute("correo") : "";
            %>

            <form method="post" action="SVerificar">
                <input type="hidden" name="accion"      value="Confirmar" />
                <input type="email"  name="tfCorreo"    value="<%= correo %>" placeholder="Correo electrónico" required />
                <input type="text"   name="tfCodigo"                          placeholder="Código de 6 dígitos" maxlength="6" required />
                <input type="submit"                    value="Confirmar" />
            </form>

            <form method="post" action="SVerificar">
                <input type="hidden" name="accion"      value="Reenviar" />
                <input type="hidden" name="tfCorreo"    value="<%= correo %>" />
                <input type="submit"                    value="Reenviar código" />
            </form>
        </div>
    </body>
</html>