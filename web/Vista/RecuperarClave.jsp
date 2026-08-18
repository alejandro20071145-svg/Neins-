<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="Controlador.UsuariosDAO, Modelo.Usuarios"%>

<%!
    private String h(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    String error = null;

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String correo = request.getParameter("correo");
        UsuariosDAO dao = new UsuariosDAO();
        Usuarios usuario = dao.buscarPorCorreo(correo);
        if (usuario == null) {
            error = "No encontramos ninguna cuenta con ese correo.";
        } else {
            session.invalidate();
            session = request.getSession(true);
            session.setAttribute("clave_vencida_id_usuario", usuario.getId_usuarios());
            session.setAttribute("clave_vencida_correo", usuario.getCorreo());
            response.sendRedirect(request.getContextPath() + "/Vista/CambiarClave.jsp?recuperar=1");
            return;
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Recuperar Contraseña — Una Pa' La Sed</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../Estilos/global.css">
    <link rel="stylesheet" href="../Estilos/global.css">
    <style>
        :root{--bg:#070604;--gold:#f6c745;--gold-hi:#ffe58a;--text:#fff7df;--muted:#c8bd9d;--line:rgba(246,199,69,.28)}
        *{box-sizing:border-box} body{min-height:100vh!important;margin:0!important;display:grid!important;place-items:center!important;padding:24px!important;background:linear-gradient(180deg,rgba(7,6,4,.82),rgba(7,6,4,.94)),url('../Imagenes/promo-premium.jpg') center/cover!important;color:var(--text)!important;font-family:'DM Sans',Inter,sans-serif!important}
        .form-container{width:min(100%,470px)!important;margin:0!important;padding:36px!important;text-align:center!important;background:linear-gradient(180deg,rgba(21,18,11,.96),rgba(12,10,6,.94))!important;border:1px solid var(--line)!important;border-radius:16px!important;box-shadow:0 28px 90px rgba(0,0,0,.62)!important}.form-container h1{margin:0 0 8px!important;font:700 32px 'Playfair Display',serif!important;color:var(--text)!important}.subtitle{margin:0!important;color:var(--muted)!important}.divider{display:flex!important;align-items:center!important;gap:12px!important;margin:28px 0 22px!important;color:var(--gold)!important;font-size:11px!important;font-weight:700!important;letter-spacing:1.7px!important;text-transform:uppercase!important}.divider:before,.divider:after{content:'';height:1px;flex:1;background:var(--line)}.form-group{text-align:left!important;margin-bottom:18px!important}.form-group label{display:block!important;margin-bottom:7px!important;color:var(--muted)!important;font-size:13px!important}.form-group input{width:100%!important;padding:13px!important;border:1px solid var(--line)!important;border-radius:9px!important;background:#090806!important;color:var(--text)!important;font:inherit!important}.btn-primary{display:block!important;width:100%!important;padding:14px!important;border:0!important;border-radius:9px!important;background:linear-gradient(135deg,var(--gold-hi),var(--gold))!important;color:#151105!important;font-weight:800!important;cursor:pointer!important}.back-link{margin-top:22px!important}.back-link a{color:var(--gold)!important;text-decoration:none!important;font-size:13px!important}.alert{margin:0 0 18px!important;padding:12px!important;border-radius:9px!important}.alert-error{border:1px solid rgba(224,112,96,.45)!important;background:rgba(224,112,96,.12)!important;color:#ffb7ab!important}
    </style>
</head>
<body>

<div class="form-container">

    <!-- Marca -->
    <div style="margin-bottom:28px;">
        <div style="width:56px;height:56px;margin:0 auto 14px;background:linear-gradient(135deg,rgba(212,175,55,.15),rgba(212,175,55,.05));border:1px solid rgba(212,175,55,.3);border-radius:16px;display:flex;align-items:center;justify-content:center;font-size:1.6rem;box-shadow:0 8px 24px rgba(212,175,55,.12);">
            🔑
        </div>
        <h1>Recuperar Contraseña</h1>
        <p class="subtitle">Cartera Digital</p>
    </div>

    <div class="divider"><span>Verificación</span></div>

    <!-- Error -->
    <% if (error != null) { %>
        <div class="alert alert-error">✕ &nbsp;<%= h(error) %></div>
    <% } %>

    <!-- Formulario -->
    <form method="post" id="recover-form">
        <div class="form-group">
            <label for="correo">Correo electrónico</label>
            <input type="email" name="correo" id="correo"
                   placeholder="usuario@correo.com"
                   required autocomplete="email">
        </div>

        <button type="submit" class="btn-primary" id="btn-submit">
            Continuar
        </button>
    </form>

    <!-- Volver -->
    <div class="back-link">
        <a href="../index.html">&larr; Volver al inicio</a>
    </div>

</div>

<script>
    document.getElementById('recover-form') && document.getElementById('recover-form').addEventListener('submit', function () {
        var btn = document.getElementById('btn-submit');
        if (btn) { btn.textContent = 'Buscando…'; btn.classList.add('loading'); }
    });
</script>

    <script src="../Scripts/premium-ui.js"></script>
</body>
</html>
