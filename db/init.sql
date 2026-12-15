-- Smart Vivarium Management System -- Group 6
-- Runs once, the first time the postgres container starts on an empty
-- db-data volume. If you change this file afterwards, recreate the volume:
--   docker compose down -v

-- Accounts (Login, Register, Settings pages)
CREATE TABLE users (
  id            SERIAL PRIMARY KEY,
  name          TEXT NOT NULL,
  email         TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  -- Settings page: temperature units, 'F' or 'C'
  units         CHAR(1) NOT NULL DEFAULT 'F' CHECK (units IN ('F', 'C')),
  created_at    TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Enclosures and their safe ranges (Dashboard, Enclosure pages)
CREATE TABLE enclosures (
  id              SERIAL PRIMARY KEY,
  user_id         INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name            TEXT NOT NULL,
  type            TEXT,
  -- The simulator's key, stored hashed; it can only add readings.
  device_key_hash TEXT,
  -- Safe ranges, stored in Celsius and percent relative humidity.
  temp_min_c      NUMERIC(5,2) NOT NULL,
  temp_max_c      NUMERIC(5,2) NOT NULL,
  humidity_min    NUMERIC(5,2) NOT NULL,
  humidity_max    NUMERIC(5,2) NOT NULL,
  -- Enclosure page: turn the simulated sensor on or off.
  simulator_on    BOOLEAN NOT NULL DEFAULT TRUE,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now(),
  CHECK (temp_max_c   >= temp_min_c),
  CHECK (humidity_max >= humidity_min)
);

CREATE INDEX idx_enclosures_user ON enclosures(user_id);

-- Animals (Animal Profile page)
CREATE TABLE animals (
  id                    SERIAL PRIMARY KEY,
  enclosure_id          INTEGER NOT NULL REFERENCES enclosures(id) ON DELETE CASCADE,
  name                  TEXT NOT NULL,
  species               TEXT NOT NULL,
  -- Days between feedings; used to work out the next due date.
  feeding_interval_days INTEGER NOT NULL CHECK (feeding_interval_days > 0),
  created_at            TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_animals_enclosure ON animals(enclosure_id);

-- Temperature and humidity readings, from the simulator or logged by hand
CREATE TABLE readings (
  id           BIGSERIAL PRIMARY KEY,
  enclosure_id INTEGER NOT NULL REFERENCES enclosures(id) ON DELETE CASCADE,
  temp_c       NUMERIC(5,2) NOT NULL,
  humidity     NUMERIC(5,2) NOT NULL,
  -- 'simulator' or 'manual'
  source       TEXT NOT NULL DEFAULT 'simulator'
                 CHECK (source IN ('simulator', 'manual')),
  -- In Range / Warning / Critical, worked out by the API when the
  -- reading is saved, so the Dashboard does not have to recompute it.
  status       TEXT NOT NULL DEFAULT 'in_range'
                 CHECK (status IN ('in_range', 'warning', 'critical')),
  recorded_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Dashboard asks for the latest reading per enclosure; history charts
-- ask for a time range.
CREATE INDEX idx_readings_enclosure_time
  ON readings(enclosure_id, recorded_at DESC);

-- Feeding Log page
CREATE TABLE feedings (
  id        SERIAL PRIMARY KEY,
  animal_id INTEGER NOT NULL REFERENCES animals(id) ON DELETE CASCADE,
  fed_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
  food_type TEXT,
  notes     TEXT
);

CREATE INDEX idx_feedings_animal_time ON feedings(animal_id, fed_at DESC);

-- Maintenance page
CREATE TABLE maintenance_tasks (
  id           SERIAL PRIMARY KEY,
  enclosure_id INTEGER NOT NULL REFERENCES enclosures(id) ON DELETE CASCADE,
  title        TEXT NOT NULL,
  due_at       TIMESTAMPTZ,
  done_at      TIMESTAMPTZ,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX idx_tasks_enclosure_due ON maintenance_tasks(enclosure_id, due_at);

-- Alerts page. Created by the API when a reading is out of range, and by
-- its scheduled checks (setInterval) for overdue feedings and tasks.
CREATE TABLE alerts (
  id           SERIAL PRIMARY KEY,
  enclosure_id INTEGER NOT NULL REFERENCES enclosures(id) ON DELETE CASCADE,
  -- What tripped: temperature, humidity, a missed feeding, an overdue task
  kind         TEXT NOT NULL
                 CHECK (kind IN ('temperature', 'humidity', 'feeding', 'maintenance')),
  severity     TEXT NOT NULL DEFAULT 'warning'
                 CHECK (severity IN ('warning', 'critical')),
  message      TEXT NOT NULL,
  resolved_at  TIMESTAMPTZ,
  created_at   TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- Alerts page lists unresolved alerts first.
CREATE INDEX idx_alerts_open ON alerts(enclosure_id, created_at DESC)
  WHERE resolved_at IS NULL;
