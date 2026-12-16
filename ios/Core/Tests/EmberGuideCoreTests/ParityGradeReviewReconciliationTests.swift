import XCTest
@testable import EmberGuideCore
final class ParityGradeReviewReconciliationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeReviewReconciliation.merge(old:["a":"1","b":"2"],current:["b":"3"],low:[],removed:["b"]), ["a":"1"]) }
    func testBoundary1() { XCTAssertEqual(GradeReviewReconciliation.merge(old:[:],current:["x":"5","y":"6"],low:["y"],removed:[]), ["y":"6"]) }
}
