package com.example.todolist.servlet;

import com.example.todolist.dao.TaskDAO;
import com.example.todolist.model.Task;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import java.io.IOException;
import java.util.List;

/**
 * Servlet principal pour gérer l'affichage et les actions sur les tâches
 */
public class TaskServlet extends HttpServlet {
    private TaskDAO taskDAO;

    @Override
    public void init() throws ServletException {
        super.init();
        taskDAO = new TaskDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "list":
                    listTasks(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteTask(request, response);
                    break;
                case "toggle":
                    toggleTaskStatus(request, response);
                    break;
                default:
                    listTasks(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Une erreur est survenue: " + e.getMessage());
            listTasks(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "add":
                    addTask(request, response);
                    break;
                case "update":
                    updateTask(request, response);
                    break;
                default:
                    listTasks(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Une erreur est survenue: " + e.getMessage());
            listTasks(request, response);
        }
    }

    /**
     * Affiche la liste de toutes les tâches
     */
    private void listTasks(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Task> tasks = taskDAO.getAllTasks();
        request.setAttribute("tasks", tasks);
        request.getRequestDispatcher("/WEB-INF/views/task-list.jsp").forward(request, response);
    }

    /**
     * Affiche le formulaire d'édition d'une tâche
     */
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Task task = taskDAO.getTaskById(id);
        
        if (task != null) {
            request.setAttribute("task", task);
            request.getRequestDispatcher("/WEB-INF/views/task-form.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Tâche non trouvée");
            listTasks(request, response);
        }
    }

    /**
     * Ajoute une nouvelle tâche
     */
    private void addTask(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String title = request.getParameter("title");
        String description = request.getParameter("description");

        if (title != null && !title.trim().isEmpty()) {
            Task task = new Task(title.trim(), description != null ? description.trim() : "");
            
            if (taskDAO.addTask(task)) {
                request.setAttribute("success", "Tâche ajoutée avec succès!");
            } else {
                request.setAttribute("error", "Erreur lors de l'ajout de la tâche");
            }
        } else {
            request.setAttribute("error", "Le titre de la tâche est obligatoire");
        }
        
        listTasks(request, response);
    }

    /**
     * Met à jour une tâche existante
     */
    private void updateTask(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        boolean completed = "on".equals(request.getParameter("completed"));

        if (title != null && !title.trim().isEmpty()) {
            Task task = new Task(id, title.trim(), description != null ? description.trim() : "", completed);
            
            if (taskDAO.updateTask(task)) {
                request.setAttribute("success", "Tâche mise à jour avec succès!");
            } else {
                request.setAttribute("error", "Erreur lors de la mise à jour de la tâche");
            }
        } else {
            request.setAttribute("error", "Le titre de la tâche est obligatoire");
        }
        
        listTasks(request, response);
    }

    /**
     * Supprime une tâche
     */
    private void deleteTask(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        
        if (taskDAO.deleteTask(id)) {
            request.setAttribute("success", "Tâche supprimée avec succès!");
        } else {
            request.setAttribute("error", "Erreur lors de la suppression de la tâche");
        }
        
        listTasks(request, response);
    }

    /**
     * Bascule le statut d'une tâche (terminée/non terminée)
     */
    private void toggleTaskStatus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        
        if (taskDAO.toggleTaskStatus(id)) {
            request.setAttribute("success", "Statut de la tâche mis à jour!");
        } else {
            request.setAttribute("error", "Erreur lors de la mise à jour du statut");
        }
        
        listTasks(request, response);
    }
}
