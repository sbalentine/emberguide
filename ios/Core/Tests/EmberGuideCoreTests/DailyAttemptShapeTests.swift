import XCTest
@testable import EmberGuideCore
final class DailyAttemptShapeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyAttemptShape.valid(dateValid:true,attempts:1,attemptTimeValid:true,error:nil),true)
        XCTAssertEqual(DailyAttemptShape.valid(dateValid:true,attempts:0,attemptTimeValid:true,error:nil),false)
        XCTAssertEqual(DailyAttemptShape.valid(dateValid:true,attempts:2,attemptTimeValid:true,error:" "),false)
    }
    func testEdgeCase() {
    XCTAssertEqual(DailyAttemptShape.valid(dateValid: true, attempts: -1, attemptTimeValid: true, error: nil), false,
                   "Negative attempts must be rejected")
    XCTAssertTrue(DailyAttemptShape.valid(dateValid: true, attempts: 6, attemptTimeValid: true, error: "  boom  "),
                  "A whitespace-padded nonblank error must still count as a present error")
    XCTAssertEqual(DailyAttemptShape.valid(dateValid: true, attempts: 6, attemptTimeValid: true, error: "\t\n"), false,
                   "A whitespace-only error must not count as a present error")
}
}
