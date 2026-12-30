# Assignment 02: Multi-Tier Web Stack

## Architecture
```mermaid
flowchart TD
  client[Client] -->|HTTPS 443| igw[Internet Gateway]
  igw --> nginx[Nginx proxy]
  nginx --> web1[web-1 primary]
  nginx --> web2[web-2 primary]
  nginx --> web3[web-3 backup]
```

## Prerequisites
GitHub Codespace, AWS CLI, Terraform, SSH key, region ap-southeast-1.

## Deployment
Copy terraform.tfvars.example to terraform.tfvars, then run terraform init, validate, plan and apply.

## Networking
The VPC is in root main.tf. Its ID and default route table ID are passed to the networking module. The module creates the public subnet and Internet Gateway, and adds the 0.0.0.0/0 route to the gateway.

## Modules
| Module | Inputs | Outputs |
|---|---|---|
| networking | vpc_id, default_route_table_id, subnet_cidr_block, availability_zone, env_prefix | vpc_id, subnet_id, igw_id, route_table_id |
| security | vpc_id, env_prefix, my_ip | nginx_sg_id, backend_sg_id |
| webserver | instance settings, public_key, script_path, common_tags | instance_id, public_ip, private_ip |

## Security groups
- Nginx: HTTP 80 and HTTPS 443 from anywhere, SSH from the Codespace IP
- Backends: HTTP 80 from the Nginx group only, SSH from the Codespace IP

## Backend configuration
web-1 and web-2 are primaries and web-3 is the backup, using private IPs. Final config: scripts/nginx-final.conf and scripts/a02-errors.conf.

## Tests
HTTPS, redirect, load balancing, cache MISS and HIT, failover, error pages, rate limiting and health checks (scripts/health-check.sh).

## Logs
- /var/log/nginx/access.log
- /var/log/nginx/error.log
- /var/log/backend-health.log
- /var/log/cloud-init-output.log

## Troubleshooting
For a 502, run nginx -t, then check httpd, the private IPs and the security groups.

## Limitations
The backup test proves web-3 takes over when both primaries fail. The single Nginx proxy and single Availability Zone are still single points of failure.
