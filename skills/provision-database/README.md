# Skill: `/provision-database`

This skill automates the creation of relational databases (PostgreSQL/MySQL) by interpreting Markdown specification files (`.spec.md`) and translating them to Terraform configurations.

## How to use

In the terminal with Claude Code:

```bash
> /provision-database ../../examples/DATABASE.spec.md
```

## What the skill does:

1. **Reads and parses** the Markdown file.
2. **Extracts business intentions** (Environment, Engine, Size, HA).
3. **Generates** a `terraform.tfvars` file.
4. **Executes** `terraform init` and `terraform plan`.
5. **Pauses** requesting human approval (Human-in-the-loop).
6. **Applies** the changes with `terraform apply`.
