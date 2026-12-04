# 💰 SpendWise Pro — Personal Finance Management System

<p align="center">
  <img src="https://img.shields.io/badge/SpendWise-Pro-9FEF55?style=for-the-badge&logo=wallet&logoColor=black" />
  <img src="https://img.shields.io/badge/Node.js-Backend-339933?style=for-the-badge&logo=node.js&logoColor=white" />
  <img src="https://img.shields.io/badge/Supabase-Database-3FCF8E?style=for-the-badge&logo=supabase&logoColor=white" />
  <img src="https://img.shields.io/badge/JavaScript-Frontend-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black" />
</p>

<p align="center">
  <strong>Track Smart. Spend Better. Take Control of Your Money.</strong>
</p>

<p align="center">
  A modern full-stack expense tracking and financial analytics application designed to help users manage daily expenses, monitor spending habits, and make smarter financial decisions.
</p>

---

## 📌 Table of Contents

- [📖 Project Overview](#-project-overview)
- [🎯 Problem Statement](#-problem-statement)
- [💡 Project Objectives](#-project-objectives)
- [✨ Key Features](#-key-features)
- [🛠️ Technology Stack](#️-technology-stack)
- [🏗️ System Architecture](#️-system-architecture)
- [🎨 Frontend Architecture and Technologies](#-frontend-architecture-and-technologies)
- [⚙️ Backend Architecture and Technologies](#️-backend-architecture-and-technologies)
- [🗄️ Supabase Database Integration](#️-supabase-database-integration)
- [📊 Database Schema and Tables](#-database-schema-and-tables)
- [🔐 Authentication and Authorization](#-authentication-and-authorization)
- [🔗 API Endpoints and Documentation](#-api-endpoints-and-documentation)
- [📂 Project Structure](#-project-structure)
- [🚀 Installation and Setup](#-installation-and-setup)
- [🔑 Environment Variables](#-environment-variables)
- [📸 Screenshots](#-screenshots)
- [🌐 Deployment](#-deployment)
- [🔮 Future Enhancements](#-future-enhancements)
- [📚 References](#-references)

---

## 📖 Project Overview

**SpendWise Pro** is a full-stack web application developed to simplify personal expense management.

The application allows users to record their daily expenses, organize transactions, monitor spending patterns, and view financial summaries through an interactive dashboard.

It provides a centralized platform where users can manage their financial activities instead of maintaining manual expense records.

The application integrates a Node.js and Express.js backend with Supabase for authentication and PostgreSQL database management.

---

## 🎯 Problem Statement

Managing daily expenses manually can make it difficult to understand spending habits and maintain financial discipline.

Many individuals do not have a centralized system to record transactions, categorize expenses, and monitor their monthly spending.

SpendWise Pro addresses this problem by providing a digital expense management platform that organizes financial records and presents spending information in an understandable format.

---

## 💡 Project Objectives

- Develop a user-friendly personal expense management application.
- Provide secure user registration and login functionality.
- Allow users to create, update, view, and delete expense records.
- Organize transactions based on expense categories.
- Display spending summaries through an interactive dashboard.
- Provide category-wise financial analytics.
- Store user information and expense records in a database.
- Maintain user-specific data access through authentication and database security policies.

---

## ✨ Key Features

### 📊 1. Interactive Dashboard
- View total expenses.
- Monitor total transaction count.
- Track monthly spending.
- Calculate average transaction amount.
- View category-wise spending summaries.

### 💳 2. Transaction Management
- Add new expense records.
- Edit existing transactions.
- Delete unwanted transactions.
- View transaction details.
- Maintain organized expense history.

### 📈 3. Financial Analytics
- Analyze spending by category.
- View expense summaries.
- Identify major spending categories.
- Monitor financial activity through visual summaries.

### 👤 4. User Profile Management
- View personal account information.
- Update profile details.
- Access account-related information.

### ⚙️ 5. Settings and Account Management
- Dedicated settings page.
- Profile navigation.
- Separate logout button.
- Secure account sign-out functionality.

### 🔐 6. Authentication
- User registration.
- User login.
- Supabase Authentication integration.
- User-specific data access.

### 🎨 7. Modern User Interface
- Modern dark-themed dashboard.
- Clean navigation sidebar.
- Responsive page layout.
- Consistent visual design.
- Easy-to-use interface.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| HTML5 | Frontend structure |
| CSS3 | Styling and responsive design |
| JavaScript | Frontend functionality |
| Node.js | Server-side JavaScript runtime |
| Express.js | Backend application framework |
| Supabase | Authentication and database services |
| PostgreSQL | Relational database |
| Git | Version control |
| GitHub | Source code management |
| Visual Studio Code | Development environment |

---

## 🏗️ System Architecture

SpendWise Pro follows a client-server architecture.

```text
              USER
                |
                ▼
       FRONTEND APPLICATION
         HTML / CSS / JS
                |
                ▼
        EXPRESS.JS SERVER
                |
                ▼
         SUPABASE SERVICES
          /            \
         ▼              ▼
  AUTHENTICATION    POSTGRESQL
                         |
                         ▼
                 EXPENSE RECORDS
                 USER PROFILES
```

### Application Workflow

1. The user opens the SpendWise Pro application.
2. The user registers or logs in.
3. Authentication is handled through Supabase.
4. The frontend communicates with the backend.
5. Expense information is stored in PostgreSQL.
6. The dashboard retrieves and displays financial summaries.
7. Users can manage their transactions and view analytics.

---

## 🎨 Frontend Architecture and Technologies

The frontend is developed using HTML, CSS, and JavaScript.

### Main Interface Modules

| Module | Description |
|---|---|
| Login / Signup | User authentication interface |
| Dashboard | Financial overview and spending summaries |
| Transactions | Expense management |
| Analytics | Spending analysis and category breakdown |
| My Profile | Personal account information |
| Settings | Account preferences |

The interface uses a modern dark theme with a structured sidebar and dashboard layout to provide a consistent user experience.

---

## ⚙️ Backend Architecture and Technologies

The backend is developed using **Node.js and Express.js**.

### Backend Responsibilities

- Run the application server.
- Handle application requests.
- Integrate with Supabase services.
- Support frontend and database communication.
- Manage application configuration through environment variables.

The backend provides the server-side foundation for the expense management application.

---

## 🗄️ Supabase Database Integration

SpendWise Pro uses **Supabase** as its backend database and authentication platform.

Supabase provides PostgreSQL database services and user authentication.

### Database Integration Includes

- PostgreSQL database.
- User profile storage.
- Expense record storage.
- Authentication services.
- Row Level Security (RLS).
- Controlled database access.

---

## 📊 Database Schema and Tables

The application uses the following main database tables:

### 1. Profiles Table

Stores user profile information.

| Field | Description |
|---|---|
| id | User identifier |
| full_name | User's full name |
| email | Registered email address |

### 2. Expenses Table

Stores users' expense transactions.

| Field | Description |
|---|---|
| id | Expense identifier |
| user_id | Associated user |
| title | Expense description |
| amount | Transaction amount |
| category | Expense category |
| payment_method | Payment method |
| expense_date | Transaction date |

*Refer to `supabase/schema.sql` for the actual database definitions and field constraints.*

---

## 🔐 Authentication and Authorization

SpendWise Pro uses Supabase Authentication to manage user accounts.

### Authentication Features

- User registration.
- User login.
- Session-based authentication.
- User sign-out.
- Authenticated database access.

### Database Security

Row Level Security (RLS) is used to control access to database records.

This helps ensure that users can access only the records permitted by the configured database policies.

---

## 🔗 API Endpoints and Documentation

The application uses an Express.js backend for server-side operations.

API testing and available endpoint documentation are maintained in:

**`API-TESTING.md`**

Refer to this file for the project's API testing instructions and endpoint details.

---

## 📂 Project Structure

```text
SpendWise-Pro/
│
├── public/
│   ├── index.html
│   ├── app.js
│   ├── style.css
│   └── other frontend files
│
├── supabase/
│   └── schema.sql
│
├── .env.example
├── .gitignore
├── API-TESTING.md
├── package.json
├── package-lock.json
├── server.js
└── README.md
```

---

## 🚀 Installation and Setup

Follow these steps to run SpendWise Pro locally.

### Step 1: Clone the Repository

```bash
git clone https://github.com/YOUR-USERNAME/SpendWise-Pro.git
```

### Step 2: Navigate to the Project

```bash
cd SpendWise-Pro
```

### Step 3: Install Dependencies

```bash
npm install
```

### Step 4: Configure Environment Variables

Create a `.env` file in the root directory and add your Supabase configuration.

```env
PORT=3000
CLIENT_ORIGIN=http://localhost:3000
SUPABASE_URL=your_supabase_project_url
SUPABASE_ANON_KEY=your_supabase_publishable_key
```

### Step 5: Configure the Database

1. Open your Supabase project.
2. Navigate to SQL Editor.
3. Open `supabase/schema.sql`.
4. Copy the SQL statements.
5. Execute them in the Supabase SQL Editor.

### Step 6: Start the Application

```bash
npm run dev
```

### Step 7: Open in Browser

```text
http://localhost:3000
```

---

## 🔑 Environment Variables

| Variable | Description |
|---|---|
| PORT | Backend server port |
| CLIENT_ORIGIN | Frontend application origin |
| SUPABASE_URL | Supabase project URL |
| SUPABASE_ANON_KEY | Supabase publishable key |

**Security Note:** Never upload your `.env` file or Supabase secret keys to GitHub. Keep environment variables private.

---

## 📸 Screenshots

Screenshots of the application can be added here to demonstrate the user interface and functionality.

### Dashboard
_Add your dashboard screenshot here._

### Transactions
_Add your transaction management screenshot here._

### Analytics
_Add your analytics screenshot here._

### My Profile
_Add your profile screenshot here._

### Settings
_Add your settings screenshot here._

---

## 🌐 Deployment

The application is currently designed to run locally using Node.js and Express.js.

Deployment can be configured using a hosting platform that supports the Express backend and the required environment variables.

**Live Demo:** To be added after deployment.

---

## 🔮 Future Enhancements

- Monthly and yearly budget management.
- Savings goals and financial planning.
- Recurring expense tracking.
- CSV and PDF expense export.
- Advanced financial charts.
- Monthly spending reports.
- Budget limit notifications.
- Improved financial insights.

---

## 📚 References

- [HTML Documentation](https://developer.mozilla.org/en-US/docs/Web/HTML)
- [CSS Documentation](https://developer.mozilla.org/en-US/docs/Web/CSS)
- [JavaScript Documentation](https://developer.mozilla.org/en-US/docs/Web/JavaScript)
- [Node.js Documentation](https://nodejs.org/docs/latest/api/)
- [Express.js Documentation](https://expressjs.com/)
- [Supabase Documentation](https://supabase.com/docs)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)

---

<p align="center">
  <strong>💚 SpendWise Pro</strong>
  <br/>
  <em>Track Smart. Spend Better.</em>
  <br/><br/>
  Developed as a Full-Stack Web Development Project.
</p>
