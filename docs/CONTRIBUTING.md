# Contributing Guide

Thank you for your interest in contributing to the **AIOps with Claude Skills** repository!

## How to Contribute

1. Fork the repository.
2. Create a branch for your feature (`git checkout -b feature/MyNewSkill`).
3. Commit your changes (`git commit -m 'Add skill to manage DNS'`).
4. Push to the branch (`git push origin feature/MyNewSkill`).
5. Open a Pull Request.

## Standards for New Skills

When creating a new Claude Skill, make sure to include:

1. **Source code:** In Python or Node.js.
2. **README.md:** Explaining what the skill does and how to use it.
3. **Example Spec:** A Markdown file in the `examples/` folder that your skill can interpret.
4. **Clear logs:** Use prefixes like `[AIOps Agent]` to facilitate debugging.

## AIOps Best Practices

- **Human-in-the-loop:** Automation scripts that modify infrastructure *always* must pause and request human approval before applying changes (`terraform apply`, `kubectl apply`, etc).
- **Idempotency:** Ensure that running your skill twice with the same `.spec.md` results in the same state.
- **Fail-safe:** Handle errors and provide clear messages if Markdown file parsing fails.
