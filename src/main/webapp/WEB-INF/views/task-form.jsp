<%--<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>--%>
<%--<%@ page import="com.example.todolist.model.Task" %>--%>
<%--<!DOCTYPE html>--%>
<%--<html lang="fr">--%>
<%--<head>--%>
<%--    <meta charset="UTF-8">--%>
<%--    <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--    <title>Modifier la Tâche</title>--%>
<%--    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">--%>
<%--    <script src="https://unpkg.com/lucide@latest"></script>--%>
<%--</head>--%>
<%--<body>--%>
<%--    <div class="container">--%>
<%--        <header>--%>
<%--            <h1>✏️ Modifier la Tâche</h1>--%>
<%--            <p>Modifiez les détails de votre tâche</p>--%>
<%--        </header>--%>

<%--        <!-- Messages de succès et d'erreur -->--%>
<%--        <% if (request.getAttribute("success") != null) { %>--%>
<%--            <div class="alert alert-success">--%>
<%--                <span class="close-btn" onclick="this.parentElement.style.display='none'">&times;</span>--%>
<%--                <%= request.getAttribute("success") %>--%>
<%--            </div>--%>
<%--        <% } %>--%>
<%--        --%>
<%--        <% if (request.getAttribute("error") != null) { %>--%>
<%--            <div class="alert alert-error">--%>
<%--                <span class="close-btn" onclick="this.parentElement.style.display='none'">&times;</span>--%>
<%--                <%= request.getAttribute("error") %>--%>
<%--            </div>--%>
<%--        <% } %>--%>

<%--        <!-- Formulaire de modification -->--%>
<%--        <div class="edit-task-section">--%>
<%--            <%--%>
<%--                Task task = (Task) request.getAttribute("task");--%>
<%--                if (task != null) {--%>
<%--            %>--%>
<%--                    <form action="<%= request.getContextPath() %>/tasks" method="post" class="task-form">--%>
<%--                        <input type="hidden" name="action" value="update">--%>
<%--                        <input type="hidden" name="id" value="<%= task.getId() %>">--%>
<%--                        --%>
<%--                        <div class="form-group">--%>
<%--                            <label for="title">Titre :</label>--%>
<%--                            <input type="text" id="title" name="title" value="<%= task.getTitle() %>" required --%>
<%--                                   placeholder="Entrez le titre de la tâche">--%>
<%--                        </div>--%>
<%--                        --%>
<%--                        <div class="form-group">--%>
<%--                            <label for="description">Description :</label>--%>
<%--                            <textarea id="description" name="description" --%>
<%--                                      placeholder="Description de la tâche (optionnel)"><%= task.getDescription() != null ? task.getDescription() : "" %></textarea>--%>
<%--                        </div>--%>
<%--                        --%>
<%--                        <div class="form-group">--%>
<%--                            <label class="checkbox-label">--%>
<%--                                <input type="checkbox" name="completed" <%= task.isCompleted() ? "checked" : "" %>>--%>
<%--                                <span class="checkmark"></span>--%>
<%--                                Tâche terminée--%>
<%--                            </label>--%>
<%--                        </div>--%>
<%--                        --%>
<%--                        <div class="form-actions">--%>
<%--                            <button type="submit" class="btn btn-primary">💾 Sauvegarder</button>--%>
<%--                            <a href="<%= request.getContextPath() %>/tasks" class="btn btn-secondary">❌ Annuler</a>--%>
<%--                        </div>--%>
<%--                    </form>--%>
<%--            <%--%>
<%--                } else {--%>
<%--            %>--%>
<%--                    <div class="error-message">--%>
<%--                        <p>❌ Tâche non trouvée</p>--%>
<%--                        <a href="<%= request.getContextPath() %>/tasks" class="btn btn-primary">Retour à la liste</a>--%>
<%--                    </div>--%>
<%--            <%--%>
<%--                }--%>
<%--            %>--%>
<%--        </div>--%>
<%--    </div>--%>

<%--    <script>--%>
<%--        // Auto-hide alerts after 5 seconds--%>
<%--        setTimeout(function() {--%>
<%--            const alerts = document.querySelectorAll('.alert');--%>
<%--            alerts.forEach(function(alert) {--%>
<%--                alert.style.display = 'none';--%>
<%--            });--%>
<%--        }, 5000);--%>
<%--    </script>--%>
<%--</body>--%>
<%--</html>--%>







<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.example.todolist.model.Task" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifier la Tâche</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>
<div class="container">
    <header>
        <h1><i data-lucide="pencil-line"></i> Modifier la Tâche</h1>
        <p>Modifiez les détails de votre tâche</p>
    </header>

    <% if (request.getAttribute("success") != null) { %>
    <div class="alert alert-success"><%= request.getAttribute("success") %></div>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-error"><%= request.getAttribute("error") %></div>
    <% } %>

    <div class="edit-task-section">
        <%
            Task task = (Task) request.getAttribute("task");
            if (task != null) {
        %>
        <form action="<%= request.getContextPath() %>/tasks" method="post" class="task-form">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="<%= task.getId() %>">

            <div class="form-group">
                <label for="title">Titre :</label>
                <input type="text" id="title" name="title" value="<%= task.getTitle() %>" required>
            </div>

            <div class="form-group">
                <label for="description">Description :</label>
                <textarea type="text" id="description" name="description"><%= task.getDescription() != null ? task.getDescription() : "" %></textarea>
            </div>

            <div class="form-group checkbox-group">
                <label>
                    <input type="checkbox" name="completed" <%= task.isCompleted() ? "checked" : "" %>>
                    <i data-lucide="check-square"></i> Tâche terminée
                </label>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary"><i data-lucide="save"></i> Sauvegarder</button>
                <a href="<%= request.getContextPath() %>/tasks" class="btn btn-secondary"><i data-lucide="x-circle"></i> Annuler</a>
            </div>
        </form>
        <% } else { %>
        <div class="error-message">
            <i data-lucide="alert-triangle"></i>
            <p>Tâche non trouvée</p>
            <a href="<%= request.getContextPath() %>/tasks" class="btn btn-primary"><i data-lucide="arrow-left"></i> Retour</a>
        </div>
        <% } %>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', () => lucide.createIcons());
</script>
</body>
</html>
