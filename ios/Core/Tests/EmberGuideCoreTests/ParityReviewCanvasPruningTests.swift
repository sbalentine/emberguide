import XCTest
@testable import EmberGuideCore
final class ParityReviewCanvasPruningTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewCanvasPruning.remove(grades:["m","n","o","p"], current:["n"], hidden:["o"]), ["m","p"]) }
    func testBoundary1() { XCTAssertEqual(ReviewCanvasPruning.remove(grades:["k","l","m"], current:[], hidden:[]), ["k","l","m"]) }
}
