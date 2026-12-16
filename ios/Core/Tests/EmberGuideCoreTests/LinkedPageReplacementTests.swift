import XCTest
@testable import EmberGuideCore
final class LinkedPageReplacementTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(LinkedPageReplacement.pages(saved:["A"],resolved:[nil,"X","X"]),["X","X"])
        XCTAssertEqual(LinkedPageReplacement.pages(saved:["old"],resolved:[nil]),["old"])
    }
    func testEdgeCase() {
    let result = LinkedPageReplacement.pages(saved: ["A", "B"], resolved: [nil, "X", nil, "X"])
    XCTAssertEqual(result, ["X", "X"])
}
}
