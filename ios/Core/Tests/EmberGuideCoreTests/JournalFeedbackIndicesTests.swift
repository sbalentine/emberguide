import XCTest
@testable import EmberGuideCore
final class JournalFeedbackIndicesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalFeedbackIndices.indices(previous:nil,current:["x"]),[])
        XCTAssertEqual(JournalFeedbackIndices.indices(previous:["a"],current:["b","a","b"]),[0,2])
    }
    func testEdgeCase() {
    XCTAssertEqual(JournalFeedbackIndices.indices(previous: ["a"], current: ["a", "b", "c", "b"]), [1, 2, 3])
}
}
