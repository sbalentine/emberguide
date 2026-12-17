import XCTest
@testable import EmberGuideCore
final class SparkSourceLimitsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSourceLimits.valid(sources:[(1,"abc")],maxCount:1,maxText:3),true)
        XCTAssertEqual(SparkSourceLimits.valid(sources:[(0,"a")],maxCount:1,maxText:3),false)
        XCTAssertEqual(SparkSourceLimits.valid(sources:[(1,"abc")],maxCount:1,maxText:2),false)
    }
    func testEdgeCase() {
    let combined = "e\u{0301}"
    XCTAssertEqual(combined.unicodeScalars.count, 2)
    XCTAssertEqual(SparkSourceLimits.valid(sources: [(1, combined)], maxCount: 1, maxText: 2), true)
    XCTAssertEqual(SparkSourceLimits.valid(sources: [(1, combined)], maxCount: 1, maxText: 1), false)
}
}
