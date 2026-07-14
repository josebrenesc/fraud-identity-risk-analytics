# Data Dictionary

All entities and records are synthetic.

## `customers`

| Column | Description |
|---|---|
| `customer_id` | Unique synthetic customer identifier |
| `signup_date` | Date the customer joined the fictional platform |
| `age_group` | Age range used for segmentation |
| `country` | Customer country code |
| `customer_segment` | Standard, Premium, or Small Business |
| `risk_tier` | Operational customer risk category |
| `email_verified` | Whether email verification was completed |
| `phone_verified` | Whether phone verification was completed |

## `accounts`

| Column | Description |
|---|---|
| `account_id` | Unique account identifier |
| `customer_id` | Customer foreign key |
| `account_open_date` | Account opening date |
| `account_status` | Active, Restricted, or Closed |
| `account_type` | Checking, Savings, or Digital Wallet |
| `income_band` | Synthetic customer income band |

## `devices`

| Column | Description |
|---|---|
| `device_id` | Unique device identifier |
| `customer_id` | Customer foreign key |
| `device_type` | Mobile, Desktop, or Tablet |
| `operating_system` | Synthetic operating system |
| `first_seen_date` | First observed date |
| `trusted_device` | Whether the device was previously trusted |
| `vpn_or_proxy` | Synthetic VPN/proxy indicator |

## `transactions`

| Column | Description |
|---|---|
| `transaction_id` | Unique transaction identifier |
| `account_id` | Account foreign key |
| `device_id` | Device identifier; UNKNOWN represents a missing raw value |
| `transaction_datetime` | Transaction timestamp |
| `channel` | Transaction channel |
| `transaction_type` | Purchase, Transfer, Withdrawal, or Bill Payment |
| `merchant_category` | Synthetic merchant or transaction category |
| `amount_usd` | Transaction amount in USD |
| `currency` | Transaction currency |
| `country` | Transaction country code |
| `is_cross_border` | Whether transaction country differs from customer country |
| `failed_login_attempts_24h` | Failed logins during the prior 24 hours |
| `account_age_days` | Account age when the transaction occurred |
| `transaction_status` | Approved, Declined, or Reversed |
| `risk_score` | Synthetic rule-based score from 1 to 99 |
| `confirmed_fraud` | Whether investigation confirmed fraud |

## `identity_verifications`

| Column | Description |
|---|---|
| `verification_id` | Unique verification identifier |
| `customer_id` | Customer foreign key |
| `verification_datetime` | Verification timestamp |
| `verification_method` | Verification workflow |
| `document_type` | Document submitted |
| `country_match` | Whether document and customer countries match |
| `selfie_match_score` | Synthetic selfie-match score |
| `document_quality_score` | Synthetic document-quality score |
| `attempt_number` | Verification attempt number |
| `decision` | Approved, Rejected, or Manual Review |
| `review_required` | Whether manual review is required |

## `fraud_alerts`

| Column | Description |
|---|---|
| `alert_id` | Unique fraud-alert identifier |
| `transaction_id` | Transaction foreign key |
| `alert_datetime` | Alert timestamp |
| `rule_name` | Rule that generated the alert |
| `risk_score` | Risk score at alert creation |
| `alert_priority` | Low, Medium, High, or Critical |
| `alert_status` | Closed, Open, Under Review, or Escalated |
| `assigned_team` | Synthetic investigation team |

## `investigations`

| Column | Description |
|---|---|
| `investigation_id` | Unique investigation identifier |
| `alert_id` | Fraud-alert foreign key |
| `opened_datetime` | Investigation opening timestamp |
| `closed_datetime` | Investigation closing timestamp |
| `investigator_team` | Assigned team |
| `investigation_outcome` | Confirmed Fraud, False Positive, Inconclusive, or Pending |
| `fraud_loss_usd` | Confirmed fraud loss |
| `recovered_amount_usd` | Recovered loss amount |
| `resolution_hours` | Time to resolution |
| `escalation_required` | Whether escalation was required |
