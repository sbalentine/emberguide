"""Build a disposable, synthetic copy for simulator-only workflow tests."""
from pathlib import Path
import shutil, subprocess, tempfile, sys

harness = Path(__file__).resolve().parent
source = harness.parent
device = sys.argv[1] if len(sys.argv) > 1 else 'iPhone Duo'
with tempfile.TemporaryDirectory(prefix='EmberGuideUI-') as tmp:
    root = Path(tmp)
    for folder in ['Core','Canvas','Assets.xcassets']:
        shutil.copytree(source/folder,root/folder,ignore=shutil.ignore_patterns('.build','.swiftpm'))
    for name in ['PrivacyInfo.xcprivacy','Refresh.plist','FamilySync.swift']:
        shutil.copy(source/name,root/name)
    shutil.copytree(harness/'EmberGuide.xcodeproj',root/'EmberGuide.xcodeproj')
    shutil.copy(harness/'DisclosureTests.swift',root)
    # Keep even manual interactions in this disposable app away from real private backups.
    backup = root/'Canvas/Sources/PrivateBackups.swift'
    code = backup.read_text()
    if code.count('cloud: CloudKitBackups()') != 1: raise ValueError('Check the private backup fixture')
    backup.write_text(code.replace('cloud: CloudKitBackups()', 'cloud: FixtureBackupCloud()'))
    app = (source/'Preview.swift').read_text()
    app = app.replace('appendingPathComponent("CanvasPersonal",', 'appendingPathComponent("CanvasPersonal" + (ProcessInfo.processInfo.environment["FIXTURE_SLOT"] ?? ""),')
    for old,new in [('vault:DeviceVault()', 'vault:FixtureVault()'),('transport:DirectTransport()', 'transport:FixtureTransport()')]:
        if app.count(old) != 1: raise ValueError('Review the simulator fixture before running')
        app = app.replace(old,new)
    # Replace only the file picker in the disposable target. Exercise the production parser, preview and save.
    app = app.replace('                picking = true',r'''                if CommandLine.arguments.contains("testCalendarFile") {
                    preview = SchoolDateImport(text:"BEGIN:VCALENDAR\nBEGIN:VEVENT\nSUMMARY:Robotics club\nDTSTART:20270301\nRRULE:FREQ=WEEKLY;COUNT=3\nEND:VEVENT\nEND:VCALENDAR")
                } else { picking = true }''')
    # Use a deterministic category choice only in the disposable simulator app.
    app = app.replace('    static var available:Bool {', '    static var available:Bool {\n        if CommandLine.arguments.contains("fixtureCategories") { return true }')
    app = app.replace('        guard #available(iOS 26.0, *), let weights = course.weights', '        if CommandLine.arguments.contains("fixtureCategories") { return course.weights?.categories.first?.id }\n        guard #available(iOS 26.0, *), let weights = course.weights')
    # Exercise the production conversation state with deterministic on-device model output.
    app = app.replace('    private var unavailable: String? {','''    private var unavailable: String? {
        if CommandLine.arguments.contains("fixtureThread") { return nil }''')
    app = app.replace('                let session = LanguageModelSession', '''                if CommandLine.arguments.contains("fixtureThread") {
                    answer = history.contains("Start with the lab") ? "Next, check the essay." : "Start with the lab."
                } else {
                let session = LanguageModelSession''').replace('                guard !answer.trimmingCharacters','                }\n                guard !answer.trimmingCharacters')
    app = app.replace('Button("Choose backup file") { reading = true }','''Button("Choose backup file") {
        if CommandLine.arguments.contains("fixtureBackup"),let export {
            file = export.bytes
            key = export.code
        } else { reading = true }
    }''')
    delegate = 'UNUserNotificationCenter.current().delegate = NotificationPresenter.shared'
    if app.count(delegate) != 1: raise ValueError('Review notification setup')
    app = app.replace(delegate,delegate+'\n'+(harness/'Launch.swift.txt').read_text())
    (root/'Preview.swift').write_text(app+'\n'+(harness/'Fixture.swift.txt').read_text())
    subprocess.run(['xcodebuild','test','-project','EmberGuide.xcodeproj','-scheme','Smoke',
                    '-destination','platform=iOS Simulator,name='+device,'-parallel-testing-enabled','NO',*sys.argv[2:],
                    '-derivedDataPath',str(harness.parent/'.build'/'duo-checks')],cwd=root,check=True)
