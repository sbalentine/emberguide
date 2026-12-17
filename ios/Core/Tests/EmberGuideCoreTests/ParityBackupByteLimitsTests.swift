import XCTest
@testable import EmberGuideCore
final class ParityBackupByteLimitsTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(BackupByteLimits.error("a", size: 4, prior: 6, perFile: 4, total: 10)) }
    func testBoundary1() { XCTAssertEqual(BackupByteLimits.error("b", size: 9, prior: 2, perFile: 5, total: 10), "The backup file b is too large.") }
}
