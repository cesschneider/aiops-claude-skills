# Skill: `/remediate-incident`

This skill demonstrates Claude's ability to act as a level-1 SRE engineer, analyzing alerts, investigating logs, and proposing automatic fixes.

## How to use

In the terminal with Claude Code:

```bash
> /remediate-incident ../../examples/incident_payload.json
```

## What the skill does:

1. **Parses** the incident payload (e.g., webhook from Prometheus/PagerDuty).
2. **Simulates investigation** by searching logs (e.g., discovers Out of Memory - OOM errors).
3. **Proposes a remediation plan** that is clear and readable.
4. **Generates the necessary command** (e.g., `kubectl` command).
5. **Requests approval** before applying the change to infrastructure.
