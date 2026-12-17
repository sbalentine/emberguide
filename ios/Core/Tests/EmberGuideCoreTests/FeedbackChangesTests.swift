import XCTest
@testable import EmberGuideCore
final class FeedbackChangesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(FeedbackChanges.indices(previous:nil,current:["1"]),[])
        XCTAssertEqual(FeedbackChanges.indices(previous:["a","c"],current:["c","z","a","b"]),[1,3])
    }
    func testEdgeCase() {
    XCTAssertEqual(FeedbackChanges.indices(previous: nil, current: ["1"]), [])
    XCTAssertEqual(FeedbackChanges.indices(previous: ["a", "c"], current: ["c", "z", "a", "b"]), [1, 3])
    XCTAssertEqual(FeedbackChanges.indices(previous: ["a"], current: ["a", "x"]), [1])
}
}
