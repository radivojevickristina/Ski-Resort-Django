# ⛷️ SkiInfo — Ski Resort Web Application

A Django web application for a ski resort. It covers ski-school lesson booking, equipment rental, slope information, and weather forecasts, and serves skiers, instructors, equipment sellers, and administrators.

Team project by **Team NeSkViK** for the *Principles of Software Engineering* course at the University of Belgrade, School of Electrical Engineering.

## Features

| Role | Capabilities |
|---|---|
| **Guest** | Browse the ski school, equipment, slopes, and weather forecast; register |
| **Skier** | Book ski lessons, rent equipment, change or cancel bookings, rate instructors |
| **Instructor** | Create and remove lessons (date, time, price, group size), see their schedule |
| **Equipment seller** | Add, edit, and delete equipment; accept or reject rental requests |
| **Administrator** | Change user roles, handle reported problems, Django admin panel |

Other features:
- Current weather and 5-day forecast for ski resorts in Serbia (OpenWeatherMap API)
- Custom user model with role-based access (`AbstractBaseUser`)
- Password change and user support (problem reporting) page

## Tech stack

- **Backend:** Python, Django
- **Database:** MySQL
- **Frontend:** Django templates, HTML, CSS, JavaScript, Bootstrap
- **External API:** OpenWeatherMap
- **Design:** UML use-case, sequence, and class diagrams (StarUML, `model1.mdj`)

## Project structure

```text
project_NeSkViK/
├── DJANGO/
│   ├── app/                  # Models, views, forms, URLs
│   ├── config/               # Django settings
│   ├── templates/            # HTML templates
│   ├── static/               # CSS, JS, images
│   └── manage.py
├── bazakonacna.sql           # MySQL schema and data
├── model1.mdj                # UML model (StarUML)
└── use case i dij sekvence/  # Use-case, sequence, and class diagrams
```

## Running locally

Prerequisites: Python 3.10+ and MySQL 8.

```bash
# 1. Database
mysql -u root -p -e "CREATE DATABASE mydb"
mysql -u root -p mydb < project_NeSkViK/bazakonacna.sql

# 2. Dependencies
cd project_NeSkViK/DJANGO
python -m venv venv
venv\Scripts\activate          # Linux/macOS: source venv/bin/activate
pip install -r requirements.txt
```

3. Set the environment variables listed in `DJANGO/.env.example`. At minimum, set `DB_PASSWORD` and `OPENWEATHER_API_KEY`:

```powershell
$env:DB_PASSWORD = "your-mysql-password"
$env:OPENWEATHER_API_KEY = "your-openweathermap-key"
```

4. Start the server:

```bash
python manage.py runserver     # http://127.0.0.1:8000
```

## Team

<!-- TODO: list team members and your part, e.g.: -->
- **Kristina Radivojević**: <!-- TODO: e.g. equipment rental module, reservations, … -->
- Vanja Milanović
- <!-- TODO -->

## Diagrams

| Use case | Class diagram |
|---|---|
| ![Use case](project_NeSkViK/use%20case%20i%20dij%20sekvence/usecase.png) | ![Classes](project_NeSkViK/use%20case%20i%20dij%20sekvence/klase.png) |
