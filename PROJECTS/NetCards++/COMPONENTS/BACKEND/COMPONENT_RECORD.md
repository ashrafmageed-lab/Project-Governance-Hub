# NC-BACKEND Component Record
- Repository: https://github.com/ashrafmageed-lab/netcards-whatsapp-automation
- Scope: WhatsApp webhooks, orders, reservation, card dispensing, outbound queue and official messaging.
- Data authority: WhatsApp orders and central reservation/dispensing.
- Execution/test details: refer to project-level TASK/TEST records tagged NC-BACKEND.
- Do not mix Android test results into this component record.
## Current Backend checkpoint — 2026-12-27
- PR #7: OPEN / DRAFT / NOT MERGED.
- Branch: `feat/backend-reconcile-gravity-2026-12-26`.
- Current GitHub head: `1348d80479b7d62ef1014f73d7bce9a58bff6e60`.
- Three monotonic delivery-status regression cases are reported PASS on this SHA; raw execution artifacts are not yet independently reviewed. See project TEST-0020 / TASK-0024.
- The earlier six-command test batch is evidence-corroborated only on SHA `21112a5a42c141529b4cf44024f6c2f79195bdf3`; do not transfer that status to later commits.
- Keep RISK-0012 OPEN pending raw evidence review and independent review. Local SQLite/test-harness evidence is not proof of live D1 concurrency or production delivery.
