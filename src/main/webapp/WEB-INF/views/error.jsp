<%--<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>--%>
<%--<%@ page isErrorPage="true" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="fr">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Erreur - To-Do List</title>--%>
<%--    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">--%>
<%--    <script src="https://unpkg.com/lucide@latest"></script>--%>
<%--</head>--%>
<%--<body>--%>
<%--    <div class="container">--%>
<%--        <div class="error-page">--%>
<%--            <h1>⚠️ Oups ! Une erreur s'est produite</h1>--%>
<%--            <p>Nous sommes désolés, mais une erreur inattendue s'est produite.</p>--%>
<%--            --%>
<%--            <div class="error-details">--%>
<%--                <h3>Détails de l'erreur :</h3>--%>
<%--                <p><strong>Code d'erreur :</strong> <%= pageContext.getErrorData().getStatusCode() %></p>--%>
<%--                <p><strong>URI demandée :</strong> <%= pageContext.getErrorData().getRequestURI() %></p>--%>
<%--                --%>
<%--                <% if (pageContext.getException() != null) { %>--%>
<%--                    <p><strong>Exception :</strong> <%= pageContext.getException().getMessage() %></p>--%>
<%--                <% } %>--%>
<%--            </div>--%>
<%--            --%>
<%--            <div class="error-actions">--%>
<%--                <a href="<%= request.getContextPath() %>/tasks" class="btn btn-primary">--%>
<%--                    🏠 Retour à l'accueil--%>
<%--                </a>--%>
<%--                <button onclick="history.back()" class="btn btn-secondary">--%>
<%--                    ← Retour en arrière--%>
<%--                </button>--%>
<%--            </div>--%>
<%--        </div>--%>
<%--    </div>--%>
<%--</body>--%>
<%--</html>--%>










<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Erreur - To-Do List</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>
<div class="container">
    <div class="error-page">
        <h1><i data-lucide="alert-octagon"></i> Oups ! Une erreur s'est produite</h1>
        <p>Une erreur inattendue est survenue.</p>

        <div class="error-details">
            <h3><i data-lucide="info"></i> Détails :</h3>
            <p><strong>Code :</strong> <%= pageContext.getErrorData().getStatusCode() %></p>
            <p><strong>URI :</strong> <%= pageContext.getErrorData().getRequestURI() %></p>

            <% if (pageContext.getException() != null) { %>
            <p><strong>Exception :</strong> <%= pageContext.getException().getMessage() %></p>
            <% } %>
        </div>

        <div class="error-actions">
            <a href="<%= request.getContextPath() %>/tasks" class="btn btn-primary">
                <i data-lucide="home"></i> Retour à l'accueil
            </a>
            <button onclick="history.back()" class="btn btn-secondary">
                <i data-lucide="arrow-left"></i> Retour
            </button>
        </div>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', () => lucide.createIcons());
</script>
</body>
</html>
