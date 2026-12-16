# EmberGuide · Personal TestFlight build

See the [Build 9 device checklist](BUILD-9.md). Use synthetic data in automated tests. The EmberGuide-Internal scheme enables the personal dashboard. The demo dashboard also supports local to-dos.

## Archive for your own iPhone

1. Open EmberGuide.xcodeproj. Select the EmberGuide target, Signing & Capabilities, All. Choose your paid team and keep automatic signing enabled.
2. Confirm that com.scottbalentine.emberguide.preview is the identifier you want. If you already have an App Store Connect record, match its bundle ID. The current version is 0.1.0 (9). Increment the build for repeat uploads.
3. Select the shared **EmberGuide-Internal** scheme and Any iOS Device. This scheme archives an optimized InternalBeta configuration with personal Canvas access and on-device Spark.
4. Choose Product → Archive. In Organizer select Distribute App → TestFlight Internal Only. Use a matching App Store Connect record and complete any signing, compliance or account prompts. Keep this build for your own account.
5. After processing, add the build to an internal group containing only you. Install from TestFlight on the iPhone.

The regular EmberGuide scheme archives Release with Spark and demo data. It omits personal token entry. Debug includes both features. Public Canvas distribution requires school-approved OAuth and a secure token exchange outside the app. Never package a developer secret or ask others for tokens.

## Device checks

- Start in demo mode. Tap the sparkle icon to ask a question. On supported iOS 26+ devices, enable Apple Intelligence and let the model finish downloading. Check the fallback list with Apple Intelligence unavailable.
- Tap Canvas. Enter only your school's trusted HTTPS origin and your own short-lived token if permitted. Verify the displayed host before testing. Confirm the profile, then connect and sync. Compare courses, assignment scores and due dates with Canvas.
- Try pull-to-refresh and foreground refresh. Then enable airplane mode, quit and reopen. Check the last successful data and warning. Reconnect and refresh.
- Test Spark from the personal dashboard. It sees up to five outstanding items, local date and your question. Verify answers against Canvas. Follow-ups use excerpts of the last three exchanges. Saved answers stay on this device.
- Disconnect and relaunch. Verify the local account and snapshot are gone. Revoke the test token separately in Canvas.

Canvas reads active courses and published assignments with embedded submissions. Outstanding status is inferred. Planner notes, teacher-specific grade calculations and local demo edits do not sync. Check device behavior after each release.

## Automated verification

Run `swift test --package-path Core` and `swift test --package-path Canvas` separately. Canvas tests use in-memory credentials and synthetic network responses.

Run `python3 UITests/run.py "iPhone Duo"` from this directory for simulator workflow tests. It uses a temporary project with a separate bundle identifier, an in-memory login fixture and synthetic transport. The release project does not include these fixtures.

## Try My To-Dos

Add a note with a title and due date, optionally choosing a course and adding details. Use the pencil to edit it. Tap the circle to complete it, then expand Completed and tap its checkmark to reopen it. Changes persist in the app’s local demo preferences. Relative dates use the snapshot date in Pacific time.
