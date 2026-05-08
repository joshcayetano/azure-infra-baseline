# azure-infra-baseline

> Terraform configuration for a secure Azure hub network baseline — resource group, VNet, segmented subnets, and NSGs with least-privilege rules.

**Stack:** Terraform 1.5+ · AzureRM provider ~3.90 · Azure

---

## Background

Standing up a new Azure environment consistently and securely is something that used to require clicking through the portal and hoping nobody deviated from the runbook. This configuration codifies a repeatable baseline that any team can deploy — with proper subnet segmentation, NSG rules enforced from day one, and all resources consistently tagged for cost tracking and ownership.

Built from experience managing enterprise Azure environments with Active Directory, ADFS SSO, and hybrid cloud infrastructure across broadband operations.

---

## What it provisions

```
Resource Group
└── Virtual Network (10.10.0.0/16)
    ├── snet-management  (10.10.0.0/24)  — RDP/SSH from trusted range only
    ├── snet-workloads   (10.10.1.0/24)  — internal VNet traffic only
    └── snet-dmz         (10.10.2.0/24)  — HTTPS/HTTP inbound, deny all else
        │
        ├── NSG: nsg-management   (deny-all default + trusted mgmt access)
        ├── NSG: nsg-workloads    (VNet-internal only, no direct internet)
        └── NSG: nsg-dmz          (443/80 inbound, explicit deny-all)
```

All resources are tagged with `environment`, `owner`, `managed_by`, and `project`.

---

## Quickstart

### Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/install) 1.5+
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) authenticated (`az login`)
- An active Azure subscription

### Deploy

```bash
# clone the repo
git clone https://github.com/joshcayetano/azure-infra-baseline
cd azure-infra-baseline

# copy and edit variables
cp terraform.tfvars.example terraform.tfvars
# edit terraform.tfvars with your values

# initialise providers
terraform init

# review the plan
terraform plan

# deploy
terraform apply
```

### Tear down

```bash
terraform destroy
```

---

## Configuration

All tuneable values are in `variables.tf`. The most important ones to set before deploying:

| Variable | Default | Description |
|---|---|---|
| `environment` | `dev` | `dev`, `staging`, or `prod` |
| `location` | `westus2` | Azure region |
| `vnet_cidr` | `10.10.0.0/16` | VNet address space |
| `trusted_mgmt_cidr` | `10.0.0.0/8` | Source CIDR allowed to RDP/SSH into management subnet — **restrict this** |
| `owner` | `platform-team` | Owner tag on all resources |

---

## Security notes

- The management NSG defaults `trusted_mgmt_cidr` to `10.0.0.0/8` (RFC1918). In production, narrow this to your VPN egress IP or office CIDR.
- The workloads subnet has no direct inbound internet access by design — traffic should flow through a load balancer or gateway in the DMZ.
- `terraform.tfvars` is gitignored. Do not commit it if it contains sensitive values.
- Remote state (Azure Storage backend) is included as commented config in `main.tf` — recommended for any team environment.

---

## Extending this baseline

This is intentionally minimal. Common next steps:

- Add an Azure Bastion host in the management subnet for secure RDP/SSH without exposing ports to the internet
- Add an Application Gateway or Azure Firewall in the DMZ subnet
- Add a Log Analytics workspace and diagnostic settings for NSG flow logs
- Add peering to an on-premises network via VPN Gateway or ExpressRoute

---

## License

MIT
