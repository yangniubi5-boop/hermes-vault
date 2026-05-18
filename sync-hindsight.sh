#!/usr/bin/env bash
# hindsight → Obsidian sync script
# Pulls agent memories from hindsight API into Obsidian vault

VAULT="${OBSIDIAN_VAULT_PATH:-$HOME/obsidian-vault}"
# Handle case where $OBSIDIAN_VAULT_PATH contains literal $HOME
VAULT="${VAULT/#\$HOME/$HOME}"
HAPI="http://localhost:9876"
OUTDIR="$VAULT/02-hindsight"
TIMESTAMP=$(date +%Y-%m-%d)

mkdir -p "$OUTDIR"

# Check if hindsight is running
HEALTH=$(curl -sf "$HAPI/health" 2>/dev/null)
if [ $? -ne 0 ]; then
    echo "hindsight API not reachable at $HAPI"
    exit 1
fi

# List all banks
BANKS=$(curl -sf "$HAPI/v1/default/banks" 2>/dev/null | python3 -c "
import json,sys
data=json.load(sys.stdin)
for b in data.get('banks',[]):
    print(b['bank_id'])
" 2>/dev/null)

if [ -z "$BANKS" ]; then
    echo "No hindsight banks found"
    exit 0
fi

COUNT=0
for BANK in $BANKS; do
    # List memories in this bank
    MEMORIES=$(curl -sf "$HAPI/v1/default/banks/$BANK/memories/list?limit=50" 2>/dev/null | python3 -c "
import json,sys
data=json.load(sys.stdin)
for m in data.get('items',[]):
    print(f\"{m.get('memory_id','')}|{m.get('name','')}\")
" 2>/dev/null)
    
    if [ -z "$MEMORIES" ]; then
        echo "Bank '$BANK': no memories yet"
        continue
    fi
    
    echo "$MEMORIES" | while IFS='|' read -r MEMID MEMNAME; do
        [ -z "$MEMID" ] && continue
        SAFENAME=$(echo "$MEMNAME" | tr ' /' '_')
        OUTFILE="$OUTDIR/${BANK}_${SAFENAME}.md"
        
        # Fetch memory detail
        curl -sf "$HAPI/v1/default/banks/$BANK/memories/$MEMID" 2>/dev/null | python3 -c "
import json,sys
m=json.load(sys.stdin)
name=m.get('name','untitled')
content=m.get('content','')
# Write markdown
with open('$OUTFILE','w') as f:
    f.write('---\n')
    f.write('source: hindsight\n')
    f.write('bank: $BANK\n')
    f.write('memory_id: $MEMID\n')
    f.write('synced: $TIMESTAMP\n')
    f.write('---\n')
    f.write(f'# {name}\\n\\n')
    f.write(content)
" 2>/dev/null && echo "  Synced: $MEMNAME" && COUNT=$((COUNT+1))
    done
done

echo "hindsight sync done: $COUNT memories → $OUTDIR/"
