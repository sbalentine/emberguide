import XCTest
@testable import EmberGuideCore
final class ParityBackupDisplayNameTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BackupDisplayName.filename(Date(timeIntervalSince1970:86399), zone:.gmt), "emberguide-backup-1970-01-01-235959.zip") }
    func testBoundary1() { XCTAssertEqual(BackupDisplayName.filename(Date(timeIntervalSince1970:0), zone:TimeZone(secondsFromGMT: 19800)!), "emberguide-backup-1970-01-01-053000.zip") }
}
