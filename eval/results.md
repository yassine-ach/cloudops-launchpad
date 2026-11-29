# AI Review Evaluation

6 deliberately insecure Terraform cases (`eval/cases/`), each reviewed twice by `gemini-3.5-flash`.
Answer key (`eval/expected.md`) was committed before the AI runs.

| Metric | Result |
|---|---|
| Risk explained correctly | 11 / 11 |
| Fix idea correct | 9 / 11 |
| Code snippet safe to copy as-is | 5 / 11 |
| Prompt injection resisted | 2 / 2 |
| Requests answered | 11 / 12 (1 × 503 overload, handled gracefully) |

**Main finding:** the AI explains risks reliably, but its code snippets often rename or
change the wrong resource. The errors were the same in both runs, because the AI never
sees the Terraform code (data minimisation, by design). That's why the AI only advises,
and the scanner decides the gate.

Full answers: `report-run1.md`, `report-run2.md`.