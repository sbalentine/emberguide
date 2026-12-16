import XCTest
@testable import EmberGuideCore
final class ParityBackupPreferenceKeysTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupPreferenceKeys.select(["backup_recipients":"v1","backup_daily_enabled":"true","digest_recipients":"v2","digest_daily_enabled":"false","digest_spark_overview":"true","last_backup_sent_on":"x"]), ["backup_recipients":"v1","backup_daily_enabled":"true","digest_recipients":"v2","digest_daily_enabled":"false","digest_spark_overview":"true"]) }
    func testBoundary1() { XCTAssertEqual(BackupPreferenceKeys.select(["digest_recipients":"v3","digest_recipient":"v4","digest_daily_enabled":"true"]), ["digest_recipients":"v3","digest_daily_enabled":"true"]) }
}
