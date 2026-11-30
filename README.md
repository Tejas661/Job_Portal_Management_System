
# Job Portal Management System

A beginner-friendly DBMS project using **SQLite, SQL, Python, Pandas, Matplotlib and Jupyter Notebook**.

## Features
- Student, company and job records
- Job applications and application status tracking
- Skills mapping using many-to-many junction tables
- Interview scheduling
- SQL reports using joins, aggregates, subqueries and a window function
- Jupyter dashboard with summary metrics and charts

## Database design (8 tables)
1. `Students`
2. `Companies`
3. `Jobs`
4. `Applications`
5. `Skills`
6. `Student_Skills` (junction table)
7. `Job_Skills` (junction table)
8. `Interviews`

## Requirements
- Python 3.10+
- VS Code (recommended)
- Jupyter extension or Jupyter installed

## Setup on macOS
Open Terminal in this project folder:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

## Create / reset the SQLite database
Run:

```bash
python3 setup_database.py
```

This creates `database/job_portal.db` and loads the sample data. It resets the database each time, so use it only when you want a fresh copy.

## Open the notebook
1. Open this folder in VS Code.
2. Open `notebooks/job_portal_dashboard.ipynb`.
3. Select the `.venv` Python kernel.
4. Run cells from top to bottom.

## Run SQL queries
Open `sql/queries.sql` in VS Code or DB Browser for SQLite. The notebook also runs selected queries and displays their results.

## Project structure

```text
Job_Portal_Management_System/
├── database/
│   └── job_portal.db
├── notebooks/
│   └── job_portal_dashboard.ipynb
├── outputs/
├── sql/
│   ├── schema.sql
│   ├── seed_data.sql
│   └── queries.sql
├── setup_database.py
├── requirements.txt
└── README.md
```

## Important notes
- The records are fictional sample data for learning and demonstration.
- `UNIQUE(student_id, job_id)` prevents a student from applying to the same job twice.
- Foreign keys keep related records consistent.
- `Student_Skills` and `Job_Skills` resolve many-to-many relationships.
- This is a DBMS + analytics project, not a production recruitment website. Authentication, authorization, file upload security and privacy controls would be needed before real deployment.

## Suggested presentation flow
1. Explain the problem statement.
2. Explain the 8 tables and relationships.
3. Show primary keys, foreign keys and junction tables.
4. Run 4–5 SQL queries (JOIN, GROUP BY, HAVING, subquery, window function).
5. Open the notebook dashboard and explain the charts.
6. Explain possible future improvements.


