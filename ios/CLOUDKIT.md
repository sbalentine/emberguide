# EmberGuide private backups and family sync

Use the personal dashboard in Debug or EmberGuide-Internal. Each participant connects to the **same Canvas student at the same school** using their own local credentials. The demo dashboard has no cloud features.

## Provisioning

Use the EmberGuide target. In the ignored file ios/Signing.local.xcconfig, set DEVELOPMENT_TEAM and PRODUCT_BUNDLE_IDENTIFIER to your existing values. Register a development device and verify that automatic signing includes Push Notifications and the CloudKit container named iCloud.<your bundle identifier>. Test in the development environment with synthetic data. Check the FamilyEdit record type and its Bytes field named payload in CloudKit Console. Deploy the tested schema to production before distributing via TestFlight.

## Private backups

In **Settings → Private iCloud backups**, turn on **Automatic backups** while online. This is a separate choice on each device. Family sync can stay off. The first upload saves the current local work. Use **Back up now** to save another version immediately. Check the last upload time before deleting the app or disconnecting Canvas.

- Changes are staged in a protected local file. The app waits eight seconds after edits before uploading. It retains up to three pending versions while offline, retries while running and resumes on foreground or relaunch. Force-quitting, losing network access or iOS suspension can delay uploads. Uninstalling or disconnecting removes pending local copies.
- Each iCloud account has private versions for each school and student. A change of iCloud account pauses transfers for the original student until that account returns. Turning off backups retains previous cloud versions and pauses uploads.
- A version includes local classes, assignments, grade adjustments, course weights, reviews, aliases, order, visibility, school dates, imported days, term, counts, badges and target. It omits credentials, calendar subscription URLs, downloaded Canvas pages and Spark conversations. This is a recovery point for local work. Reconnect Canvas to download current courses and grades.
- Use **Load backup history** even with backups off. After reinstalling, reconnect to the original Canvas student and iCloud account first. Select a timestamp and confirm **Restore backup**. The app saves a rollback copy in **Recovery points** before replacing local work. If all five manual slots are full, export a copy and free a slot first. Restoring does not change grades on Canvas. If family sync is active, the restored edits can reach everyone.
- Keep an exported encrypted backup if you need a permanent archive. Cloud retention keeps the newest 30 versions by snapshot time. Old versions are removed only after a successful upload and a complete history read.

### CloudKit setup for private versions

In the same container as family sync, create or verify the **PrivateBackup** record type with fields `payload` (Asset), `created` (Date/Time) and `count` (Int64). Keep read and write access private. The app uses a separate private custom zone named `Backups-v1-<workspace hash>` and UUID record names. It lists metadata through paginated zone changes, so no query index is required. Never share this zone. Deploy the tested record type to production before distributing the updated build through TestFlight.

### Signed backup checks

1. In a development build, use synthetic assignments. With family sync off, enable backups, verify an initial upload, edit a title and wait for another version.
2. Go offline, delete the assignment, quit and reopen, then reconnect. Confirm delivery and restore the earlier version. Confirm the deletion can be reinstated from the rollback point.
3. Reinstall on the same iCloud account, reconnect Canvas and load history before enabling backups or family sync. Restore a version. Repeat with a different iCloud account and verify isolation.
4. Verify a family participant cannot see another account’s backup records, including after share acceptance. Check recovery when iCloud is unavailable or full. Verify retention after 31 uploads.

## First use and recovery for family sync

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

## Private feedback status

On each device, enable feedback (or comment alerts), then turn on **Sync read status with iCloud** under Canvas alerts. This works independently of family sharing and private backups. Devices need the same Apple account and Canvas student. The app checks on activation, after a status change and approximately every 30 seconds while active.

The private database's default zone holds one `Feedback-v1-<workspace hash>` record per student. It reuses the deployed `FamilyEdit.payload` Bytes field outside all shared zones. Only hashed course/assignment/comment keys, unread flags and timestamps are uploaded. The local snapshot pins the iCloud account and preserves pending decisions offline. Turning off status sync or all feedback collection discards that local ledger, leaving the private cloud copy intact.

Each comment merges independently. Explicit changes override initial unread flags. The later timestamp wins, with unread winning exact ties. Accurate device clocks matter for conflicting offline edits. Mark all as read affects the whole downloaded inbox, including rows hidden by search.

### Device verification

- [ ] Enable on two devices using one Apple account. Mark a comment unread on one and check the other, then open it there and verify the first badge clears.
- [ ] Repeat offline, terminate and reopen the app, then reconnect. Change different comments concurrently and verify both changes survive.
- [ ] Verify a different Apple account using the same shared workspace retains independent flags. Switch iCloud accounts and confirm the original ledger pauses.
- [ ] Verify the private default-zone record has no text, tokens or names and no feedback flags appear in the shared zone.

## Shared grade categories

Each weighted class shares its category names, percentages and one category choice per assignment. Open an assignment to pick a category or ask Spark. On the class screen, **Categorize class with Spark** can fill unassigned work or replace existing choices. Locked assignments and uncertain suggestions are skipped. These choices affect EmberGuide estimates and leave Canvas unchanged.

**Settings → Spark → Categorize new grades** is off by default. With Family Sync enabled, changing it affects the family workspace. A Canvas refresh queues newly posted or changed grades in visible weighted classes, including zero scores. A device with available Apple Intelligence processes its queue while EmberGuide is active. Pending tasks and model prompts stay local. A manual category takes precedence over an automatic suggestion. Update all devices to get per-assignment conflict handling.

For a device check, assign two different items offline on two family accounts and reconnect. Verify both assignments, their weighted estimate and the automation toggle agree. Next, manually assign a newly graded item while a second device is categorizing it. Confirm the manual choice appears on both.

## Grade activity

Open **Grade activity** below Recent grades or **Grade history** on an assignment. Tracking starts with new edits. Existing overrides keep their values without an inferred author. Canvas changes are detected during refresh, independently of alerts. The first download is a baseline. Each device keeps its own Canvas observations, including regrades that clear an adjustment.

Set **Settings → iCloud & family → Grade activity name** on each device. When possible the default comes from the current share participant’s first name. Otherwise the app uses a short member label. Each record keeps the name at the time of the edit and a student-scoped author identifier. The name is a display preference and does not authenticate the person holding a device. Devices sharing an iCloud account share the same member filter.

Family sync includes prior and future EmberGuide activity, including assignment and course names, changed values, display names and optional reasons. Avoid sensitive details in reasons. Canvas observations stay local. Activity uses the existing FamilyEdit payload with a unique operation ID and a nil projection value. Older clients can apply the grade without displaying activity or attributing their own edits. Recovery points and private backup exports do not include the timeline. Restoring a point records the resulting changes without rolling back history.

Undo is available for the latest eligible score, ignore or restore action. It adds a new entry and checks the latest saved state. Category and weight changes, Canvas updates, assignment creation or deletion and undo entries are read-only. Offline edits on another device cannot be checked until sync. Sync before undoing shared changes.

For a two-account check, set different names, edit a score with a short reason offline, reconnect and confirm both devices show one matching entry. Change the score on the other device, sync and confirm the first Undo action is unavailable. Undo the second edit, then verify the restored score and attribution on both devices.
