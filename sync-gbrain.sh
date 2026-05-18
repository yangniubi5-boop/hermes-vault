#!/usr/bin/env bash
# gbrain → Obsidian sync script
# Exports gbrain pages as markdown into Obsidian vault

VAULT="${OBSIDIAN_VAULT_PATH:-$HOME/obsidian-vault}"
# Handle case where $OBSIDIAN_VAULT_PATH contains literal $HOME
VAULT="${VAULT/#\$HOME/$HOME}"
EXPORT_DIR=$(mktemp -d)
TIMESTAMP=$(date +%Y-%m-%d)

echo "Exporting gbrain pages..."
gbrain export --dir "$EXPORT_DIR" 2>&1

if [ ! -d "$EXPORT_DIR" ]; then
    echo "gbrain export failed or returned no files"
    rm -rf "$EXPORT_DIR"
    exit 1
fi

# Count files
COUNT=$(ls "$EXPORT_DIR"/*.md 2>/dev/null | wc -l)
echo "Found $COUNT pages from gbrain"

# Copy each page, adding Obsidian frontmatter if missing
for f in "$EXPORT_DIR"/*.md; do
    BASENAME=$(basename "$f" .md)
    
    # Check if it already has frontmatter
    if head -1 "$f" | grep -q '^---$'; then
        # Already has frontmatter, copy as-is
        cp "$f" "$VAULT/01-gbrain/$BASENAME.md"
    else
        # Add basic frontmatter
        {
            echo "---"
            echo "source: gbrain"
            echo "synced: $TIMESTAMP"
            echo "---"
            cat "$f"
        } > "$VAULT/01-gbrain/$BASENAME.md"
    fi
done

rm -rf "$EXPORT_DIR"
echo "gbrain sync done: $COUNT pages → $VAULT/01-gbrain/"
