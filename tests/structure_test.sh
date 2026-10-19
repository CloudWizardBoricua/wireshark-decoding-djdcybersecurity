#!/usr/bin/env bash
set -euo pipefail

repo_root=$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)

fail() {
    printf 'FAIL: %s\n' "$*" >&2
    exit 1
}

[[ -f "$repo_root/ORIGINAL_STRUCTURE.txt" ]] || fail 'missing preserved path: ORIGINAL_STRUCTURE.txt'

# The archive inventory names four captures, but the binary artifacts were
# intentionally omitted from this clean-room skeleton. Do not require or
# fabricate packet data in a smoke test.
for capture in 3-way-handshake.pcap dns.cap http.cap icmp.pcap; do
    grep -q -- "- $capture" "$repo_root/ORIGINAL_STRUCTURE.txt" || fail "inventory lost capture name: $capture"
done

printf 'PASS: capture inventory is preserved; omitted binary artifacts remain optional.\n'
