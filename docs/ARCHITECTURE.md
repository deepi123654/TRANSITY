# Transity Architecture

## 1. Clean Architecture
`Presentation -> Domain <- Data`

- Presentation: Widgets, pages, navigation and state (Bloc/Cubit).
- Domain: Entities, repository contracts and use cases. No Flutter/plugin/API dependencies.
- Data: Models/DTOs, repository implementations, API/local data sources and mappers.
- Core: configuration, dependency injection, errors, routing, themes and shared utilities.

### Proposed packages
```text
lib/
  core/
    config/
    di/
    error/
    network/
    routing/
    storage/
    theme/
  features/
    auth/
    customers/
    devices/
    warranties/
    repairs/
    claims/
    inventory/
    reports/
    notifications/
      data/
      domain/
      presentation/
  main.dart
```

Each feature contains `data`, `domain`, and `presentation` as needed.

## 2. Services
- AuthService/session and refresh
- User/Role authorization
- Customer and Device services
- WarrantyPolicy and eligibility service
- RepairJob workflow service
- Claims service
- Inventory/parts service
- Attachment/document service
- Notification service
- Reporting/analytics service
- Audit service
- Sync/conflict service

## 3. Recommended Database
The mobile SQLite database is an offline cache, not a source of truth for distributed writes. Server schema should use a relational database.

Key tables: `users`, `roles`, `permissions`, `user_roles`, `branches`, `customers`, `devices`, `warranty_policies`, `warranties`, `repair_jobs`, `job_status_history`, `diagnoses`, `estimates`, `claims`, `claim_events`, `parts`, `inventory_locations`, `stock`, `part_transactions`, `attachments`, `notifications`, `audit_events`, `sync_metadata`.

Important fields include UUID/string identifiers, tenant/branch IDs, immutable created/updated metadata, soft-delete flags, status and optimistic version/revision. Foreign keys and indexes are required for branch, status, customer, device and job lookups.

## 4. API and State
- REST/GraphQL behind repository contracts; Dio is the transport client.
- Bloc/Cubit for presentation state; get_it for composition; go_router for deep links/navigation.
- Cursor/pagination where possible and typed failures.

## 5. Security and Reliability
- Secure token storage; certificate/PINning policy where appropriate.
- Server-side RBAC/tenant checks; never rely only on the app.
- Audit sensitive reads/changes, signed URLs and short-lived attachment tokens.
- Idempotency keys for create/action requests.
- Sync with outbox, conflict versions and retry/backoff.

## 6. Android
- Kotlin/Gradle Android host configured by Flutter.
- Min SDK API 26; compile/target follow the approved stable Flutter/Android Studio toolchain.
- Runtime permissions only for features used (camera/photos/files/notifications).
- Release signing, obfuscation and Play App Signing outside source control.
