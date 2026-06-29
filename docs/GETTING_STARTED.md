# Getting Started: AIOps with Claude Skills

This guide will help you set up the environment and run your first Claude Skill for infrastructure provisioning.

## 1. Setting Up the Environment

Run the setup script to ensure all dependencies are installed and permissions are correct:

```bash
cd scripts/
./setup.sh
```

## 2. Understanding the Architecture

Our Spec-Driven Development (SDD) approach works in three layers:

1. **Intention (Markdown):** The developer writes what they need (e.g., `DATABASE.spec.md`).
2. **Agent (Claude Skill):** Claude reads the Markdown, understands the context, and translates it to code.
3. **Execution (Terraform/Kubernetes):** The code is validated by a human and applied to the cloud.

## 3. Running Your First Skill

Let's provision a database using the `/provision-database` skill.

1. Open the terminal where Claude Code is configured.
2. Navigate to the repository root folder.
3. Execute the command passing the example specification file:

```bash
node skills/provision-database/index.js examples/DATABASE.spec.md
```

### What will happen?

The script will simulate the behavior of the AIOps Agent:
1. Read the `DATABASE.spec.md` file.
2. Extract the variables (`environment`, `engine`, `size`).
3. Generate a `terraform.tfvars` file.
4. Simulate the execution of `terraform init` and `terraform plan`.

## 4. Next Steps

- Explore the `/remediate-incident` skill in `skills/remediate-incident/`.
- Modify the Terraform templates in `terraform/` to match your company's reality.
- Create your own skill based on these examples!
