A MySQL database for a parking enforcement system: vehicles and owners, violations and fines,
employees, teams and salary payments.
Course project for *Databases*, Technical University of Sofia.

**Features:** foreign keys and CHECK constraints, audit log trigger on payments,
stored procedure `fines_reminders` that lists overdue unpaid fines.

## Setup
```bash
mysql -u root -p < penalty_parking_system.sql
```

All data in the database is fictional.
