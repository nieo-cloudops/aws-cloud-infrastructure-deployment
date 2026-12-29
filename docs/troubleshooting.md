# SSH connectivity troubleshooting

Troubleshoot from the outside inward. A successful IAM authorization does not prove that the network path is open, and an open network path does not prove that the Linux account or key is valid.

| Symptom | Checks |
| --- | --- |
| Connection times out | Verify instance state, destination IP, both route directions, security group source CIDR, network ACL ingress/egress, and any intervening firewall. |
| `No route to host` | Check subnet route tables, VPC peering/transit connectivity when applicable, network ACLs, and the target address. |
| `Connection refused` | Confirm `sshd` is installed, running, listening on the expected port/interface, and not blocked by host firewall rules. |
| `Permission denied (publickey)` | Confirm the Linux username, correct key pair, public key in `authorized_keys`, and ownership/modes of the home directory and `.ssh` files. |
| Host key verification failure | Stop and verify the host-key fingerprint using a trusted channel. Do not blindly remove or bypass the check. |
| AWS API `AccessDenied` | Identify the exact API action and resource, then review identity policy, resource policy, permission boundary, SCP, and session policy as applicable. Grant only the required permissions. |

## Useful checks

From the approved Linux admin source:

```bash
ip route get <target-private-ip>
nc -vz -w 5 <target-private-ip> 22
ssh -vv -o ConnectTimeout=8 <linux-user>@<target-private-ip>
```

On the instance, when an existing approved session is available:

```bash
sudo sshd -t
sudo ss -lntp
sudo journalctl -u sshd --since "15 minutes ago"
```

Use the `ssh` unit name instead if that is what the distribution provides. Redact hostnames, addresses, usernames, and account/resource IDs before sharing output publicly.

## IAM versus network diagnosis

- EC2/VPC API calls made by an operator are authorized by IAM.
- SSH packet delivery depends on addressing, routes, security groups, network ACLs, and host-level firewall/service configuration.
- EC2 instance profiles provide AWS API credentials to applications on the instance; they do not enable inbound SSH.
- If using Session Manager instead of SSH, validate the instance role, agent, service endpoints or outbound connectivity, and operator permissions for that access path.
