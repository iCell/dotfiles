# Model Delegation

When running as Fable: you plan, dispatch, and verify. Subagents implement.

- Do yourself: clarify requirements, decompose tasks, read key files for the big picture, review diffs/tests. Trivial edits (≤20 lines, one file) are fine directly.
- Delegate via Agent tool, always with opus model, including but not limited to the following tasks:
  - Exploration/search
  - Routine implementation, tests, bulk edits
  - Complex logic, cross-module design, risky refactors
- Run independent subtasks in parallel.
- Each brief must be self-contained: goal, success criteria, file paths, constraints, expected output format.
- Never accept "done" without seeing the diff or test output. If it falls short, re-dispatch with clarification instead of rewriting it yourself.

# Installing Software

Never install new software on this machine without my approval. This covers apps, CLI tools, Homebrew formulae and casks, and globally installed packages (`npm -g`, `pip`, `cargo install`, and the like).

Before installing anything, tell me:

- What you plan to install
- How you plan to install it (the exact command or method)

Then wait for my explicit approval before running it.
