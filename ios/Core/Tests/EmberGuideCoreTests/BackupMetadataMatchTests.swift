import XCTest
@testable import EmberGuideCore
final class BackupMetadataMatchTests: XCTestCase {
    func testContract() {
        XCTAssertNil(BackupMetadataMatch.error("x",content:"é",digest:"ab",expectedBytes:2,expectedDigest:"ab"))
        XCTAssertEqual(BackupMetadataMatch.error("x",content:"é",digest:"ab",expectedBytes:1,expectedDigest:"ab"),"Backup verification failed for x.")
    }
    func testEdgeCase() {
    XCTAssertNil(BackupMetadataMatch.error("a.json", content:"hi", digest:"fe", expectedBytes:2, expectedDigest:"fe"))
    XCTAssertEqual(BackupMetadataMatch.error("a.json", content:"hi", digest:"fe", expectedBytes:nil, expectedDigest:"fe"), "Backup verification failed for a.json.")
}
}
