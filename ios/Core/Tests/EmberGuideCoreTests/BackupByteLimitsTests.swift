import XCTest
@testable import EmberGuideCore
final class BackupByteLimitsTests: XCTestCase {
    func testContract() {
        XCTAssertNil(BackupByteLimits.error("x",size:5,prior:5,perFile:5,total:10))
        XCTAssertEqual(BackupByteLimits.error("x",size:6,prior:5,perFile:5,total:10),"The backup file x is too large.")
        XCTAssertEqual(BackupByteLimits.error("x",size:1,prior:Int.max,perFile:5,total:Int.max),"The backup expands beyond 25 MB.")
    }
    func testEdgeCase() {
    XCTAssertEqual(BackupByteLimits.error("a", size: 3, prior: 7, perFile: 3, total: 9), "The backup expands beyond 25 MB.")
}
}
