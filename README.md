# الدور العادل (Fair Queue)

Appointment platform for any organization. Customers register once during a window; slots are
handed out by a verifiable lottery (or first-come, first-served). Flutter + Supabase.

## Roles
- **Admin**: creates the organization, services and windows, runs the draw, adds staff.
- **Staff**: checks appointment codes at the counter, cancels no-shows.
- **Customer**: opens an organization by its code, registers, sees result and code, verifies the draw.

## Local development
```bash
supabase start          # Docker; ports 5452x (see supabase/config.toml), applies migrations
flutter run --dart-define=SUPABASE_URL=http://10.0.2.2:54521 --dart-define=SUPABASE_ANON_KEY=<Publishable key from supabase start>
```
(`10.0.2.2` is the host machine from the Android emulator.)

## Production
The app uses the Supabase project `dysbqgkzhmadcedkqpwz` (the one in the build command below). An earlier
deployment on the **nabd** project (`ogwwypstgoahirrxhfrv`), shared with the nabd app, is no longer used.

Before applying anything, link to the right project: `supabase link --project-ref dysbqgkzhmadcedkqpwz`.
Apply a new migration directly, in a transaction:
```bash
{ echo 'begin;'; cat supabase/migrations/<file>.sql; echo 'commit;'; } > /tmp/m.sql
supabase db query --linked -f /tmp/m.sql
```
Never revoke/grant on "all functions in schema public": the project may host other apps' functions.

Then deploy the purchase check (secrets are listed at the top of its `index.ts`):
```bash
supabase functions deploy verify-purchase --project-ref dysbqgkzhmadcedkqpwz
```
Order for a release: migration, then function, then the app.

Build:
```bash
flutter build appbundle --release \
  --dart-define=SUPABASE_URL=https://dysbqgkzhmadcedkqpwz.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=sb_publishable_JdegEuBOjrNFkh9hSCFKdw_rU5g_aIg
```
Output: `build/app/outputs/bundle/release/app-release.aab` (Google Play).

## Signing
`android/key.properties` + `android/app/upload-keystore.jks`, both git-ignored.
**Back them up**: without them you cannot update the app on Google Play.

## Code map
- `supabase/migrations/` all server logic (RLS closed tables, SQL functions)
- `supabase/functions/verify-purchase/` checks purchases and renewals with Google Play
- `lib/api.dart` RPC wrappers and error messages
- `lib/lottery.dart` on-device draw verification
- `lib/screens/` auth, home, org, window, admin, counter, about
