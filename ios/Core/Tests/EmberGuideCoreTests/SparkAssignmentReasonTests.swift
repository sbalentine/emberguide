import XCTest
@testable import EmberGuideCore
final class SparkAssignmentReasonTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkAssignmentReason.reason(locked:false,state:"open",score:0,excused:false),"graded")
        XCTAssertNil(SparkAssignmentReason.reason(locked:false,state:"open",score:nil,excused:false))
    }
    func testEdgeCase() {
        XCTAssertEqual(
            SparkAssignmentReason.reason(locked: true, state: "unsubmitted", score: nil, excused: true),
            "excused"
        )
        XCTAssertNil(
            SparkAssignmentReason.reason(locked: false, state: "unsubmitted", score: nil, excused: false)
        )
    }
}
