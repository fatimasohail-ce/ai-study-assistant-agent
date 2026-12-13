# StudyGenie closure checklist — 13 December 2026

## Evidence
Original ZIP contains Flutter question input, Python standard-library HTTP server (/ask), optional Gemini adapter, 12 passing Python unit tests. Added /health and 7 HTTP integration tests with mocked AI. Actual live Gemini and Flutter tests remain outstanding.

GitHub main README was retrieved on 13 December; it claims FastAPI and /chat, which disagree with the inspected implementation. The original remote README is preserved in REMOTE_README_SNAPSHOT.md. Use the actual /ask implementation and local run instructions.

## Course project status
Sprint 1: remote README records 21 of 24 points completed (5 of 6 stories); this is historical documentation, not a fresh Jira verification.
Sprint 2: screenshot shows all 14 points in progress:
- SCRUM-5: UI implementation present; run Flutter test and end-to-end demo.
- SCRUM-6: Gemini adapter implemented; verify live model with valid local credentials.
- SCRUM-8: validation and error handling; Python and HTTP tests pass.
- SCRUM-10: unit/HTTP tests pass; Flutter and live model testing outstanding.
Sprints 3–4: obtain actual acceptance criteria and verify/create only approved work. Do not invent completed tickets or retroactive metrics.

## Release gate
- [ ] Authorized collaborator pushes reviewed changes to a feature branch and opens PR.
- [ ] Run Python tests and Flutter tests on a machine with Flutter installed.
- [ ] Configure Gemini credentials locally and run end-to-end test.
- [ ] Verify all sprint acceptance criteria with team; update Jira with test evidence.
- [ ] Merge reviewed changes and close only verified work.
- [ ] Final report/demo and remaining sprint scope reviewed against course rubric.
