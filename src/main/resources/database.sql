-- Script SQL pour créer la base de données et la table des tâches
-- Exécuter ce script dans MySQL pour créer la base de données

-- Créer la base de données
CREATE DATABASE IF NOT EXISTS todolist_db;
USE todolist_db;

-- Créer la table des tâches
CREATE TABLE IF NOT EXISTS tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insérer quelques données de test
INSERT INTO tasks (title, description, completed) VALUES
('Apprendre JSTL', 'Maîtriser les tags JSTL pour les projets web', FALSE),
('Configurer MySQL', 'Installer et configurer MySQL pour le projet', TRUE),
('Créer les servlets', 'Développer les servlets pour gérer les tâches', FALSE),
('Designer l\'interface', 'Créer une interface utilisateur moderne', FALSE);

-- Afficher les données insérées
SELECT * FROM tasks;
