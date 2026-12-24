# MySQL setup guide (Windows)

You need two things: **MySQL Server 8.x** (the database engine) and **MySQL Workbench** (the window where you write SQL). Both are free.

## 1. Download
- Go to the official MySQL site → *Downloads* → **MySQL Community (GPL) Downloads** → **MySQL Installer for Windows**.
- Choose the larger "mysql-installer-community" file (offline installer). On the next page click **"No thanks, just start my download."** — no account needed.

## 2. Install
1. Run the installer → choose **Custom** (or *Developer Default* if Custom is confusing).
2. Select **MySQL Server 8.x** and **MySQL Workbench 8.x**. Click *Next / Execute* until both are installed.
3. **Type and Networking:** keep *Development Computer*, port **3306**.
4. **Authentication:** keep the recommended (strong password encryption).
5. **Accounts and Roles:** set a **root password**. Write it down — e.g. in your phone notes. Without it you cannot log in.
6. **Windows Service:** keep "Configure MySQL Server as a Windows Service" and "Start at System Startup" ticked.
7. Click *Execute* → *Finish*.

## 3. Connect with Workbench
1. Open **MySQL Workbench**. Under *MySQL Connections* click **Local instance MySQL80** (or the `+` to create: host `127.0.0.1`, port `3306`, user `root`).
2. Enter the root password → **OK**. A query tab opens.
3. Type and run (click the ⚡ lightning icon, or **Ctrl + Enter** for the current line):
```sql
SELECT VERSION();
SHOW DATABASES;
```
You should see a version like `8.0.x` / `8.4.x` and a list of system databases. **Setup done.**

## 4. Running a script file (you will do this a lot)
For big data files (like the course datasets) do **not** open them in the editor — use:
**File → Run SQL Script… → choose the .sql file → Run.** Then refresh the *Schemas* panel (right-click → *Refresh All*).

## 5. Common problems

| Problem | Fix |
|---|---|
| Installer says *Visual C++ Redistributable* missing | Install it from the link the installer shows, then rerun |
| `Access denied for user 'root'` | Wrong password — retype carefully; Caps Lock off |
| `Can't connect to MySQL server on 127.0.0.1 (10061)` | Server not running: Windows search → *Services* → **MySQL80** → *Start* |
| Port 3306 already in use | Another MySQL/XAMPP is running — stop it, or choose port 3307 and use that in Workbench |
| Workbench freezes when opening a big .sql file | Use *File → Run SQL Script* instead of opening it |
| `Error Code: 1175` (safe update mode) on UPDATE/DELETE | *Edit → Preferences → SQL Editor* → untick **Safe Updates** → reconnect — or always use a `WHERE` on the primary key |
