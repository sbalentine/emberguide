import XCTest
@testable import EmberGuideCore
final class SparkNotesCleanupTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkNotesCleanup.clean(notes:["a":" Lab ","b":"\n"]),["a":"Lab"])
        XCTAssertEqual(SparkNotesCleanup.clean(notes:[:]),[:])
    }
    func testEdgeCase() {
    let cleaned = SparkNotesCleanup.clean(notes: ["a": "  \n\t ", "b": " keep ", "c": "x"])
    XCTAssertEqual(cleaned.count, 2)
    XCTAssertNil(cleaned["a"])
    XCTAssertEqual(cleaned["b"], "keep")
    XCTAssertEqual(cleaned["c"], "x")
}
}
