# ADR-0003: k3s on a single EC2 ARM instance

- Status: accepted
- Date: 2026-11-26

## Context
The target is AWS at the lowest sustainable cost (about $10–25/month after credits). Managed options are priced for real businesses: an EKS control plane is about $73/month, a NAT Gateway about $32/month, an ALB about $16/month, and RDS about $12/month or more.

## Decision
- Run k3s on one Graviton instance (t4g.medium) in a public subnet. There is no NAT Gateway and no ALB.
- Ingress uses Traefik (bundled with k3s) with Let's Encrypt certificates.
- Postgres and NATS JetStream run in-cluster on an EBS gp3 volume, with nightly `pg_dump` to S3.
- Terraform provisions everything. GitHub Actions authenticates to AWS via OIDC, so there are no long-lived keys.
- AWS Budgets alerts fire at $5, $15 and $30.
- Spot instances may be used, with an ASG of size 1 that reattaches the EBS volume.

## Alternatives considered
- **EKS + RDS:** production-grade, but about 10x the cost.
- **Oracle Cloud free tier or Hetzner:** cheaper, but less valuable on a CV.

## Consequences
- It's a single point of failure, which is accepted for a demo. Recovery from instance loss is a documented and tested runbook.
- Running on Kubernetes keeps the workloads portable to EKS later.
