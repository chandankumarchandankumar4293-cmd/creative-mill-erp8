# Creative Mill ERP — Render Deployment (Hindi)

## Data preservation note
The included SQLite database was integrity-checked. It contains the ERP tables but currently has **0 business records** in job_cards, materials, consumption, production, expenses, wip and uploads. Keep your actual working SQLite database separately and never replace it until its record counts are verified. The migration utility copies data without modifying the source and refuses to insert into non-empty target tables.

## 1. Local backup first
1. Stop the local ERP backend.
2. Copy the entire `backend/data` folder to a dated backup folder and keep a second copy on a separate drive.
3. Confirm the actual SQLite file is `backend/data/creative_mill_erp.sqlite3` and record its size and record counts.
4. Do not upload `.sqlite3`, PDFs, `.env`, passwords, or company records to a public repository.

## 2. GitHub private repository
1. Create a **Private** repository in GitHub.
2. Extract this project and open its root folder in VS Code.
3. Confirm `.gitignore` excludes `.env`, `*.sqlite3`, `backend/data/uploads/`, backups and Python caches.
4. Commit and push source code only. Do not commit the SQLite database.

## 3. Render Blueprint
1. Open https://dashboard.render.com/ and connect GitHub.
2. Create a new Blueprint and select the private repository.
3. Review `render.yaml`. It creates a managed PostgreSQL database and a Python web service.
4. Set `ADMIN_USERNAME` and a unique `ADMIN_PASSWORD` (at least 16 random characters) in the Render prompt. Never share credentials in chat or commit them.
5. Deploy. The service should pass `/healthz` before being considered live.

## 4. Preserve and migrate existing records
1. Keep the original local SQLite file and backup unchanged.
2. Create the PostgreSQL schema by deploying the app once.
3. If the included DB has the only records, download the Render database's **External Database URL** only into your local terminal environment (never paste it into chat or source code).
4. Set `DATABASE_URL` in your terminal to that URL and run:
   `python backend/migrate_sqlite_to_postgres.py backend/data/creative_mill_erp.sqlite3`
5. The script refuses to write if destination tables already contain rows. It copies source rows and does not delete or modify SQLite.
6. Compare counts in source and target for every table before opening the system to employees. If counts differ, stop and reconcile.

## 5. First login and employee accounts
- Sign in with the admin username/password supplied during Blueprint creation.
- Employee accounts are created through the secured admin API. Open `/docs`, authorize with a Bearer token obtained from `/api/auth/login`, then use `POST /api/auth/users`.
- Supported roles: `admin`, `costing`, `production`, `pretreatment`, `dyeing`, `printing_preparation`, `printing`, `washing`, `finishing`, `viewer`.
- Passwords must be at least 12 characters. Use unique accounts; do not share logins.

## 6. Before sharing the URL
- Test admin login, invalid login, disabled account, employee role restrictions, PDF upload, Excel export, and all six department flows.
- Verify database counts, backups, restore procedure, HTTPS, and Render logs.
- Restrict the Render PostgreSQL IP allow-list and use a paid database plan with backups/PITR appropriate for company operations.
- The current app uses role-based write restrictions. Department-level row visibility and a formal audit log still require a company acceptance/security test before production use. Do not treat this package as independently certified for sensitive production records.

## Local development
If `DATABASE_URL` is unset, the app continues to use the local SQLite database. Set `AUTH_SECRET` and `ADMIN_USERNAME`/`ADMIN_PASSWORD` locally before starting to use authenticated login.
