---
name: pr
description: Prepare or create a GitHub pull request. Use when asked to draft, open, or update a PR; review the full branch, examples, related issues, and documentation impact.
---

# Prepare a PR

## Inspect the branch

1. Identify the current branch, its upstream, recent commits, and any existing PR. Determine the target branch from the user's request, existing PR, repository configuration, or default branch. The feature branch's upstream is usually its push destination, not its PR target. Do not assume the target is `master` or `develop`; ask only when it cannot be established safely.
2. Fetch the selected target branch from `origin` before evaluating freshness. Compare the branch with that target from their merge base: inspect every introduced commit, the complete file list and relevant diff, plus staged, unstaged, and untracked changes intended for the PR. If a large diff needs sampling, still account for every changed path. Do not describe uncommitted work as though it were already in the PR.
3. Check whether the branch contains the target tip and whether it has conflicts. If it is behind or diverged, report the actual state and ask whether to rebase, proceed as-is, or cancel. Rebase only when requested; stop on conflicts without discarding changes. Being behind alone does not imply that unrelated commits will appear in the PR.
4. Review documentation affected by the full branch change set. Resolve missing or stale documentation before publication. Include intended outstanding work in commits through the `commit` skill before pushing; leave unrelated changes untouched.

## Gather optional details

- Ask for an issue number or URL and whether the relationship is `Related`, `Fixes`, or `Closes` only when the request refers to an issue but omits what is needed. Omit `## Related` when there is no related issue. Use `Fixes` or `Closes` only when the PR actually resolves that issue.
- Include an example when requested or when it materially clarifies an API, configuration, output, or internal behavior change. For code-only changes, prefer a short before/after snippet from the diff when it shows the effect more clearly than prose. Omit the section when no concise example adds information. Ask which kind of example the user wants only if the choice cannot be inferred: `json`, `yaml`, `logs`, `images`, or code.

## Write the title and description

- Choose a concise Conventional Commit-style PR title from the branch's overall purpose. Use a representative commit subject only when it describes the whole PR; otherwise write a title that does. Match the repository's recent title style.
- Write a conversational, technical summary of what changed and why. Read the code and tests behind the commits; do not build the description from commit subjects alone. Use an emoji heading and a short `## Changes` list with relevant emoji bullets for the main changes, not one bullet per file.
- Use the structure below for the emoji heading, summary, motivation, changes, optional example, and optional related issue without repeating the same point.

```markdown
# <emoji> <concise change title>

## Description
<what changed>

## Motivation and Context
<why it changed>

## Changes
- <emoji> <main change>

## Example
<only when useful or requested>

## Related
<Related|Fixes|Closes> #<issue>
```

Omit optional sections entirely when they do not apply.

For an example, use the branch diff and real repository usage as evidence:

| Kind | Content |
|---|---|
| `json` | Show concise Before and After request, response, or schema examples from the target branch and current branch when both states can be verified; use `json` fences. |
| `yaml` | Search tests, end-to-end scenarios, docs, and examples for pipeline or configuration usage. Adapt verified usage or derive a minimal example from the changed code; use a `yaml` fence. |
| `logs` | Show Before and After command output when available. Use a `text` fence; label any illustrative output clearly. |
| `images` | Use provided image links or attachments. If an image must be supplied later, leave a clear placeholder only in a draft PR and report it. |
| Code | Show focused Before and After snippets from the target branch and current branch, with the correct language fences. |

Never invent a response, log, image, or behavior to fill an example. If evidence is missing, omit the example or state exactly what the author must add.

## Publish

1. Prepare the exact title and body for review. If the user asked only for a draft description, stop here. If the user asked to create or update the PR, continue with that authorization; ask only for a missing decision that affects publication.
2. Confirm `gh` is available and authenticated. Push the current branch only when needed for the requested PR. If a PR already exists, update it instead of creating a duplicate. Write the body to a temporary file and pass it with `--body-file` so formatting and literal examples are preserved.
3. Create a draft PR by default. Mark it ready only when the user requested a ready PR and the work is complete. Return the PR URL, target branch, and any unresolved example or documentation items.
