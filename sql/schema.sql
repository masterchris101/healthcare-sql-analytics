-- Healthcare Operations SQL Analytics (SQLite)

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS prescriptions;
DROP TABLE IF EXISTS providers;
DROP TABLE IF EXISTS patients;

CREATE TABLE patients (
  patient_id INTEGER PRIMARY KEY,
  age INTEGER NOT NULL,
  gender TEXT NOT NULL
);

CREATE TABLE providers (
  provider_id INTEGER PRIMARY KEY,
  department TEXT NOT NULL
);

CREATE TABLE prescriptions (
  prescription_id INTEGER PRIMARY KEY,
  patient_id INTEGER NOT NULL,
  provider_id INTEGER NOT NULL,
  medication TEXT NOT NULL,
  fill_date TEXT NOT NULL, -- ISO date YYYY-MM-DD
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (provider_id) REFERENCES providers(provider_id)
);

CREATE TABLE transactions (
  transaction_id INTEGER PRIMARY KEY,
  prescription_id INTEGER NOT NULL,
  cost REAL NOT NULL,
  insurance_paid REAL NOT NULL,
  FOREIGN KEY (prescription_id) REFERENCES prescriptions(prescription_id)
);

-- Helpful indexes for analytics
CREATE INDEX idx_prescriptions_fill_date ON prescriptions(fill_date);
CREATE INDEX idx_prescriptions_provider ON prescriptions(provider_id);
CREATE INDEX idx_transactions_rx ON transactions(prescription_id);
