import XCTest
@testable import EmberGuideCore
final class SparkGradeLineTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkGradeLine.line(course:"Bio",value:89.5,letter:"B+",count:3,notice:"Check"),"- Bio: 90% (B+), 3 graded. Check")
        XCTAssertNil(SparkGradeLine.line(course:"X",value:nil,letter:"",count:0,notice:nil))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkGradeLine.line(course: "Math", value: 89.4, letter: "B", count: 1, notice: nil), "- Math: 89% (B), 1 graded")
}
}
