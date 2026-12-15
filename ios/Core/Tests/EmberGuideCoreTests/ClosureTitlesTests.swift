import XCTest
@testable import EmberGuideCore
final class ClosureTitlesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ClosureTitles.titles(["a":"school","b":"no_school"],labels:[:]),["b":"No school"])
        XCTAssertEqual(ClosureTitles.titles(["a":"no_school"],labels:["a":"Break"]),["a":"Break"])
    }
    func testEdgeCase() {
    let result = ClosureTitles.titles(["x": "no_school"], labels: [:])
    XCTAssertEqual(result["x"], "No school")
    XCTAssertTrue(ClosureTitles.titles([:], labels: ["a": "Break"]).isEmpty)
}
}
