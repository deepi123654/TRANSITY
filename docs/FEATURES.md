# Transity Feature Documentation

## 1. Dashboard
Role-specific summary cards for open jobs, awaiting approval, SLA risk, claims, inventory and branch performance.

## 2. Customers
Create/search customers; contact preferences; consent; linked devices; job history.

## 3. Devices and Warranty
Register make/model/serial/IMEI, purchase proof, warranty dates and coverage. Eligibility outcomes distinguish approved, expired, not registered, excluded and manual review.

## 4. Repair Jobs
Intake and QR/barcode-ready identifiers; fault; diagnosis; estimates; status timeline; technician assignment; approvals; QA; handover.

### Statuses
Received -> Diagnosing -> Awaiting Approval -> Approved -> In Repair -> Quality Check -> Ready for Pickup -> Closed. Reopened/Cancelled/Claim Rejected are controlled exception states.

## 5. Claims
Claim payload/evidence, provider submission, decision, settlement/cost, appeal and audit history.

## 6. Parts and Inventory
Catalog/SKU, locations, stock thresholds, reservations, issue/return, cost and reconciliation.

## 7. Communications
Template-based in-app/email/SMS/push events for status, approval and pickup; delivery logs and opt-out handling.

## 8. Documents and Evidence
Encrypted attachments, photos and signatures, type/size validation, malware/provider scanning, retention and audit.

## 9. Reports
Jobs, aging, turnaround, technician productivity, repeat repairs, claims, parts usage and exports.

## 10. Administration
Branches, users/roles/permissions, warranties/policies, statuses, notification templates, integrations and audit logs.

## 11. MVP Backlog
P0: auth/RBAC, customers/devices, warranty eligibility, repair intake/tracking, claims, basic attachments, dashboard.

P1: inventory, templates/notifications, reports/exports, offline sync.

P2: manufacturer integrations, advanced BI, customer self-service, IoT/barcode enhancements.
