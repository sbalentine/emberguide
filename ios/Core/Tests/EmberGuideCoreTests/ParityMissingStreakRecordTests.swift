import XCTest
@testable import EmberGuideCore
final class ParityMissingStreakRecordTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(MissingStreakRecord.best(days:[0,0,0,0,0]), 5) }
    func testBoundary1() { XCTAssertEqual(MissingStreakRecord.best(days:[nil,0,0,0,0]), 4) }
}
