import XCTest
@testable import EmberGuideCore
final class VisibleSubmissionIndexTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(VisibleSubmissionIndex.visible(entries:["x":[:],"a":["x":"ok"]],hidden:["x"]),["a":["x":"ok"]])
        XCTAssertEqual(VisibleSubmissionIndex.visible(entries:[:],hidden:["x"]),[:])
    }
    func testEdgeCase() {
    let result = VisibleSubmissionIndex.visible(entries: ["a": ["b": "ok"], "c": ["d": "no"]], hidden: ["c"])
    XCTAssertEqual(result, ["a": ["b": "ok"]])
}
}
