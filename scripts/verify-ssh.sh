#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 || $# -gt 3 ]]; then
  echo "Usage: $0 <linux-user> <ec2-ip-or-dns> [path-to-private-key]" >&2
  exit 2
fi

ssh_args=(
  -o BatchMode=yes
  -o ConnectTimeout=8
  -o StrictHostKeyChecking=yes
)

if [[ $# -eq 3 ]]; then
  ssh_args+=(-i "$3")
fi

exec ssh "${ssh_args[@]}" "$1@$2" 'hostname && id'
