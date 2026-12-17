import XCTest
@testable import EmberGuideCore
final class BackupDisplayNameTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BackupDisplayName.filename(Date(timeIntervalSince1970:0),zone:.gmt),"emberguide-backup-1970-01-01-000000.zip")
        XCTAssertEqual(BackupDisplayName.filename(Date(timeIntervalSince1970:3601),zone:.gmt),"emberguide-backup-1970-01-01-010001.zip")
    }
    func testEdgeCase() {
    let offsetZone = TimeZone(secondsFromGMT: -5 * 3600)!
    XCTAssertEqual(
        BackupDisplayName.filename(Date(timeIntervalSince1970: 0), zone: offsetZone),
        "emberguide-backup-1969-12-31-190000.zip"
    )
}
}
