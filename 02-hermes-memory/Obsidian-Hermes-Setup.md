# Obsidian Hermes Setup

Hermes is wired to this vault in two ways:

- `OBSIDIAN_VAULT_PATH` points to `C:\Users\ROG\obsidian-vault`.
- `C:\Users\ROG\AppData\Local\hermes\memories` is a junction to `02-hermes-memory`.

When Hermes needs durable memory, it should use `MEMORY.md` and `USER.md`.

When Hermes needs broader note context, it should search this vault and read the relevant markdown files before answering.

Do not store secrets, API keys, tokens, or passwords in this vault.

## Frontend Design Skill

Hermes has `popular-web-designs` enabled. Use it for frontend beautification, UI polish, website redesign, dashboard styling, and known-brand visual references such as Linear, Vercel, Stripe, Notion, Raycast, Cursor, Supabase, and Framer.

Pair it with `claude-design` for a fuller redesign workflow.
