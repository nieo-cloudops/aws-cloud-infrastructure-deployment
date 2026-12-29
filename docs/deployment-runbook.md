# Deployment and validation runbook

This runbook is a repeatable checklist, not an infrastructure deployment script. Fill in the placeholders only in your private working notes; publish sanitized values and evidence.

## 1. Record the intended setup

Capture the following before changing resources:

| Item | Value to record |
| --- | --- |
| AWS Region | `<region>` |
| VPC and subnet | `<sanitized name or description>` |
| Admin source | `<approved host/subnet and CIDR>` |
| EC2 platform | `<Ubuntu / Amazon Linux / other>` |
| Target address | `<private IP/DNS for internal test>` |
| SSH account | `<Linux username>` |
| Access method | `<direct routed SSH / bastion / Session Manager>` |

Do not include credentials, private key contents, or unnecessary account/resource identifiers.

## 2. Check network and instance configuration

- Confirm the target instance is running and its network interface is attached to the expected subnet and security groups.
- Confirm the source and target subnets have routes that support the intended path and return traffic.
- Confirm network ACLs permit the required SSH request and return traffic.
- Allow TCP/22 only from the approved source in the target security group. Avoid broad internet-wide SSH rules.
- Confirm the instance's key pair/access method and the expected Linux username.
- Review IAM permissions for the operator and any instance profile separately from packet routing.

## 3. Check Linux access

Run on the instance through an already-approved access path:

```bash
id
getent passwd <linux-user>
sudo sshd -t
sudo systemctl status sshd
```

On distributions that name the service `ssh`, use:

```bash
sudo systemctl status ssh
```

Inspect the effective SSH daemon configuration with the distribution's supported `sshd -T` invocation if needed. Review relevant logs using `journalctl -u sshd` or `journalctl -u ssh` as appropriate.

If updating SSH configuration, preserve an active administrative session, validate syntax with `sshd -t`, and use the service reload method supported by the distribution. Test a new connection before closing the recovery session.

## 4. Test from the approved source

Run a single-host SSH check:

```bash
./scripts/verify-ssh.sh <linux-user> <ec2-private-ip-or-dns> [path-to-private-key]
```

Record the UTC timestamp, source subnet, target subnet, result, and sanitized error category. Do not record private key contents or paste verbose output containing sensitive names/IPs into a public issue.

## 5. Close out

- Remove temporary security group rules and temporary users or credentials.
- Confirm no public SSH rule was introduced.
- Stop or terminate resources that are no longer required, after saving sanitized evidence.
- Complete the [evidence checklist](evidence-checklist.md).
