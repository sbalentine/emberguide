import XCTest
@testable import EmberGuideCore
final class SparkWeekOffsetTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkWeekOffset.shift(monday:10,relative:"last"),3)
        XCTAssertEqual(SparkWeekOffset.shift(monday:10,relative:"next"),17)
        XCTAssertEqual(SparkWeekOffset.shift(monday:1,relative:"this"),1)
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkWeekOffset.shift(monday: 0, relative: "LAST"), -7)
    XCTAssertEqual(SparkWeekOffset.shift(monday: 42, relative: "someday"), 42)
}
}
