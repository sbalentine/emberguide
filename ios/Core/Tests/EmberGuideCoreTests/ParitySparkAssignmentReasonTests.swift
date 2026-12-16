import XCTest
@testable import EmberGuideCore
final class ParitySparkAssignmentReasonTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkAssignmentReason.reason(locked:false, state:"unsubmitted", score:nil, excused:true), "excused") }
    func testBoundary1() { XCTAssertEqual(SparkAssignmentReason.reason(locked:true, state:"graded", score:0, excused:false), "locked") }
}
