# GCP Terraform Infrastructure — PayPal Mock Environment

This directory contains **synthetic, mock Terraform code** for a GCP-based version of the
enterprise environment described in `synapt_paypal_cloud_infra_mvp_ideation_v2.md`. None of this
represents real PayPal infrastructure — it is realistic mock infrastructure-as-code for the
Synapt context-substrate demo.

## Why GCP instead of AWS

The original ideation document used AWS (EKS/Aurora/ElastiCache) as its worked example. This
directory re-targets the same mock service catalog to Google Cloud Platform.

| AWS concept (original doc) | GCP equivalent (this directory) |
|---|---|
| EKS cluster | GKE cluster (`google_container_cluster`) |
| EKS managed node group | GKE node pool (`google_container_node_pool`) |
| Aurora (Postgres-compatible) | Cloud SQL for PostgreSQL (`google_sql_database_instance`) |
| ElastiCache Redis | Memorystore for Redis (`google_redis_instance`) |
| S3 bucket | Cloud Storage bucket (`google_storage_bucket`) |
| ALB / NLB | Cloud Load Balancing (global HTTPS LB) |
| IAM role for EC2/pods | IAM Service Account + Workload Identity binding |
| Security groups / WAF | VPC firewall rules + Cloud Armor security policy |

## Directory structure

```
gcp-terraform-infra/
├── modules/                  # Reusable building blocks — one concern per module
│   ├── network/               # VPC, subnets, Cloud NAT
│   ├── gke-cluster/            # Private, VPC-native GKE cluster
│   ├── gke-node-pool/          # Autoscaling node pool with taints/labels
│   ├── cloud-sql-postgres/     # Regional-HA Postgres instance + databases
│   ├── memorystore-redis/      # HA Redis instance
│   ├── gcs-bucket/             # Encrypted, versioned storage bucket
│   └── service-account/        # SA + least-privilege IAM roles + Workload Identity binding
└── environments/
    └── prod/                  # Wires modules together into the mock "payments" estate
```

## Mock estate modeled here (matches §8 of the ideation doc)

- **Clusters:** `payments-prod` (payment-sensitive, `PAYMENT_SECURE` zone), `general-prod`
  (non-sensitive workloads)
- **Services represented:** `payment-api`, `checkout-api`, `settlement-worker`, `fraud-engine`,
  `risk-scoring`, `ledger-service`, `notification-service`
- **Shared database:** `payments-db` serves `payment-service`, `checkout-service`,
  `settlement-worker`, and `reconciliation-service` — mirroring the shared-Aurora example in
  §6 of the ideation doc, now as a Cloud SQL instance
- **Caches:** `payment-redis`, `checkout-redis` (Memorystore)
- **Storage:** long-retention buckets for settlement reports and audit logs

## Current scope vs. path to ~100 scripts

This first pass intentionally generates a **small, representative slice** — one production
environment (`prod`), a handful of services — to validate the module pattern before scaling out.

To grow this toward the full ~100-script target, the same pattern repeats along these axes,
which is a mechanical multiplication rather than new design work:

1. **More services** — each additional service typically adds: 1 service-account file, 1 node
   pool (if it needs dedicated compute), optionally 1 database or cache entry.
2. **More environments** — `dev` and `staging` environment folders reusing the same modules with
   smaller sizing.
3. **More clusters/regions** — e.g. an `analytics-prod` cluster (referenced in the ideation doc)
   and a secondary region for DR.

Roughly: **8–10 services × 3 environments × ~3–4 files per service ≈ 90–100 files** — so the
existing module library already covers the shapes needed; scaling out is mostly repetition with
different names/sizes, not new module design.

## Important

All resource names, domains, and IDs here are fictional and for demo purposes only. Do not treat
any value in this directory as a real PayPal identifier, project ID, or credential.
