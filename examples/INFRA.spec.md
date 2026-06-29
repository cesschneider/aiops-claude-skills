# Infrastructure Specification (INFRA.spec.md)

This document defines declaratively and in human-readable form the infrastructure needed for the payment service. The AIOps Agent will read this file to provision the resources.

## Service Context
- **Service Name:** PaymentGateway
- **Responsible Team:** Finance Squad
- **Criticality:** Tier 1 (High)

## Infrastructure Requirements

### Compute
- **Type:** Kubernetes Cluster (EKS)
- **Environment:** Production (`prod`)
- **Nodes:** Minimum 3, Maximum 10 (Auto-scaling enabled)
- **Instance Size:** Compute-optimized (e.g., c6g.large)

### Database
- **Engine:** PostgreSQL 14
- **Size:** 100GB (gp3)
- **High Availability:** Yes (Multi-AZ mandatory)
- **Backup:** 30-day retention

### Network and Security
- **Access:** Private (No public IP)
- **Encryption:** At rest (KMS) and in transit (TLS 1.3)

---
*Approved by: @techlead-finance*
