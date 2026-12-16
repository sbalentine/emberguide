import XCTest
@testable import EmberGuideCore
final class ReviewScoreChangesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewScoreChanges.invalidated(saved:["x":[1,4],"y":[1,2]],current:["x":[1,3]]),["x"])
        XCTAssertEqual(ReviewScoreChanges.invalidated(saved:[:],current:[:]),[])
    }
    func testEdgeCase() {
    let saved = ["a": [2.0, 5.0], "b": [3.0, 4.0]]
    let current = ["a": [2.0, 5.0], "b": [3.0, 6.0], "c": [1.0, 2.0]]
    XCTAssertEqual(ReviewScoreChanges.invalidated(saved: saved, current: current), ["b"])
}
}
