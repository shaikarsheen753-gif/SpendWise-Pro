# SpendWise Pro

Professional personal-expense tracker using HTML, CSS, vanilla JavaScript, Node.js, Express, Supabase Auth, and PostgreSQL.

## Features
- Responsive premium dark charcoal / emerald / violet design
- Email/password registration, login, session handling, logout
- Express REST API with Supabase token verification
- Expense create, list, edit, delete
- Search and category filtering
- Dashboard totals, six-month chart, category chart, recent activity
- Analytics and profile management
- PostgreSQL constraints, indexes, foreign keys, triggers, and per-user RLS

## Setup
1. Create a Supabase project at https://supabase.com.
2. Open Supabase **SQL Editor → New query**. Paste and run `supabase/schema.sql`.
3. In Supabase **Project Settings → API**, copy Project URL and public anon/publishable key. Never use the service-role/secret key.
4. Copy `.env.example` to `.env`, then add your Supabase URL and public anon key.
5. Open `public/app.js`; set `SUPABASE_URL` and `SUPABASE_ANON_KEY` at the top to the same values.
6. In VS Code terminal run:

```bash
npm install
npm run dev
```

7. Visit **http://localhost:3000**. Create an account and add an expense.

**Important:** Do not use Live Server to open `index.html`. The project requires Express to serve the pages and API. Run `npm run dev` instead.

If email confirmation is enabled, confirm the email before signing in.

## GitHub
Create an empty GitHub repository, then run in the project terminal:

```bash
git init
git add .
git commit -m "Initial SpendWise Pro application"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
git push -u origin main
```

`.env` is ignored by Git. Do not commit secrets.

## Deployment
Deploy as a Node web service on Render or another Node-compatible host. Set `SUPABASE_URL`, `SUPABASE_ANON_KEY`, and `CLIENT_ORIGIN` in the host environment. Express serves both the frontend (`public/`) and API from one origin. Set the deployed URL in Supabase Auth URL Configuration and test signup/login/CRUD after deployment.

## API
All endpoints except health require `Authorization: Bearer <Supabase access token>`:
- `GET /api/health`
- `GET /api/dashboard`
- `GET /api/expenses`
- `POST /api/expenses`
- `PUT /api/expenses/:id`
- `DELETE /api/expenses/:id`
- `GET /api/profile`
- `PUT /api/profile`

## Project layout
```text
SpendWise-Pro/
├── public/ (index.html, style.css, app.js)
├── supabase/schema.sql
├── .env.example
├── .gitignore
├── package.json
├── server.js
└── README.md
```

## Security
RLS limits rows to the signed-in user's auth UID. The backend verifies the access token and uses that user's token for database requests. Never expose a service-role key. For production, add rate limiting, automated tests, logging, and a security review.
<img width="1920" height="1020" alt="image" src="https://github.com/user-attachments/assets/0c99cf89-6a80-4204-ae51-0dcd49aa18f7" />
<img width="1920" height="1020" alt="image" src="https://github.com/user-attachments/assets/437212f7-f348-4396-aa8f-88f87867731e" />
<img width="1920" height="1020" alt="image" src="https://github.com/user-attachments/assets/9a87dc73-a6ad-457d-ab7c-e4836e583dc1" />
