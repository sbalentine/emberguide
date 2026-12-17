import XCTest
@testable import EmberGuideCore
final class ManualCourseProgressTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ManualCourseProgress.counts(rows:[("a",true),("a",false)]),["a":[1,2]])
        XCTAssertEqual(ManualCourseProgress.counts(rows:[]),[:])
    }
    func testEdgeCase() {
    let result = ManualCourseProgress.counts(rows: [("b", false), ("b", false)])
    XCTAssertEqual(result["b"], [0, 2])
}
}
