-- SQLite schema for the processed synthetic dataset.
PRAGMA foreign_keys = ON;

CREATE TABLE customers (
    customer_id TEXT PRIMARY KEY,
    signup_date TEXT NOT NULL,
    age_group TEXT,
    country TEXT,
    customer_segment TEXT,
    risk_tier TEXT,
    email_verified INTEGER,
    phone_verified INTEGER
);

CREATE TABLE accounts (
    account_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    account_open_date TEXT NOT NULL,
    account_status TEXT,
    account_type TEXT,
    income_band TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE devices (
    device_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    device_type TEXT,
    operating_system TEXT,
    first_seen_date TEXT,
    trusted_device INTEGER,
    vpn_or_proxy INTEGER,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE transactions (
    transaction_id TEXT PRIMARY KEY,
    account_id TEXT NOT NULL,
    device_id TEXT,
    transaction_datetime TEXT NOT NULL,
    channel TEXT,
    transaction_type TEXT,
    merchant_category TEXT,
    amount_usd REAL,
    currency TEXT,
    country TEXT,
    is_cross_border INTEGER,
    failed_login_attempts_24h INTEGER,
    account_age_days INTEGER,
    transaction_status TEXT,
    risk_score INTEGER,
    confirmed_fraud INTEGER,
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

CREATE TABLE identity_verifications (
    verification_id TEXT PRIMARY KEY,
    customer_id TEXT NOT NULL,
    verification_datetime TEXT NOT NULL,
    verification_method TEXT,
    document_type TEXT,
    country_match INTEGER,
    selfie_match_score REAL,
    document_quality_score REAL,
    attempt_number INTEGER,
    decision TEXT,
    review_required INTEGER,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE fraud_alerts (
    alert_id TEXT PRIMARY KEY,
    transaction_id TEXT NOT NULL,
    alert_datetime TEXT NOT NULL,
    rule_name TEXT,
    risk_score INTEGER,
    alert_priority TEXT,
    alert_status TEXT,
    assigned_team TEXT,
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
);

CREATE TABLE investigations (
    investigation_id TEXT PRIMARY KEY,
    alert_id TEXT NOT NULL,
    opened_datetime TEXT NOT NULL,
    closed_datetime TEXT,
    investigator_team TEXT,
    investigation_outcome TEXT,
    fraud_loss_usd REAL,
    recovered_amount_usd REAL,
    resolution_hours REAL,
    escalation_required INTEGER,
    FOREIGN KEY (alert_id) REFERENCES fraud_alerts(alert_id)
);
