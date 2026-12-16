# SkiInfo

A web application for a ski resort, made with Django. It has four types of users: skiers, ski instructors, equipment sellers and administrators. Guests can look around without an account.

This was a team project of Team NeSkViK for the Principles of Software Engineering course at the University of Belgrade, School of Electrical Engineering.

## What the app can do

- **Guests** can see the ski school, the equipment for rent, the slopes and the weather, and they can register.
- **Skiers** can book ski lessons, rent equipment, change or cancel bookings, and rate instructors.
- **Instructors** can add lessons (date, time, price, group size), remove them and see who has booked them.
- **Equipment sellers** can add, change and delete equipment, and accept or reject rental requests.
- **Administrators** can change user roles and answer problems that users report.
- The weather page shows the current weather and a 5-day forecast for ski resorts in Serbia (OpenWeatherMap API).

## Technologies

- Python and Django
- MySQL
- Django templates, HTML, CSS, JavaScript, Bootstrap
- OpenWeatherMap API
- UML diagrams made in StarUML (`model1.mdj`)

## Project structure

```text
project_NeSkViK/
  DJANGO/
    app/                models, views, forms and URLs
    config/             Django settings
    templates/          HTML pages
    static/             CSS, JavaScript and images
    manage.py
    requirements.txt    Python packages
    .env.example        list of environment variables
  adminbaza.sql         database with tables and sample data (use this one)
  model1.mdj            UML model
  use case i dij sekvence/   use case, sequence and class diagrams
```

## How to run it locally

### Step 1: Install the required programs

1. **Python 3.10 or newer**, from https://www.python.org/downloads/. During installation, check *Add Python to PATH*. Check with `python --version`.
2. **MySQL 8 Server**, from https://dev.mysql.com/downloads/installer/. Remember the password you set for the `root` user.
3. **OpenWeatherMap API key** (only for the weather page): make a free account on https://openweathermap.org and copy your key from *My API keys*. A new key can take up to an hour to start working.

### Step 2: Download the project

```bash
git clone https://github.com/radivojevickristina/SkiInfo.git
cd SkiInfo/project_NeSkViK
```

### Step 3: Create the database

Create an empty database called `mydb` and import `adminbaza.sql` into it:

```bash
mysql -u root -p -e "CREATE DATABASE mydb CHARACTER SET utf8mb4"
mysql -u root -p mydb < adminbaza.sql
```

In PowerShell, the `<` operator doesn't work, so use this for the second command:

```powershell
Get-Content adminbaza.sql | mysql -u root -p mydb
```

You can also use MySQL Workbench: create the `mydb` schema, open `adminbaza.sql`, choose `mydb` as the default schema and run the script.

### Step 4: Install the Python packages

```bash
cd DJANGO
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

- `python -m venv venv` creates a separate Python environment for this project. You need to do this only once.
- `venv\Scripts\activate` turns the environment on. Do this every time you open a new terminal. On Linux or macOS, use `source venv/bin/activate`.
- `pip install -r requirements.txt` installs Django and the MySQL driver.

If PowerShell says that running scripts is disabled, run this once and then try `activate` again:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

### Step 5: Set the environment variables

The app reads passwords and keys from environment variables, so they are not stored in the code. The full list is in `DJANGO/.env.example`. In the same PowerShell window, set at least these two:

```powershell
$env:DB_PASSWORD = "your-mysql-root-password"
$env:OPENWEATHER_API_KEY = "your-openweathermap-key"
```

If your MySQL doesn't run on the default port 3306, also set `$env:DB_PORT`.

These values are only saved until you close the terminal. Next time, set them again.

### Step 6: Start the server

```bash
python manage.py runserver
```

Open **http://127.0.0.1:8000/gost_pocetna/** in the browser. This is the start page for guests.

### Step 7: Make an account

- Register on the *Registracija* page (http://127.0.0.1:8000/registracija/) and choose your role: skier, instructor or equipment seller.
- Administrators can't register through the page. To create an administrator account, run this (`kategorija=4` is the administrator role in the app):

  ```bash
  python manage.py shell -c "from app.models import Korisnik; Korisnik.objects.create_superuser('admin', 'admin@example.com', 'YourPassword123', kategorija=4)"
  ```

  This account can also log in to the Django admin panel at http://127.0.0.1:8000/admin/.

## Common problems

- **`Access denied for user 'root'`**: `DB_PASSWORD` is not set or is wrong. Set it in the same terminal where you run `runserver`.
- **`Can't connect to MySQL server`**: MySQL is not running, or it runs on a different port. Start the "MySQL80" service or set `DB_PORT`.
- **The weather page shows no data**: `OPENWEATHER_API_KEY` is not set, or the key is not active yet.
- **`Page not found` on http://127.0.0.1:8000/**: the app has no page at `/`. Open `/gost_pocetna/`.

## Team

<!-- TODO: add all team members and what each person did -->
- Kristina Radivojević: <!-- TODO: your part -->
- Vanja Milanović
- <!-- TODO -->

## Diagrams

| Use case diagram | Class diagram |
|---|---|
| ![Use case](project_NeSkViK/use%20case%20i%20dij%20sekvence/usecase.png) | ![Classes](project_NeSkViK/use%20case%20i%20dij%20sekvence/klase.png) |
