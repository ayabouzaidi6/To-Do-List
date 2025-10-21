# 📝 Application To-Do List

Une application web moderne de gestion de tâches développée avec **JSTL**, **Servlet**, **JDBC** et **MySQL** pour un projet scolaire.

## 🚀 Fonctionnalités

- ➕ **Ajouter** de nouvelles tâches
- ✏️ **Modifier** les tâches existantes
- ✅ **Marquer** les tâches comme terminées/non terminées
- 🗑️ **Supprimer** les tâches
- 📊 **Suivi** du progrès avec statistiques
- 🎨 **Interface moderne** et responsive

## 🛠️ Technologies utilisées

- **Java 17**
- **Jakarta Servlet API 6.1.0**
- **JSTL 3.0.0**
- **MySQL Connector 8.0.33**
- **Maven** pour la gestion des dépendances
- **CSS3** avec design moderne et responsive

## 📋 Prérequis

- Java 17 ou supérieur
- Maven 3.6 ou supérieur
- MySQL 8.0 ou supérieur
- Un serveur d'applications (Tomcat 10+, Jetty, etc.)

## ⚙️ Installation et configuration

### 1. Cloner le projet
```bash
git clone <votre-repo>
cd To-Do-List
```

### 2. Configuration de la base de données

#### Créer la base de données MySQL
```sql
-- Connectez-vous à MySQL et exécutez :
CREATE DATABASE todolist_db;
USE todolist_db;

-- Exécuter le script SQL fourni
mysql -u root -p < src/main/resources/database.sql
```

#### Configurer les paramètres de connexion
Modifiez les paramètres de connexion dans `src/main/java/com/example/todolist/dao/TaskDAO.java` :

```java
private static final String URL = "jdbc:mysql://localhost:3306/todolist_db?useSSL=false&serverTimezone=UTC";
private static final String USERNAME = "votre_utilisateur_mysql"; -- Par defaut root
private static final String PASSWORD = "votre_mot_de_passe_mysql";
```

### 3. Compilation et déploiement

#### Avec Maven
```bash
# Compiler le projet
mvn clean compile

# Créer le fichier WAR
mvn clean package

# Le fichier WAR sera créé dans target/To-Do-List-1.0-SNAPSHOT.war
```

#### Déploiement sur Tomcat
1. Copiez le fichier WAR dans le dossier `webapps` de Tomcat
2. Démarrez Tomcat
3. Accédez à l'application via : `http://localhost:8080/To-Do-List-1.0-SNAPSHOT/`

## 🗂️ Structure du projet

```
To-Do-List/
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/example/todolist/
│   │   │       ├── model/
│   │   │       │   └── Task.java              # Modèle de données
│   │   │       ├── dao/
│   │   │       │   └── TaskDAO.java           # Accès aux données
│   │   │       └── servlet/
│   │   │           └── TaskServlet.java       # Contrôleur principal
│   │   ├── resources/
│   │   │   └── database.sql                   # Script de création de la DB
│   │   └── webapp/
│   │       ├── css/
│   │       │   └── style.css                  # Styles CSS
│   │       ├── WEB-INF/
│   │       │   ├── views/
│   │       │   │   ├── task-list.jsp          # Page principale
│   │       │   │   ├── task-form.jsp          # Formulaire d'édition
│   │       │   │   └── error.jsp              # Page d'erreur
│   │       │   └── web.xml                    # Configuration web
│   │       └── index.jsp                      # Page d'accueil
├── pom.xml                                    # Configuration Maven
└── README.md                                  # Ce fichier
```

## 🎯 Utilisation

1. **Accueil** : Page de bienvenue avec présentation des fonctionnalités
2. **Liste des tâches** : Affichage de toutes les tâches avec actions possibles
3. **Ajout de tâche** : Formulaire pour créer une nouvelle tâche
4. **Modification** : Édition d'une tâche existante
5. **Actions rapides** : Marquer comme terminée, supprimer

## 🔧 Personnalisation

### Modifier le style
Le fichier `src/main/webapp/css/style.css` contient tous les styles. Vous pouvez :
- Changer les couleurs
- Modifier la disposition
- Ajouter des animations

### Ajouter des fonctionnalités
- Filtres par statut
- Recherche de tâches
- Catégories de tâches
- Dates d'échéance

## 🐛 Résolution de problèmes

### Erreur de connexion à la base de données
- Vérifiez que MySQL est démarré
- Vérifiez les paramètres de connexion dans `TaskDAO.java`
- Assurez-vous que la base de données `todolist_db` existe

