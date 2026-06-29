# AIOps with Claude Skills: Intelligent Infrastructure Automation

This repository contains all the examples, scripts, Terraform modules, and Claude Skills presented in the talk "AIOps with Claude Skills: Intelligent Infrastructure Automation". The goal is to provide a practical starting point for platform engineers and SREs who want to adopt Spec-Driven Development (SDD) and AI agents in their daily operations.

## 🚀 Overview

The transition from "ClickOps" and imperative script-based automation to a declarative, intention-driven approach (Spec-Driven Development) allows infrastructure teams to drastically reduce provisioning time, MTTR, and human error rates.

This repository demonstrates how to use **Claude Skills** (custom tools for Claude) to act as an intelligent operations agent.

## 📂 Repository Structure

```text
aiops-claude-skills/
├── docs/                   # Detailed architecture documentation and guides
├── examples/               # Specification examples (INFRA.spec.md, INCIDENT.spec.md)
├── scripts/                # Utility scripts for setup and testing
├── skills/                 # Claude Skills implementation in Python/Node
│   ├── audit-infra/
│   ├── provision-database/
│   ├── provision-infra/
│   └── remediate-incident/
└── terraform/              # Terraform modules (Base templates)
    ├── database/
    ├── kubernetes/
    ├── monitoring/
    └── networking/
```

## 🛠️ Included Claude Skills

1. **`/provision-infra`**: Reads an `INFRA.spec.md` file, translates business requirements into Terraform code using approved modules, and applies changes via CI/CD pipeline.
2. **`/remediate-incident`**: Analyzes alerts from Prometheus/Grafana, investigates logs, proposes a fix, and (with approval) applies remediation via Kubernetes or Terraform.
3. **`/audit-infra`**: Checks the current state of infrastructure against security and compliance policies, generating detailed reports.
4. **`/provision-database`**: Recommended entry-level skill for beginners. Creates PostgreSQL databases based on simple parameters, handling credentials and networking.

## 🏁 Getting Started

### Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.5.0
- [Claude Code](https://docs.anthropic.com/claude/docs/claude-code) or Agent SDK configured
- AWS credentials configured (`~/.aws/credentials`)
- Kubernetes CLI (`kubectl`)

### Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/cesarschneider/aiops-claude-skills.git
   cd aiops-claude-skills
   ```

2. Follow the guide in `docs/GETTING_STARTED.md` to set up your first skill.

## 🤝 Contributing

Contributions are welcome! Read `docs/CONTRIBUTING.md` to understand our Pull Request submission process and code standards.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---
*Presented by César Schneider | [cesarschneider.dev](https://cesarschneider.dev) | [LinkedIn](https://linkedin.com/in/cesarschneider)*
