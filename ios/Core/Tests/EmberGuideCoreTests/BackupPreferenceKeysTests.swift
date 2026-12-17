import XCTest
@testable import EmberGuideCore
final class BackupPreferenceKeysTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupPreferenceKeys.select(["backup_recipients":"a","last_backup_sent_on":"x","digest_spark_overview":"true"]),["backup_recipients":"a","digest_spark_overview":"true"])
        XCTAssertEqual(BackupPreferenceKeys.select(["recipient_email":"old"]),[:])
    }
    func testEdgeCase() {
    XCTAssertTrue(BackupPreferenceKeys.select([:]).isEmpty)
    let unrelated = BackupPreferenceKeys.select([
        "recipient_email": "old",
        "backup_recipients_extra": "a",
        "digest": "true"
    ])
    XCTAssertEqual(unrelated, [:])
    let partial = BackupPreferenceKeys.select([
        "digest_daily_enabled": "false",
        "backup_recipients": ""
    ])
    XCTAssertEqual(partial, ["backup_recipients": "", "digest_daily_enabled": "false"])
    XCTAssertEqual(partial.count, 2)
}
}
