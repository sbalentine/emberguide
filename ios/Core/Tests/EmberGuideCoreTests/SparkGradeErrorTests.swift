import XCTest
@testable import EmberGuideCore
final class SparkGradeErrorTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkGradeError.line(course:"Art",error:"No grades",notice:nil),"- Art: No grades")
        XCTAssertEqual(SparkGradeError.line(course:"Gym",error:"Pending",notice:"Wait"),"- Gym: Pending Wait")
    }
    func testEdgeCase() {
    let result = SparkGradeError.line(course: "Math", error: "Missing", notice: "")
    XCTAssertEqual(result, "- Math: Missing")
    XCTAssertTrue(result.hasPrefix("- Math: "))
    XCTAssertFalse(result.hasSuffix(" "))
}
}
