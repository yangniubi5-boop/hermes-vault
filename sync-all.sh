#!/usr/bin/env bash
# Master sync: pull all sources → Obsidian vault
VAULT="${OBSIDIAN_VAULT_PATH:-$HOME/obsidian-vault}"

echo "=== gbrain → Obsidian ==="
bash "$VAULT/sync-gbrain.sh"

echo ""
echo "=== hindsight → Obsidian ==="
bash "$VAULT/sync-hindsight.sh"

echo ""
echo "=== All sync complete ==="
echo "Vault: $VAULT"
