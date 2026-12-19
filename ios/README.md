# EmberGuide · Personal TestFlight build

See the [private backup and family sync guide](CLOUDKIT.md) and the [Build 9 device checklist](BUILD-9.md). Use synthetic data in automated tests. The EmberGuide-Internal scheme enables the personal dashboard. The demo dashboard also supports local to-dos.

## Archive for your own iPhone

1. Open EmberGuide.xcodeproj. Select the EmberGuide target, Signing & Capabilities, All. Keep automatic signing enabled. Create the ignored file `ios/Signing.local.xcconfig` with one assignment per line for `DEVELOPMENT_TEAM` and `PRODUCT_BUNDLE_IDENTIFIER`.
2. Confirm that the configured bundle identifier is the identifier you want. If you already have an App Store Connect record, match its bundle ID. The current version is 0.1.0 (27). Increment the build for repeat uploads.
3. Select the shared **EmberGuide-Internal** scheme and Any iOS Device. This scheme archives an optimized InternalBeta configuration with personal Canvas access and on-device Spark.
4. Choose Product → Archive. In Organizer select Distribute App → TestFlight Internal Only. Use a matching App Store Connect record and complete any signing, compliance or account prompts. Keep this build for your own account.
5. After processing, add the build to an internal group containing only you. Install from TestFlight on the iPhone.

The regular EmberGuide scheme archives Release with Spark and demo data. It omits personal token entry. Debug includes both features. Public Canvas distribution requires school-approved OAuth and a secure token exchange outside the app. Never package a developer secret or ask others for tokens.

## Device checks

- Start in demo mode. Tap the sparkle icon to ask a question. On supported iOS 26+ devices, enable Apple Intelligence and let the model finish downloading. Check the fallback list with Apple Intelligence unavailable.
- Tap Canvas. Enter only your school's trusted HTTPS origin and your own short-lived token if permitted. Verify the displayed host before testing. Confirm the profile, then connect and sync. Compare courses, assignment scores and due dates with Canvas.
- Try pull-to-refresh and foreground refresh. Then enable airplane mode, quit and reopen. Check the last successful data and warning. Reconnect and refresh.
- Open an assignment from a class, calendar or recent grade. Compare its due date, score and instructions with **Open in Canvas**. The link uses the school's HTTPS address and opens in the Canvas app or a browser. Local assignments have no Canvas link. Grade changes in EmberGuide affect estimates only.
- Tap a grade alert with the app closed and verify the assignment and grade change. Tap a comment alert and verify the full comment opens in Feedback.
- Open Spark from the personal dashboard. Search for an older graded assignment and a recent comment. Ask about the assignment, expand **Sources used** and check the cited details. Follow-ups can include excerpts from the last three exchanges. Saved answers stay on this device. The evidence list and parent preferences last for the session.
- In **Study tools**, try a homework budget, review yesterday’s dated work, and practice from a lesson. Select a class under **Grade goals**. Compare its estimated average with the eligible scores and category weights. A pending assignment should only change the projection. No score is written back.
- Opening Spark checks Canvas for recent announcements and accessible module materials. Automatic discovery prioritizes modules near assignment due dates. It takes up to five recent announcements and four resource requests per course, with 24 resource requests overall. It can follow one level of same-course Canvas page links. A posting date alone never confirms an exam date. Use **Add a Canvas lesson** for material outside those limits.
- Hide a class, reopen Spark and verify its sources and related saved answers disappear. With the phone offline, check that saved assignments remain searchable. Newly discovered lesson text is session-only.
- Disconnect and relaunch. Verify the local account and snapshot are gone. Revoke the test token separately in Canvas.

Canvas reads active courses and published assignments with embedded submissions. Outstanding status is inferred. Planner notes, teacher-specific grade calculations and local demo edits do not sync. Check device behavior after each release.

## Automated verification

Run `swift test --package-path Core` and `swift test --package-path Canvas` separately. Canvas tests use in-memory credentials and synthetic network responses.

Run `python3 UITests/run.py "iPhone Duo"` from this directory for simulator workflow tests. It uses a temporary project with a separate bundle identifier, an in-memory login fixture and synthetic transport. The release project does not include these fixtures.

## Try My To-Dos

Add a note with a title and due date, optionally choosing a course and adding details. Use the pencil to edit it. Tap the circle to complete it, then expand Completed and tap its checkmark to reopen it. Changes persist in the app’s local demo preferences. Relative dates use the snapshot date in Pacific time.

## Try Spark’s bulk grade editor

Open **Spark → Bulk grade editor** or use the shortcut below **Grade activity**. Paste one instruction per line, repeating the class on each line. On devices with Apple Intelligence available, try “For Drama, change Shakespeare Quiz to 18/20 and give full credit for Costume Worksheet.” Spark suggests edits on device. Check the proposals against the original line and turn on each suggestion you want.

The three-column format works offline with or without Apple Intelligence. Use pipes or paste three tab-separated columns from a spreadsheet.

```text
Drama | Shakespeare Quiz | 18/20
Drama | Costume Worksheet | full
English | Research Paper | 92%
English | Reading Log | restore
Math | All missing before 2026-11-01 | ignore
```

Use visible Canvas assignments, including locked work. Use the regular assignment editor for locally created work. A fraction sets both earned and possible points, even when the total differs from Canvas. Use 5/0 for five extra-credit points. A bare score or percentage keeps the current total. Percentages are converted to points and rounded to two decimal places. Restore clears the local adjustment and returns both values to Canvas grades. All missing uses Canvas’s missing flag. The optional cutoff excludes undated work and work due on or after local midnight on the specified date.

**Review changes** preselects exact matches from structured input. Resolve similar titles with the assignment picker, edit scores, and deselect unwanted changes. A duplicate target blocks saving until only one is selected. Check every class estimate, then confirm **Apply selected changes**. The pasted text is transient. Approved changes and the optional reason appear in Grade activity and sync with family when enabled. Canvas stays unchanged.

**Undo batch** restores previous adjustments in one local save. Each family device receives individual changes, so wait for sync before undoing. A partial or superseded batch cannot be reversed as a group. Individual eligible changes can still be undone from history.
