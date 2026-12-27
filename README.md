# ResQ Nepal – Engineering Project

ResQ Nepal is a disaster management application developed using Flutter and Dart.

## Project Overview
The application aims to support disaster reporting, emergency response, and disaster preparedness.

## Technologies Used
- Flutter
- Dart
- SQLite
- C++
- Visual Studio Code

## Main Features
- User Login and Registration
- Disaster Reporting
- SOS Emergency Button
- Emergency Contacts
- Disaster Safety Guides
- News and Alerts
- Admin Panel
- Statistics Dashboard

## Database
The project uses SQLite with seven tables:
1. users
2. disaster_reports
3. sos_alerts
4. emergency_contacts
5. safety_guides
6. alerts
7. report_status_history

```mermaid
erDiagram
    users {
        INTEGER id PK
        TEXT name
        TEXT email UK
        TEXT phone
        TEXT password_hash
        TEXT password_salt
        TEXT role
        TEXT created_at
    }

    disaster_reports {
        INTEGER id PK
        INTEGER user_id FK
        TEXT disaster_type
        TEXT description
        TEXT district
        TEXT municipality
        TEXT severity
        TEXT status
        TEXT created_at
    }

    sos_alerts {
        INTEGER id PK
        INTEGER user_id FK
        REAL latitude
        REAL longitude
        TEXT created_at
    }

    emergency_contacts {
        INTEGER id PK
        TEXT name
        TEXT phone
        TEXT contact_type
        TEXT district
    }

    safety_guides {
        INTEGER id PK
        TEXT title
        TEXT disaster_type
        TEXT instructions
    }

    alerts {
        INTEGER id PK
        TEXT title
        TEXT message
        TEXT district
        TEXT created_at
        INTEGER is_active
    }

    report_status_history {
        INTEGER id PK
        INTEGER report_id FK
        TEXT old_status
        TEXT new_status
        TEXT changed_at
    }

    users o|--o{ disaster_reports : submits
    users o|--o{ sos_alerts : creates
    disaster_reports ||--o{ report_status_history : tracks
```

## Development
This project is being developed as an engineering group project.