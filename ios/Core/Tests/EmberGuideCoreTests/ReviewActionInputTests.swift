import XCTest
@testable import EmberGuideCore
final class ReviewActionInputTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewActionInput.error(value:"yes",score:nil,points:nil),"Choose whether the grade has been reviewed.")
        XCTAssertNil(ReviewActionInput.error(value:"false",score:0,points:1))
        XCTAssertEqual(ReviewActionInput.error(value:"true",score:1,points:0),"A valid grade is required. Reload the dashboard and try again.")
    }
    func testEdgeCase() {
    XCTAssertEqual(ReviewActionInput.error(value: "True", score: 1.0, points: 2.0), "Choose whether the grade has been reviewed.")
    XCTAssertEqual(ReviewActionInput.error(value: "true", score: 1.0, points: -1.0), "A valid grade is required. Reload the dashboard and try again.")
}
}
