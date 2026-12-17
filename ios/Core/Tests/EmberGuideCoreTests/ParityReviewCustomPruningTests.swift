import XCTest
@testable import EmberGuideCore
final class ParityReviewCustomPruningTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewCustomPruning.remove(ids:[], custom:["a"]), []) }
    func testBoundary1() { XCTAssertEqual(ReviewCustomPruning.remove(ids:["custom-m","custom-n","custom-o"], custom:["n"]), ["custom-m","custom-o"]) }
}
