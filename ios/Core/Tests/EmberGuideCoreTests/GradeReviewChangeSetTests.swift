import XCTest
@testable import EmberGuideCore
final class GradeReviewChangeSetTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeReviewChangeSet.changed(old:["x":[:],"z":[:]],new:["a":[:],"z":[:]]),["a","x"])
        XCTAssertEqual(GradeReviewChangeSet.changed(old:[:],new:[:]),[])
    }
    func testEdgeCase() {
    let oldState = ["m": ["score": "1"], "a": ["score": "2"]]
    let newState = ["m": ["score": "3"], "c": ["score": "4"]]
    XCTAssertEqual(GradeReviewChangeSet.changed(old: oldState, new: newState), ["a", "c", "m"])
}
}
