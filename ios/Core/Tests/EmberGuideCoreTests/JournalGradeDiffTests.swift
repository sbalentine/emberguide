import XCTest
@testable import EmberGuideCore
final class JournalGradeDiffTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalGradeDiff.types(old:["a":1,"b":2],new:["a":0,"b":2,"c":3]),["a":"grade_changed","c":"grade_posted"])
        XCTAssertEqual(JournalGradeDiff.types(old:nil,new:["a":4]),[:])
    }
    func testEdgeCase() {
    XCTAssertEqual(JournalGradeDiff.types(old: ["a": 1.0], new: ["a": 2.0, "b": 3.0]), ["a": "grade_changed", "b": "grade_posted"])
}
}
