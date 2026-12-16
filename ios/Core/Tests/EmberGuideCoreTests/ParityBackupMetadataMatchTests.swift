import XCTest
@testable import EmberGuideCore
final class ParityBackupMetadataMatchTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(BackupMetadataMatch.error("empty.json",content:"",digest:"",expectedBytes:0,expectedDigest:"")) }
    func testBoundary1() { XCTAssertEqual(BackupMetadataMatch.error("b.txt",content:"yo",digest:"cd",expectedBytes:2,expectedDigest:nil), "Backup verification failed for b.txt.") }
}
