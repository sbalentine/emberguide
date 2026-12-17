# EmberGuide family sync

Use the personal dashboard in Debug or EmberGuide-Internal. Each participant connects to the **same Canvas student at the same school** using their own local credentials. The demo dashboard has no cloud features.

## Provisioning

Use the EmberGuide target. In the ignored file ios/Signing.local.xcconfig, set DEVELOPMENT_TEAM and PRODUCT_BUNDLE_IDENTIFIER to your existing values. Register a development device and verify that automatic signing includes Push Notifications and the CloudKit container named iCloud.<your bundle identifier>. Test in the development environment with synthetic data. Check the FamilyEdit record type and its Bytes field named payload in CloudKit Console. Deploy the tested schema to production before distributing via TestFlight.

## First use and recovery

1. Export an encrypted backup in Recovery points and store its key separately. Keep this backup until a restore on another device has been verified.
2. On the owner's device, open Settings → iCloud & family → Enable iCloud and merge local work. Wait for sync to finish.
3. Use Invite family and send private read/write invitations. Recipients open the invitation, connect Canvas if necessary, then confirm the merge. They can change or delete shared work. Only the owner manages the zone.
4. After reinstalling, reconnect Canvas and enable sync. The app checks for an accepted shared zone before opening a private zone. A participant who has not accepted an invitation should join via the invitation first.
5. To undo a deletion use Local sync snapshots. Restoring replaces the shared local work on the next sync. Leave one manual recovery slot free for rollback. The original migration copy and up to 20 recent versions live in the protected Canvas folder. Disconnecting Canvas or uninstalling removes those copies. Exported backups provide independent recovery.

## Data and conflict rules

A hash of the school origin and student ID identifies a custom zone. The app projects selected recovery fields into records for classes, assignments, weights, grade overrides, reviews, aliases, order, visibility, school dates, imported calendar days, term, missing counts, badges and target. Canvas tokens, feed URLs, raw course downloads, Spark conversations and device notification settings stay outside the projection. Shared overrides may include original grade values. Family members can read the edit history, including older values after deletion.

The local Canvas file remains authoritative for offline changes. The app compares it with the last projection on startup and after edits. A protected journal stores immutable edits, pending IDs, sync engine state and snapshots. Incoming changes use a staged projection so a crash between file writes does not create a new local edit. Each edit has a logical clock and a UUID tie-breaker. Concurrent edits to different top-level fields of an existing assignment, course weight configuration, review, grade override or term merge. Same-field conflicts select one value deterministically. Lists and nested dictionaries are whole values. Deletion suppresses partial edits until an explicit recreation. Initial records with matching keys compete as whole values. Review snapshots after joining if both devices had edits to the same item.

The edit history is append-only. Storage and replay time grow with edit count. Measure on a full school year before broad rollout. Pausing stops this device's sync and retains its journal. Changing iCloud accounts suspends the linked workspace until the original account returns.

## Signed integration checks

Use synthetic work and record the observed results separately for each device. Simulator unit tests do not establish CloudKit delivery.

- [ ] Compare all local work before and after enabling iCloud.
- [ ] Verify changes on a second device with the owner's Apple account.
- [ ] Reinstall, reconnect Canvas and restore without importing an exported backup.
- [ ] Edit offline, reconnect and verify delivery.
- [ ] Accept the invitation on the first participant account.
- [ ] Accept the invitation on the second participant account.
- [ ] Create, edit and delete from each account and verify all devices converge.
- [ ] Change title and points on separate offline devices and verify both survive.
- [ ] Force quit with pending edits, reopen and verify delivery exactly once.
- [ ] Delete and recover an assignment, then verify recovery on all devices.
- [ ] Inspect decoded payloads for synthetic token and feed URL canaries. Switch iCloud accounts and verify no upload to the new account.
