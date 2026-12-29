# AWS Cloud Infrastructure Deployment

A portfolio-friendly proof of concept documenting EC2 access setup, Linux host administration, and SSH connectivity troubleshooting across VPC subnets.

> **Scope and accuracy:** This repository is a documentation and validation POC based on the project summary. It does not contain AWS account details, real IP addresses, private keys, or proof of a live deployment. Replace the clearly marked placeholders with your own verified, non-sensitive project evidence before publishing.

## Project summary

- Deployed and configured AWS EC2 instances.
- Created Linux users, managed file permissions, edited SSH daemon configuration, installed packages with `apt` or `yum`, and configured SSH keys.
- Configured SSH access and security groups, then tested connectivity from another subnet.
- Investigated VPC routing and IAM permissions when access did not work as expected.
- Documented the configuration, validation steps, and issues found during testing.

## Architecture

The diagram shows the access path to validate. It is intentionally generic: use your actual topology, routes, and controls when documenting your deployment.

```text
+------------------------------+      +---------------------------+
| Approved admin source        |      | Target EC2 instance       |
| (admin subnet / client host) |----->| target subnet in a VPC    |
+------------------------------+ SSH +---------------------------+
                   |                    ^
                   +--> routes, NACLs, --+
                        security group
```

For SSH, the target instance's security group should allow TCP/22 only from the approved admin source CIDR or security group. If the source and target are in different VPCs, verify that the required routing connection exists and that both sides have return routes.

## POC visuals

These are illustrative diagrams created for this repository, not screenshots from a live AWS account or proof that a deployment or connectivity test succeeded.

### Network path

![Illustrative SSH network path](screenshots/01-network-path.svg)

### SSH validation checklist

![Illustrative SSH validation checklist](screenshots/02-ssh-validation.svg)

### Linux host administration

![Illustrative Linux host administration checklist](screenshots/03-linux-host-admin.svg)

## Repository contents

```text
.
├── README.md
├── docs/
│   ├── deployment-runbook.md
│   ├── evidence-checklist.md
│   └── troubleshooting.md
├── screenshots/
│   ├── 01-network-path.svg
│   ├── 02-ssh-validation.svg
│   └── 03-linux-host-admin.svg
└── scripts/
    └── verify-ssh.sh
```

## Prerequisites

- An AWS account and permission to inspect the relevant EC2, VPC, security group, and IAM resources.
- A Linux EC2 instance and an approved admin host or client in a routed subnet.
- An SSH client and the matching private key, stored locally and never committed.
- The target's public or private IP/DNS name reachable from the chosen admin source.

## Quick SSH validation

The helper tests one explicitly supplied host; it does not discover or scan hosts. It uses strict host-key checking and runs only `hostname` and `id` after connecting.

```bash
chmod +x scripts/verify-ssh.sh
./scripts/verify-ssh.sh <linux-user> <ec2-ip-or-dns> [path-to-private-key]
```

Example (replace with your own values):

```bash
./scripts/verify-ssh.sh ec2-user 10.0.2.15 ~/.ssh/project-poc.pem
```

If the host is not already in `known_hosts`, verify its host-key fingerprint through a trusted channel and add it before running the helper. Do not disable host-key checking to work around a mismatch.

## Typical validation sequence

1. Confirm the instance is running and identify its subnet, private IP, and attached security groups.
2. Confirm the admin source's actual IP/CIDR and that a valid route exists in both directions.
3. Confirm the instance security group permits TCP/22 from only the approved source. Check network ACL rules and return traffic if applicable.
4. Confirm the instance has the expected key pair and that the Linux account exists.
5. On the instance, inspect SSH configuration, validate it with `sudo sshd -t`, and check the SSH service and logs.
6. From the approved source, test one connection using the helper or `ssh -vv` and record the result without exposing keys or sensitive identifiers.
7. Verify IAM permissions separately from network reachability. IAM policies do not open TCP ports or replace VPC routes.

See the [deployment runbook](docs/deployment-runbook.md), [troubleshooting guide](docs/troubleshooting.md), and [evidence checklist](docs/evidence-checklist.md).

## Security notes

- Do not allow SSH from `0.0.0.0/0` or `::/0`. Use an approved narrow source range, a controlled bastion, or AWS Systems Manager Session Manager where appropriate.
- Do not commit `.pem` files, private keys, credentials, account IDs, internal hostnames, or unredacted screenshots.
- Make SSH changes only after confirming the supported access path and keeping a recovery session available. Validate configuration before reloading the service.
- Use least-privilege IAM policies and temporary credentials where possible.
- Remove temporary access rules and stop or terminate billable resources after the POC if they are no longer needed.

## Technologies

AWS EC2 · Amazon VPC · IAM · Linux · SSH · Security Groups
