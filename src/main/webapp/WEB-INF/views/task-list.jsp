<%-- <%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>--%>
<%--    <%@ page import="java.util.List" %>--%>
<%--    <%@ page import="com.example.todolist.model.Task" %>--%>
<%--    <!DOCTYPE html>--%>
<%--    <html lang="fr">--%>
<%--    <head>--%>
<%--        <meta charset="UTF-8">--%>
<%--        <meta name="viewport" content="width=device-width, initial-scale=1.0">--%>
<%--        <title>Ma Liste de Tâches</title>--%>
<%--        <link rel="preconnect" href="https://fonts.googleapis.com">--%>
<%--        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>--%>
<%--        <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&family=Poppins:wght@300;400;500;600;700;800&display=swap"--%>
<%--              rel="stylesheet">--%>
<%--        <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">--%>
<%--        <script src="https://unpkg.com/lucide@latest"></script>--%>
<%--    </head>--%>
<%--    <body>--%>
<%--    <div class="container">--%>
<%--        <header>--%>
<%--            <h1><i data-lucide="list-todo"></i> Ma Liste de Tâches</h1>--%>
<%--            <p>Gérez vos tâches efficacement avec style</p>--%>
<%--            <div class="header-stats" id="headerStats">--%>
<%--            </div>--%>
<%--        </header>--%>

<%--        <!-- Messages de succès et d'erreur -->--%>
<%--        <% if (request.getAttribute("success") != null) { %>--%>
<%--        <div class="alert alert-success">--%>
<%--            <span class="close-btn" onclick="this.parentElement.style.display='none'">&times;</span>--%>
<%--            <%= request.getAttribute("success") %>--%>
<%--        </div>--%>
<%--        <% } %>--%>

<%--        <% if (request.getAttribute("error") != null) { %>--%>
<%--        <div class="alert alert-error">--%>
<%--            <span class="close-btn" onclick="this.parentElement.style.display='none'">&times;</span>--%>
<%--            <%= request.getAttribute("error") %>--%>
<%--        </div>--%>
<%--        <% } %>--%>

<%--        <!-- Bouton pour afficher le formulaire d'ajout -->--%>
<%--        <div class="add-task-button-section">--%>
<%--            <!-- Bouton principal -->--%>
<%--            <button id="showAddFormBtn" class="btn btn-primary btn-large">--%>
<%--                <i data-lucide="plus-circle"></i> Ajouter une nouvelle tâche--%>
<%--            </button>--%>
<%--        </div>--%>

<%--        <!-- Formulaire d'ajout de tâche (caché par défaut) -->--%>
<%--        <div class="add-task-section" id="addTaskForm" style="display: none;">--%>
<%--            <h2><i data-lucide="plus-circle"></i> Ajouter une nouvelle tâche</h2>--%>
<%--            <form action="<%= request.getContextPath() %>/tasks" method="post" class="task-form">--%>
<%--                <input type="hidden" name="action" value="add">--%>
<%--                <div class="form-group">--%>
<%--                    <label for="title">Titre :</label>--%>
<%--                    <input type="text" id="title" name="title" required placeholder="Entrez le titre de la tâche">--%>
<%--                </div>--%>
<%--                <div class="form-group">--%>
<%--                    <label for="description">Description :</label>--%>
<%--                    <textarea id="description" name="description"--%>
<%--                              placeholder="Description de la tâche (optionnel)"></textarea>--%>
<%--                </div>--%>
<%--                <div class="form-actions">--%>
<%--                    <button type="submit" class="btn btn-primary">Ajouter la tâche</button>--%>
<%--                    <button type="button" id="cancelAddBtn" class="btn btn-secondary">Annuler</button>--%>
<%--                </div>--%>
<%--            </form>--%>
<%--        </div>--%>

<%--        <!-- Liste des tâches -->--%>
<%--        <div class="tasks-section">--%>
<%--            <h2><i data-lucide="clipboard-list"></i> Mes Tâches</h2>--%>

<%--            <%--%>
<%--                List<Task> tasks = (List<Task>) request.getAttribute("tasks");--%>
<%--                if (tasks == null || tasks.isEmpty()) {--%>
<%--            %>--%>
<%--            <div class="no-tasks">--%>
<%--                <i data-lucide="party-popper" class="empty-icon"></i>--%>
<%--                <p>Aucune tâche pour le moment !</p>--%>
<%--                <p>Ajoutez votre première tâche ci-dessus.</p>--%>
<%--            </div>--%>

<%--            <%--%>
<%--            } else {--%>
<%--                int totalTasks = tasks.size();--%>
<%--                int completedTasks = 0;--%>
<%--                for (Task task : tasks) {--%>
<%--                    if (task.isCompleted()) {--%>
<%--                        completedTasks++;--%>
<%--                    }--%>
<%--                }--%>
<%--            %>--%>
<%--            <div class="tasks-stats">--%>
<%--                <p>Total: <%= totalTasks %> tâches | Terminées: <%= completedTasks %> |--%>
<%--                    Restantes: <%= totalTasks - completedTasks %>--%>
<%--                </p>--%>
<%--            </div>--%>

<%--            <div class="tasks-list">--%>
<%--                <%--%>
<%--                    for (Task task : tasks) {--%>
<%--                %>--%>
<%--                <div class="task-item <%= task.isCompleted() ? "completed" : "" %>">--%>
<%--                    <div class="task-content">--%>
<%--                        <div class="task-header">--%>
<%--                            <h3 class="task-title"><%= task.getTitle() %>--%>
<%--                            </h3>--%>
<%--                            <div class="task-actions">--%>
<%--                                <a href="<%= request.getContextPath() %>/tasks?action=toggle&id=<%= task.getId() %>"--%>
<%--                                   class="btn btn-sm <%= task.isCompleted() ? "btn-warning" : "btn-success" %>"--%>
<%--                                   title="<%= task.isCompleted() ? "Marquer comme non terminée" : "Marquer comme terminée" %>">--%>
<%--                                    <i data-lucide="<%= task.isCompleted() ? "rotate-ccw" : "check-circle" %>"></i>--%>
<%--                                </a>--%>

<%--                                <a href="<%= request.getContextPath() %>/tasks?action=edit&id=<%= task.getId() %>"--%>
<%--                                   class="btn btn-sm btn-info" title="Modifier">--%>
<%--                                    <i data-lucide="edit-3"></i>--%>
<%--                                </a>--%>

<%--                                <a href="<%= request.getContextPath() %>/tasks?action=delete&id=<%= task.getId() %>"--%>
<%--                                   class="btn btn-sm btn-danger"--%>
<%--                                   title="Supprimer"--%>
<%--                                   onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette tâche ?')">--%>
<%--                                    <i data-lucide="trash-2"></i>--%>
<%--                                </a>--%>

<%--                            </div>--%>
<%--                        </div>--%>

<%--                        <% if (task.getDescription() != null && !task.getDescription().trim().isEmpty()) { %>--%>
<%--                        <p class="task-description"><%= task.getDescription() %>--%>
<%--                        </p>--%>
<%--                        <% } %>--%>

<%--                        <div class="task-meta">--%>
<%--                            <small class="task-date">--%>
<%--                                Créée le <%= task.getCreatedAt() %>--%>
<%--                                <% if (!task.getUpdatedAt().equals(task.getCreatedAt())) { %>--%>
<%--                                | Modifiée le <%= task.getUpdatedAt() %>--%>
<%--                                <% } %>--%>
<%--                            </small>--%>
<%--                            <span class="task-status <%= task.isCompleted() ? "status-completed" : "status-pending" %>">--%>
<%--                                          <i data-lucide="<%= task.isCompleted() ? "check-circle" : "clock" %>"></i>--%>
<%--                                          <%= task.isCompleted() ? "Terminée" : "En cours" %>--%>
<%--                                        </span>--%>

<%--                        </div>--%>
<%--                    </div>--%>
<%--                </div>--%>
<%--                <%--%>
<%--                    }--%>
<%--                %>--%>
<%--            </div>--%>
<%--            <%--%>
<%--                }--%>
<%--            %>--%>
<%--        </div>--%>
<%--    </div>--%>

<%--    <script>--%>
<%--        // Auto-hide alerts after 5 seconds--%>
<%--        setTimeout(function () {--%>
<%--            const alerts = document.querySelectorAll('.alert');--%>
<%--            alerts.forEach(function (alert) {--%>
<%--                alert.style.display = 'none';--%>
<%--            });--%>
<%--        }, 5000);--%>

<%--        // Gestion de l'affichage du formulaire d'ajout--%>
<%--        document.addEventListener('DOMContentLoaded', function () {--%>
<%--            const showAddFormBtn = document.getElementById('showAddFormBtn');--%>
<%--            const addTaskForm = document.getElementById('addTaskForm');--%>
<%--            const cancelAddBtn = document.getElementById('cancelAddBtn');--%>
<%--            const taskForm = document.querySelector('.task-form');--%>

<%--            // Afficher le formulaire avec animation--%>
<%--            showAddFormBtn.addEventListener('click', function () {--%>
<%--                // Animation du bouton--%>
<%--                this.style.transform = 'scale(0.95)';--%>
<%--                setTimeout(() => {--%>
<%--                    this.style.display = 'none';--%>
<%--                    addTaskForm.style.display = 'block';--%>
<%--                    addTaskForm.style.opacity = '0';--%>
<%--                    addTaskForm.style.transform = 'translateY(20px)';--%>

<%--                    // Animation d'apparition du formulaire--%>
<%--                    setTimeout(() => {--%>
<%--                        addTaskForm.style.transition = 'all 0.4s cubic-bezier(0.4, 0, 0.2, 1)';--%>
<%--                        addTaskForm.style.opacity = '1';--%>
<%--                        addTaskForm.style.transform = 'translateY(0)';--%>
<%--                        // Focus sur le champ titre avec délai pour l'animation--%>
<%--                        setTimeout(() => {--%>
<%--                            document.getElementById('title').focus();--%>
<%--                        }, 200);--%>
<%--                    }, 50);--%>
<%--                }, 150);--%>
<%--            });--%>

<%--            // Masquer le formulaire avec animation--%>
<%--            cancelAddBtn.addEventListener('click', function () {--%>
<%--                // Animation de disparition du formulaire--%>
<%--                addTaskForm.style.transition = 'all 0.3s ease-in';--%>
<%--                addTaskForm.style.opacity = '0';--%>
<%--                addTaskForm.style.transform = 'translateY(-20px)';--%>

<%--                setTimeout(() => {--%>
<%--                    addTaskForm.style.display = 'none';--%>
<%--                    showAddFormBtn.style.display = 'block';--%>
<%--                    showAddFormBtn.style.transform = 'scale(1)';--%>

<%--                    // Vider le formulaire--%>
<%--                    document.getElementById('title').value = '';--%>
<%--                    document.getElementById('description').value = '';--%>
<%--                }, 300);--%>
<%--            });--%>

<%--            // Effet de chargement sur soumission du formulaire--%>
<%--            if (taskForm) {--%>
<%--                taskForm.addEventListener('submit', function () {--%>
<%--                    const submitBtn = this.querySelector('button[type="submit"]');--%>
<%--                    if (submitBtn) {--%>
<%--                        submitBtn.classList.add('btn-loading');--%>
<%--                        submitBtn.disabled = true;--%>
<%--                    }--%>
<%--                });--%>
<%--            }--%>

<%--            // Animation des tâches au chargement--%>
<%--            const taskItems = document.querySelectorAll('.task-item');--%>
<%--            taskItems.forEach((item, index) => {--%>
<%--                item.style.animationDelay = `${index * 0.1}s`;--%>
<%--            });--%>

<%--            // Mise à jour des statistiques de l'en-tête--%>
<%--            updateHeaderStats();--%>

<%--            // Effet hover amélioré pour les boutons d'action--%>
<%--            const actionBtns = document.querySelectorAll('.task-actions .btn');--%>
<%--            actionBtns.forEach(btn => {--%>
<%--                btn.addEventListener('mouseenter', function () {--%>
<%--                    this.style.transform = 'translateY(-2px) scale(1.1)';--%>
<%--                });--%>

<%--                btn.addEventListener('mouseleave', function () {--%>
<%--                    this.style.transform = 'translateY(0) scale(1)';--%>
<%--                });--%>
<%--            });--%>
<%--        });--%>

<%--        // Fonction pour mettre à jour les statistiques de l'en-tête--%>
<%--        function updateHeaderStats() {--%>
<%--            const taskItems = document.querySelectorAll('.task-item');--%>
<%--            const totalTasks = taskItems.length;--%>
<%--            const completedTasks = document.querySelectorAll('.task-item.completed').length;--%>
<%--            const pendingTasks = totalTasks - completedTasks;--%>
<%--            const completionRate = totalTasks > 0 ? Math.round((completedTasks / totalTasks) * 100) : 0;--%>

<%--            const headerStats = document.getElementById('headerStats');--%>
<%--            if (headerStats && totalTasks > 0) {--%>
<%--                headerStats.innerHTML = `--%>
<%--                    <div class="stat-item">--%>
<%--                        <span class="stat-number">${totalTasks}</span>--%>
<%--                        <span class="stat-label">Total</span>--%>
<%--                    </div>--%>
<%--                    <div class="stat-item">--%>
<%--                        <span class="stat-number">${completedTasks}</span>--%>
<%--                        <span class="stat-label">Terminées</span>--%>
<%--                    </div>--%>
<%--                    <div class="stat-item">--%>
<%--                        <span class="stat-number">${pendingTasks}</span>--%>
<%--                        <span class="stat-label">En cours</span>--%>
<%--                    </div>--%>
<%--                    <div class="stat-item">--%>
<%--                        <span class="stat-number">${completionRate}%</span>--%>
<%--                        <span class="stat-label">Progression</span>--%>
<%--                    </div>--%>
<%--                `;--%>
<%--            }--%>
<%--        }--%>
<%--    </script>--%>
<%--    <script>--%>
<%--        document.addEventListener('DOMContentLoaded', () => {--%>
<%--            lucide.createIcons(); // Active toutes les icônes une fois le DOM prêt--%>
<%--        });--%>
<%--        document.querySelectorAll('.task-actions .btn').forEach(btn => {--%>
<%--            btn.addEventListener('click', e => {--%>
<%--                const icon = btn.querySelector('i[data-lucide]');--%>
<%--                if (icon) {--%>
<%--                    icon.style.transition = 'transform 0.3s ease';--%>
<%--                    icon.style.transform = 'scale(0.8)';--%>
<%--                    setTimeout(() => {--%>
<%--                        icon.style.transform = 'scale(1)';--%>
<%--                    }, 200);--%>
<%--                }--%>
<%--            });--%>
<%--        });--%>

<%--    </script>--%>

<%--    </body>--%>
<%--    </html>--%>
<%--</>--%>
















<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.example.todolist.model.Task" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ma Liste de Tâches</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
    <script src="https://unpkg.com/lucide@latest"></script>
</head>
<body>
<div class="container">
    <header>
        <h1><i data-lucide="list-todo"></i> Ma Liste de Tâches</h1>
<%--        <p>Gérez vos tâches efficacement avec style</p>--%>
        <div class="header-stats" id="headerStats"></div>
    </header>

    <!-- Messages -->
    <% if (request.getAttribute("success") != null) { %>
    <div class="alert alert-success">
        <span class="close-btn" onclick="this.parentElement.style.display='none'">&times;</span>
        <%= request.getAttribute("success") %>
    </div>
    <% } %>

    <% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-error">
        <span class="close-btn" onclick="this.parentElement.style.display='none'">&times;</span>
        <%= request.getAttribute("error") %>
    </div>
    <% } %>

    <!-- Bouton pour afficher le formulaire -->
    <div class="add-task-button-section">
        <button id="showAddFormBtn" class="btn btn-primary btn-large">
            <i data-lucide="plus-circle"></i> Ajouter une nouvelle tâche
        </button>
    </div>

    <!-- Formulaire d'ajout -->
    <div class="add-task-section" id="addTaskForm" style="display: none;">
        <h2><i data-lucide="plus-circle"></i> Ajouter une nouvelle tâche</h2>
        <form action="<%= request.getContextPath() %>/tasks" method="post" class="task-form">
            <input type="hidden" name="action" value="add">
            <div class="form-group">
                <label for="title">Titre :</label>
                <input type="text" id="title" name="title" required placeholder="Entrez le titre de la tâche">
            </div>
            <div class="form-group">
                <label for="description">Description :</label>
                <textarea id="description" name="description" placeholder="Description (optionnel)"></textarea>
            </div>
            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Ajouter</button>
                <button type="button" id="cancelAddBtn" class="btn btn-secondary">Annuler</button>
            </div>
        </form>
    </div>

    <!-- Liste des tâches -->
    <div class="tasks-section">
        <h2><i data-lucide="clipboard-list"></i> Mes Tâches</h2>

        <%
            List<Task> tasks = (List<Task>) request.getAttribute("tasks");
            if (tasks == null || tasks.isEmpty()) {
        %>
        <div class="no-tasks">
            <i data-lucide="party-popper" class="empty-icon"></i>
            <p>Aucune tâche pour le moment !</p>
            <p>Ajoutez votre première tâche ci-dessus.</p>
        </div>
        <%
        } else {
            int totalTasks = tasks.size();
            int completedTasks = 0;
            for (Task t : tasks) if (t.isCompleted()) completedTasks++;
        %>
        <div class="tasks-stats">
            <p>Total: <%= totalTasks %> | Terminées: <%= completedTasks %> | Restantes: <%= totalTasks - completedTasks %></p>
        </div>

        <div class="tasks-list">
            <% for (Task task : tasks) { %>
            <div class="task-item <%= task.isCompleted() ? "completed" : "" %>">
                <div class="task-content">
                    <div class="task-header">
                        <h3 class="task-title"><%= task.getTitle() %></h3>
                        <div class="task-actions">
                            <a href="<%= request.getContextPath() %>/tasks?action=toggle&id=<%= task.getId() %>"
                               class="btn btn-sm <%= task.isCompleted() ? "btn-warning" : "btn-success" %>"
                               title="<%= task.isCompleted() ? "Marquer comme non terminée" : "Marquer comme terminée" %>">
                                <i data-lucide="<%= task.isCompleted() ? "rotate-ccw" : "check-circle" %>"></i>
                            </a>

                            <a href="<%= request.getContextPath() %>/tasks?action=edit&id=<%= task.getId() %>"
                               class="btn btn-sm btn-info" title="Modifier">
                                <i data-lucide="edit-3"></i>
                            </a>

                            <a href="<%= request.getContextPath() %>/tasks?action=delete&id=<%= task.getId() %>"
                               class="btn btn-sm btn-danger" title="Supprimer"
                               onclick="return confirm('Supprimer cette tâche ?')">
                                <i data-lucide="trash-2"></i>
                            </a>
                        </div>
                    </div>

                    <% if (task.getDescription() != null && !task.getDescription().trim().isEmpty()) { %>
                    <p class="task-description"><%= task.getDescription() %></p>
                    <% } %>

                    <div class="task-meta">
                        <small>Créée le <%= task.getCreatedAt() %>
                            <% if (!task.getUpdatedAt().equals(task.getCreatedAt())) { %>
                            | Modifiée le <%= task.getUpdatedAt() %>
                            <% } %>
                        </small>
                        <span class="task-status <%= task.isCompleted() ? "status-completed" : "status-pending" %>">
                                        <i data-lucide="<%= task.isCompleted() ? "check-circle" : "clock" %>"></i>
                                        <%= task.isCompleted() ? "Terminée" : "En cours" %>
                                    </span>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
        <% } %>
    </div>
</div>

<script>
    document.addEventListener('DOMContentLoaded', () => {
        lucide.createIcons();

        // Bouton affichage/fermeture du formulaire
        const showBtn = document.getElementById('showAddFormBtn');
        const cancelBtn = document.getElementById('cancelAddBtn');
        const form = document.getElementById('addTaskForm');

        showBtn.addEventListener('click', () => {
            showBtn.style.display = 'none';
            form.style.display = 'block';
            form.style.opacity = '0';
            setTimeout(() => {
                form.style.transition = 'all .3s ease';
                form.style.opacity = '1';
            }, 50);
        });

        cancelBtn.addEventListener('click', () => {
            form.style.opacity = '0';
            setTimeout(() => {
                form.style.display = 'none';
                showBtn.style.display = 'block';
            }, 300);
        });

        // Animation icônes actions
        document.querySelectorAll('.task-actions .btn').forEach(btn => {
            btn.addEventListener('click', () => {
                const icon = btn.querySelector('i[data-lucide]');
                icon.style.transition = 'transform 0.3s ease';
                icon.style.transform = 'scale(0.8)';
                setTimeout(() => icon.style.transform = 'scale(1)', 200);
            });
        });
    });
</script>
</body>
</html>
