# Service Accounts

## User a Service Account with gcloud

### Impersonating a Service Account

- Prerequisites:
  - My user account must have the Service Account Token Create role on the service account
  - gcloud iam service-accounts add-iam-policy-binding \
    SERVICE_ACCOUNT_EMAIL \
    --member='user:YOUR_USER_EMAIL' \
    --role='roles/iam.serviceAccountTokenCreator'
- For a single command
  - gcloud compute instances list --impersonate-service-account=SERVICE_ACCT_EMAIL
- For a default session
  - gcloud config set auth/impersonate_service_account SERVICE_ACCT_EMAIL
  - gcloud config unset auth/impersonate_service_account

### Activating a Service Account Key

- gcloud auth activate-service-account --key-file=PATH_TO_YOUR_KEY_FILE.json


