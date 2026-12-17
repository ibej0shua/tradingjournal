# tradingjournal

## Cross-device journal sync

The journal uses Supabase email/password authentication. Each signed-in account has its own cloud backup, protected by row-level security. Users can access that account's trades and journal data from another device by signing in with the same email and password.

Before enabling signups, a Supabase project owner must run [`supabase/migrations/202612170001_create_journal_backups.sql`](supabase/migrations/202612170001_create_journal_backups.sql) once in the project's SQL Editor. Supabase email signups must also be enabled. Existing local journal data is uploaded from the original device after its owner signs in; allow the sync status to show **Cloud Synced** before signing out or switching accounts.