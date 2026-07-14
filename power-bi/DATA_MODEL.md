# Data model

```mermaid
erDiagram
    CUSTOMERS ||--o{ ACCOUNTS : owns
    CUSTOMERS ||--o{ DEVICES : uses
    CUSTOMERS ||--o{ IDENTITY_VERIFICATIONS : completes
    ACCOUNTS ||--o{ TRANSACTIONS : contains
    TRANSACTIONS ||--o| FRAUD_ALERTS : may_trigger
    FRAUD_ALERTS ||--|| INVESTIGATIONS : creates
```
