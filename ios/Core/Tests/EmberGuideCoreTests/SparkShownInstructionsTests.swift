import XCTest
@testable import EmberGuideCore
final class SparkShownInstructionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkShownInstructions.keys(course:"a",rows:[("1",""),(nil,"x"),("2","T"),("2","X")]),["a:2"])
        XCTAssertEqual(SparkShownInstructions.keys(course:"a",rows:[]),[])
    }
    func testEdgeCase() {
    let result = SparkShownInstructions.keys(course: "c", rows: [("1", "a"), ("2", "b"), ("1", "c")])
    XCTAssertEqual(result, ["c:1", "c:2"])
}
}
