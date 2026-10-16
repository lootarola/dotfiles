---
name: issue
description: Draft and create a GitHub bug or feature issue from a user description and optional local file context. Use when the user asks to open, file, or create an issue.
---

# Create GitHub Issue

Use the user's request as the issue description; treat any mentioned local files as context to inspect. If the description is missing, ask for it.

Infer `bug` or `feature`. If the distinction materially affects the issue and cannot be inferred, ask a concise question. Draft a title of at most 72 characters and a self-contained body:

- Bugs: Description, Steps to reproduce, Expected behavior, Actual behavior, and Context when files were inspected.
- Features: Description, Proposed behavior, and Context when files were inspected.

Use short `TODO` placeholders only for essential unknown details. Default labels are `bug` and `enhancement` respectively; do not ask about labels unless the user requests a label or label choice is necessary.

Show the title, body, and labels for approval before creating anything. On approval, verify that `gh` is installed and authenticated, then create the issue with `gh issue create` and return its URL. Do not create, edit, label, or comment on an issue without explicit approval of the draft.
