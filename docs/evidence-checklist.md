# Evidence checklist

Use this page to assemble accurate, sanitized proof of work. Do not claim a step was completed unless you can support it with your own records.

## Deployment and configuration

- [ ] Sanitized architecture diagram with source and target subnet roles.
- [ ] Redacted EC2 and subnet configuration evidence.
- [ ] Redacted route-table and security-group evidence showing the approved SSH source.
- [ ] Linux user, permission, package, and SSH configuration notes.
- [ ] IAM policy summary showing least-privilege intent without exposing account-specific identifiers.

## Connectivity and troubleshooting

- [ ] Test date/time and source-to-target subnet description.
- [ ] Sanitized successful SSH result.
- [ ] Brief summary of each issue investigated and the change that resolved it.
- [ ] Redacted relevant logs or command output, if safe to share.

## Before publishing

- [ ] Remove private keys, credentials, tokens, account IDs, and unnecessary resource IDs.
- [ ] Remove public IPs, private IPs, internal DNS names, and personal data unless explicitly safe and intended for publication.
- [ ] Check screenshots and terminal output for secrets and browser/account information.
- [ ] Verify the repository does not imply that example values or diagrams came from the live deployment.
