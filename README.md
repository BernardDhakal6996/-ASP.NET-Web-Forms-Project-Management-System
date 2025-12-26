# Project Management System

A comprehensive web-based project management application built with ASP.NET Web Forms, featuring project tracking, task management, milestone tracking, and user collaboration tools.

## 🚀 Features

- **Dashboard**: Overview with metrics and visual charts for projects, users, and tasks
- **Project Management**: Create, view, and manage projects with status tracking
- **Task Management**: Organize tasks and subtasks with assignment capabilities
- **Milestone Tracking**: Track project milestones and their associated tasks
- **User Management**: Manage users and their project assignments
- **Comments System**: Add comments to projects and tasks
- **Resource Management**: Track and manage project resources
- **Analytics**: View top 3 performers and project statistics
- **Data Visualization**: Interactive charts showing project and task status distributions

## 🛠️ Technology Stack

- **Framework**: ASP.NET Web Forms (.NET Framework 4.7.2)
- **Database**: Oracle Database
- **Frontend**: Bootstrap 5.3.3
- **Charts**: ASP.NET Chart Controls
- **Language**: C#

## 📋 Prerequisites

- Visual Studio 2017 or later
- .NET Framework 4.7.2 or later
- Oracle Database (with appropriate client libraries)
- IIS Express (included with Visual Studio)



## 📁 Project Structure

```
COURSEWORK/
├── Dashboard.aspx          # Main dashboard with metrics and charts
├── Project.aspx            # Project management interface
├── Task.aspx               # Task management
├── Subtask.aspx            # Subtask management
├── Milestone.aspx          # Milestone tracking
├── Users.aspx              # User management
├── Comment.aspx            # Comments system
├── Resource.aspx           # Resource management
├── Top 3.aspx             # Top performers analytics
├── Content/                # Bootstrap CSS files
├── Scripts/                # Bootstrap JavaScript files
├── Web.config              # Application configuration
└── packages.config         # NuGet package references
```

## 🗄️ Database Schema

The application uses the following main tables:
- `PROJECT` - Stores project information
- `TASK` - Stores task details
- `SUBTASK` - Stores subtask information
- `MILESTONE` - Tracks project milestones
- `User` - User accounts and information
- Additional tables for relationships (Project-User, Task-Project-User, etc.)

## 📝 Usage

1. **Dashboard**: Navigate to the dashboard to see an overview of all projects, users, and tasks
2. **Projects**: Create and manage projects, assign users, and track status
3. **Tasks**: Break down projects into tasks and subtasks
4. **Milestones**: Set and track project milestones
5. **Users**: Manage user accounts and their project assignments
6. **Analytics**: View performance metrics and top performers





