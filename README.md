# Showroom Finance CRM — New Car Loan Desk

A responsive React + Vite CRM for Indian showroom car-loan operations, using Supabase Auth and Postgres as the system of record.

## Setup

1. Create a Supabase project.
2. Open **SQL Editor** and run `supabase/schema.sql`.
3. In Supabase **Authentication → Providers**, enable Email. Configure email confirmation and SMTP as appropriate for your deployment.
4. Copy `.env.example` to `.env` and fill in your project URL and anon/public key:
   ```env
   VITE_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
   VITE_SUPABASE_ANON_KEY=YOUR_SUPABASE_ANON_KEY
   ```
5. Install and run:
   ```bash
   npm install
   npm run dev
   ```
6. Build for production with `npm run build`; deploy the generated `dist/` directory to your static hosting provider. Set the same environment variables in the hosting dashboard.

## Data and security

- Supabase Auth provides email/password signup, login, password reset and logout.
- All lead and follow-up records are stored in Postgres.
- Row Level Security policies scope reads and writes to `auth.uid() = user_id`.
- Do not put a Supabase service-role key in the browser. Use only the anon/public key.
- The browser clears in-memory CRM state on logout and reloads records for the newly authenticated account.
- Sample cases are inserted only when the signed-in account has no leads and the user explicitly chooses **Load sample cases**.

## Implemented features

- Dark responsive dashboard, KPI summary, 13-stage pipeline, bank and executive breakdowns.
- Search and filters for CRM leads; create/edit lead drawer.
- EMI estimate with reducing-balance formula, total interest and repayment.
- Document status cycle: Pending → Received → N/A; overall status recalculated.
- Follow-up queue, activity history, overdue filters, and WhatsApp deep link.
- `.xlsx`, `.xls` and `.csv` import; filtered lead export as `.xlsx`.

## Operational notes before production rollout

- Configure Supabase email templates, SMTP, allowed redirect URLs, backups, monitoring and retention.
- Add role/branch-level access rules if multiple staff should have different permissions. Current policies isolate each user's records; they do not provide shared showroom-team access.
- Validate bank-specific policy, fees, customer consent, and applicable Indian privacy/security requirements with your compliance team.
- WhatsApp links open the user's WhatsApp client; sending is not automated.
- The CRM stores document status metadata only. It does not upload PAN/Aadhaar or other identity documents.
- Imports expect column headers that correspond to CRM field names (spaces are converted to underscores). Review imported data after upload.
- Google sign-in is not enabled in this starter; it can be added by enabling the Google provider in Supabase and wiring `signInWithOAuth`.
