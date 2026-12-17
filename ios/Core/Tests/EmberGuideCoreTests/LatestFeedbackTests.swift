import XCTest
@testable import EmberGuideCore
final class LatestFeedbackTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(LatestFeedback.index([("A",5),(" ",9),("B",4)]),0)
        XCTAssertNil(LatestFeedback.index([("   ",nil)]))
        XCTAssertEqual(LatestFeedback.index([("A",2),("B",2)]),0)
    }
    func testEdgeCase() {
    let comments: [(text: String, time: Int?)] = [("", 0), ("  B  ", nil), ("C", -3), ("D", 1)]
    XCTAssertEqual(LatestFeedback.index(comments), 3)
    XCTAssertEqual(LatestFeedback.index([("A", nil), ("B", nil)]), 0)
    XCTAssertTrue(LatestFeedback.index([]) == nil)
}
}
