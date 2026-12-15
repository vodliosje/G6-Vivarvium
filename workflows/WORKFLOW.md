# Smart Vivarium Management System — Workflow

Group 6

## Diagram

```mermaid
flowchart LR
    User["User<br/>Web browser<br/>(computer or phone)"]

    subgraph Docker["Docker (docker compose)"]
        Client["Client<br/>React pages<br/>(Node container)"]
        API["API Server<br/>Node.js + Express<br/>(login, alerts, checks)"]
        DB[("Database<br/>PostgreSQL<br/>(all saved data)")]
        Sim["Sensor Simulator<br/>Simulated temperature<br/>and humidity readings"]
        Alerts["Alert Checks<br/>Every reading +<br/>every 15 minutes"]
    end

    User -->|"1. Opens the site"| Client
    Client -->|"Pages, charts, alerts"| User
    Client -->|"2. Requests (HTTPS + login token)"| API
    API -->|"Only this user's data"| Client
    API -->|"3. Save / read"| DB
    DB -->|"Results"| API
    Sim -->|"4. Sends readings (device key)"| API
    API <-->|"5. Out of range? Create alert"| Alerts
```

## How it works

1. The user opens the website and logs in.
2. The React pages send requests to the API with the user's login token.
3. The API saves and reads data in PostgreSQL.
4. The simulator sends readings to the API every 5 minutes.
5. The API checks each reading and creates alerts, which the user sees on the Dashboard and Alerts pages.

## Who has access to the data

| Who        | Access                                                      |
| ---------- | ----------------------------------------------------------- |
| User       | Only their own enclosures, animals, readings, and alerts.   |
| API server | The only part that can read or write the database.          |
| Simulator  | Can only add readings, using a device key.                  |
| Database   | Not open to the internet; reachable only inside Docker.     |
| Developers | Database access for maintenance only; passwords are hashed. |
