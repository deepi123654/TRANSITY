# Transity Software Requirements Specification

## 1. Purpose and Scope
Transity is a mobile repair warranty management system for service centers. It records devices and customers, creates and tracks warranty repair jobs, manages authorizations and parts, captures technician/service evidence, and provides operational reporting.

## 2. Assumptions
- A backend/API is introduced for shared and multi-device operation.
- The Android application is the MVP delivery target.
- Regional warranty rules are configurable; the MVP uses organization-defined warranty periods and exclusions.
- Email/SMS/push integrations are provider adapters rather than core-domain dependencies.

## 3. Roles
- **Customer:** submit/access status and documents for their own jobs.
- **Front Desk/CSR:** register customers/devices, create jobs, communicate status, and collect payments.
- **Technician:** diagnose, update work, request parts, and close technical findings.
- **Warranty Administrator:** verify eligibility, approve/reject claims, and define warranty policies.
- **Inventory/Parts Manager:** maintain stock and allocate parts.
- **Branch/Service Manager:** approve exceptions, monitor SLA and reports.
- **System Administrator:** manage users, roles, branches, integrations and audit configuration.

## 4. Functional Requirements
- FR-01 Authentication and session management; MFA/provider integration may be enabled.
- FR-02 Role-based access control and branch/data scoping.
- FR-03 Customer CRUD and consent/contact preference management.
- FR-04 Device/product registration, identifiers, purchase/ownership and warranty documents.
- FR-05 Warranty eligibility calculation from purchase date, warranty period, coverage class and exclusions.
- FR-06 Repair job intake, diagnosis, estimate, approval, progress, completion and handover.
- FR-07 Claims submission/approval/rejection and manufacturer/vendor correspondence.
- FR-08 Parts/inventory reservation, issue and return.
- FR-09 Attachments/photos/signatures with secure metadata and retention.
- FR-10 Status and service notifications.
- FR-11 Dashboards, SLA/aging, turnaround, first-time-fix and claims reports.
- FR-12 Offline-capable local draft/cache; synchronization and conflict handling.
- FR-13 Audit trail for sensitive changes and role-controlled exports.

## 5. Non-functional Requirements
- Android 8.0+ (API 26+) target unless policy changes.
- Sensitive data encrypted in transit and at rest; least-privilege and tenant isolation.
- Accessible, responsive Material UI and internationalization-ready text.
- Action acknowledgement within 2 seconds for normal local operations; API targets documented per release.
- 99.9% availability target for hosted services (excluding planned outages).
- Backups, recovery, observability and privacy retention controls.
- Automated unit, widget and integration tests for critical workflows.

## 6. Core Workflows
### 6.1 Warranty repair
Intake -> device and warranty validation -> diagnosis -> estimate/authorization -> parts allocation -> repair -> QA -> completion/handover.

### 6.2 Warranty claim
Job/reason capture -> evidence -> eligibility check -> submit -> provider decision -> customer notification -> close or appeal.

### 6.3 Parts issue
Technician request -> stock/manager approval -> reservation -> issue -> usage/return -> inventory transaction and job cost.

## 7. Acceptance Criteria
- Authorized users cannot access out-of-scope branch/customer data.
- Ineligible jobs require explicit policy outcome and reason.
- Status transitions reject illegal jumps and create audit events.
- Offline drafts synchronize once and do not duplicate jobs.
- Reports reconcile to underlying job/claim totals.
- Attachments and PII follow configured retention/deletion rules.

## 8. Traceability
Use IDs FR-xx, NFR-xx and UC-xx in tests and backlog items.
