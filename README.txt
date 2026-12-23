TIME TRACKER 2027 - MOBILE/TABLET PWA (SAMSUNG)

NEW
- Double-tap a calendar date and add a Special date title + dashed outline color.
- Special markers coexist with absences and do not affect balances.
- Select From/To in Edit section to mark a whole trip or week (including weekends).
- Clear selected days removes absences, holidays and special markers on those dates.
- Cloud settings are hidden under the Sync settings button at the bottom.
- Optional Supabase account sync across phone and tablet.

PUBLISH
1. Unzip and upload index.html, sync.js, sw.js, manifest.webmanifest, icons/ to a GitHub Pages repository root.
2. Enable GitHub Pages on main / root in Settings > Pages.
3. Open HTTPS URL in Chrome on Samsung phone and tablet, install via Chrome menu > Install app.

ENABLE CLOUD SYNC (REQUIRED FOR CROSS-DEVICE SYNC)
1. Create a personal Supabase project at https://supabase.com.
2. In SQL Editor run the included supabase_setup.sql to create an RLS-protected table.
3. In Supabase Auth settings enable email/password authentication.
4. In the PWA Cloud configuration, enter your project URL and PUBLISHABLE/ANON key (never a secret/service_role key).
5. On phone, create an account with your email/password; confirm email if requested, then sign in.
6. Upload phone data once using Upload this device.
7. On tablet, configure the same project, sign in with the SAME email/password and Download cloud data.
8. Both devices will automatically sync when online and when the app is reopened.

IMPORTANT LIMITATIONS
- The app is offline-capable; offline edits sync on reconnect.
- Concurrent edits to the same data from two devices can overwrite each other (last upload wins). Avoid editing simultaneously.
- Keep regular JSON backups; a cloud account is not a substitute for backups.
- GitHub Pages hosts public app code, not your personal data. Never upload personal JSON backups or private keys.
- This package has no Supabase credentials. Sync cannot work until you configure your own project.
- The work-PC HTML version is unchanged.

LATEST CHANGES
- 12 distinct preset dashed-border colors, no RGB picker.
- Multi-day markers visually connect within each calendar week, with one title per row.
- Clear selected days removes all entries, including special markers.
- Sync settings are collapsed at bottom-right; Dark Mode button alongside.

FIXES
- Calendar grid uses explicit date positions, preventing event labels from shifting the calendar.
- 12 colors are in a circular dropdown, 6 columns x 2 rows.
- Dark mode has a charcoal background, lighter raised panels and distinct colored summary cards.

ADDITIONAL POLISH
- Rounded day cells restored. Special event outlines stay connected across each week.
- Clear selected days uses two-tap confirmation, avoiding blocked native dialogs.
- Color picker is a single circle, with no arrow or redundant label in the range editor.
- Dark theme has a readable special event panel and Import backup button.
