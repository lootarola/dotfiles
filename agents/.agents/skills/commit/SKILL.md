---
name: commit
description: Prepare Conventional Commit messages or commit changes. Use when the user asks to commit or prepare a commit.
---

# Commit changes

## Inspect the change

1. Run `git status` and inspect staged and unstaged diffs, relevant untracked files, and recent commit history. If the tree is clean, say there is nothing to commit. If there are unresolved conflicts, stop and report them.
2. Identify the files and hunks that belong to the user's change. Keep unrelated work, including unrelated pre-existing staged changes, out of the commit. For a large diff, use the file list and stat to organize the review, but account for every path and inspect the relevant hunks before committing.
3. Before staging, inspect paths that may contain credentials: `.env*`, `*.pem`, `*.key`, `*.p12`, `*.pfx`, and files named for credentials or secrets. A source file about secret handling is not itself a credential. Exclude actual or suspicious credential material and report it unless the user explicitly directs otherwise.

## Group and plan

- Keep one logical concern in one commit. Split only independent concerns; do not split a feature from its tests or documentation just because the file types differ. Group a cross-package fix by the problem it solves, not by directory. If a file mixes unrelated changes, stage only the relevant hunks when they can be separated reliably.
- For each group, identify its files, dominant commit type, optional scope, and message. Order independent groups by dependency, usually configuration or infrastructure before the behavior that uses it.
- Check whether the unpushed `HEAD` commit is a possible amend candidate when its purpose and files match a group. Verify it has not been pushed; if that cannot be established, do not amend. Never propose amending an older commit as though `git commit --amend` could target it. Amend only when the user explicitly requests it.
- Show a concise plan with each message and its files when there are multiple groups or an amend candidate. If asked only for messages or a plan, stop before staging. If asked to commit, carry out the plan unless the user has requested a separate approval step.

## Conventional Commit messages

Use `type(scope): description` or `type: description`. Select the dominant type from the change, matching established commit conventions:

| Type | Use for |
|---|---|
| `feat` | New capability or behavior |
| `fix` | Correct incorrect behavior |
| `enhancement` | Improve an existing capability without adding a new one |
| `refactor` | Restructure code without changing behavior |
| `perf` | Improve performance |
| `docs` | Documentation-only changes |
| `test` | Test-only changes |
| `style` | Formatting or lint-only changes |
| `build` | Build system or dependency changes |
| `ci` | CI pipeline changes |
| `chore` | Other tooling or maintenance |
| `revert` | Revert a previous commit |

- Derive a scope from the common package or module, using the most specific meaningful boundary. Omit it when changes span modules or the only possible scope is generic, such as `src` or the project root.
- Write an imperative subject in lowercase after the colon, with no trailing period and at most 72 characters. It should complete: "If applied, this commit will ___." For example, `fix(runner): release pool capacity after timeout`.
- Add a body only for non-obvious rationale or multiple material concerns. Separate it from the subject with a blank line; explain what changed and why, not the implementation mechanics. Use bullets when they clarify secondary concerns.
- Add a `BREAKING CHANGE:` footer for a public breaking change.

## Create and report

1. Stage only the intended files or hunks for each group. Do not use `git add -A` or a blanket `git reset HEAD`: both can disturb unrelated user work. If the existing index prevents a safe focused commit, stop and explain the conflict.
2. Review `git diff --cached --stat`, `git diff --cached --name-only`, and the final staged diff before each commit. Confirm that the message matches that exact diff and that no credential material is included.
3. Create the requested commits in plan order. Do not add `Co-Authored-By` or other AI attribution trailers. Never amend without the explicit request and unpushed-commit check above.
4. Report the resulting commit hashes and messages. Leave unrelated changes untouched.
