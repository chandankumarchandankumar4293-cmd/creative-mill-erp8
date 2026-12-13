# Creative Mill Costing ERP Pro

A local-first web application for textile dyeing, printing, washing and finishing cost control.

## Run on Windows
1. Install Python 3.10 or newer.
2. Extract this ZIP to a normal folder (not inside the ZIP preview).
3. Double-click `START_WEBSITE.bat`. **Do not open `frontend.html` with VS Code Live Server**; use the backend website so Save buttons can write to the database.
4. First run installs dependencies and may take several minutes. Internet is required only for package installation.
5. The browser opens at http://127.0.0.1:8000.
6. Keep the backend terminal open while using the site.

Alternative: double-click `START_BACKEND.bat`, then manually open http://127.0.0.1:8000.

## Included modules
- Dashboard: date-based department totals and net output.
- Job Card Master: party, fabric quality, GSM, width, order meters and target rate.
- PDF Import: duplicate detection, text extraction, upload history and preview. No automatic financial posting without verified layout mapping.
- Consumption: material / chemical, quantity, unit, rate, wastage and calculated amount.
- Production: input, produced, rejected, rework, roll, machine and labour hours.
- Expenses & Labour: salary, overtime, fooding, power, water, maintenance and other costs with allocation driver.
- Job Card Costing: process breakdown, final finishing output, allocated shared expenses and audit of allocation shares.
- WIP Transfers: department-to-department received, processed, rejected and closing meters.
- Material Rate Master.
- MIS Excel export.
- Data Audit.
- Calculation Lab: recipe batch scaling, labour cost per minute, process yield/loss, overhead allocation, cost per finished meter / target variance, machine-hour rate.

## Costing logic
- Consumption cost = quantity × (1 + wastage% / 100) × rate.
- Net process output = produced meters − rejected meters.
- Department cost per net meter = (department material + department expense) / department net output.
- Shared job expenses can be allocated by net output meters, input meters, machine hours or labour hours.
- Direct job-card expenses are assigned to that job only.
- Job card final unit cost = job card material + allocated expenses across all recorded process stages, divided by the job card's net Finishing output.

## Important accounting controls
- The app stores each consumption line's rate and amount at the time of entry. Updating the rate master does not rewrite historical entries.
- Shared expense allocation is a management costing estimate. For official payroll costing, enter actual job-wise labour or use a company-approved allocation driver.
- Avoid adding internal transfer values as new expenses; doing so can double-count process cost.
- Final job-card cost per finished meter is shown only when Finishing production exists.
- PDF text extraction is not OCR. Scanned/image-only PDFs need OCR and manual verification. Extracted content is not posted automatically.
- No automatic inference of company-specific report columns is enabled until real sample PDFs have been mapped and validated.
- This is a single-computer local system, not a secured multi-user production server. Protect the computer and back up the database.

## Data location and backup
Database: `backend/data/creative_mill_erp.sqlite3`

Saved records are written to this SQLite database by the backend (not just browser memory). Use the Save button on each entry form; refresh the page to confirm that the record appears in its table. The database remains on this computer after browser refresh/restart. Run `BACKUP_DATABASE.bat` regularly to create a timestamped backup copy.
PDF upload records and extracted text are stored in the database. Back up the complete `backend/data` folder while the application is stopped.

## Troubleshooting
- If the site does not open, check the backend terminal for errors.
- If input fields appear unresponsive, close any old Live Server tab and reopen `http://127.0.0.1:8000` using `START_WEBSITE.bat`. Most fields are editable; calculated amount fields are intentionally read-only.
- If port 8000 is busy, stop the other app using it before starting this ERP.
- First run needs internet to install Python packages.
- API documentation: http://127.0.0.1:8000/docs


## Cloud deployment
See `DEPLOY_RENDER_HINDI.md` for the Render + PostgreSQL deployment and data migration guide. Never commit company database files or secrets.
