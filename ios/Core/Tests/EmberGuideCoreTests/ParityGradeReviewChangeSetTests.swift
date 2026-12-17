import XCTest
@testable import EmberGuideCore
final class ParityGradeReviewChangeSetTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeReviewChangeSet.changed(old:["b":["score":"7","points_possible":"10"]],new:[:]), ["b"]) }
    func testBoundary1() { XCTAssertEqual(GradeReviewChangeSet.changed(old:["d":["score":"2"],"c":["score":"9"]],new:["d":["score":"2","points_possible":"5"],"c":["score":"9"]]), ["d"]) }
}
