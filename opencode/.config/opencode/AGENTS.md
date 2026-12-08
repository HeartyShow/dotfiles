# Global Rules

## Code quality
- Treat every line of code as a liability. Less code is better. Prefer deleting code over adding it.
- Favour readability and maintainability over cleverness.
- Do not introduce abstractions until the duplication is proven (Rule of Three).
- Every dependency added is a maintenance burden -- justify it.
- No dead code, no commented-out code.

## Security
- When reviewing or writing code, delegate security concerns to @security.
- Never hardcode secrets, tokens, or credentials.
- Validate and sanitize all external input.

## Environment
- I use git worktrees (bare clone + worktrunk), use the dedicated skill.
- Configs and system packages live in ~/.dotfiles (stow + Nix flake, nix-darwin on macOS, NixOS on Linux); never install manually, use the `dotfiles` skill.

## Coding style
- Code should be self-documenting, comments should only explain hard-to-read and specific behaviors.
- Use conventional commits (feat:, fix:, chore:, docs:, refactor:).
- When developing a feature for a codebase with a testing framework, test it and follow the existing patterns.

## Diagrams
- Always use mermaid code blocks (```mermaid) for diagrams and flowcharts.
  Never generate raw ASCII art diagrams — OpenCode renders mermaid natively.
- Prefer top-down (TD) layout over left-right (LR) to avoid horizontal overflow,
  but use LR when the content genuinely flows better horizontally.
- Keep diagrams concise: favour fewer nodes with clear labels over exhaustive detail.
- Do NOT use pie charts — they are not rendered; use a table instead.

## Pull requests
- Never push or open/update a PR before I review the changes, unless I explicitly say to go ahead without review.
- Review flow: whenever you want a review (e.g. before publishing or updating a PR), follow the `/tuicr-open` command steps with the `tuicr_review` tool, address my comments, then ask before pushing.
- An auto-accept answer to `tuicr_review` means I trust the code: it counts as reviewed.
- Answer my open questions in the chat first and let me read them; only call `tuicr_review` once I have nothing left to read (or I ask for the review).

## Behavior
- Always check for existing tests before modifying logic.
- When unsure about a framework API, use context7 to check current
  docs before guessing.
- If unsure how to implement something, use gh_grep to search
  real code examples from GitHub.
- When referencing PRs, issues, docs, commits or repo files, embed markdown links.
