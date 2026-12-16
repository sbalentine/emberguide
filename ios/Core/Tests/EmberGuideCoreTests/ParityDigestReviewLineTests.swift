import XCTest
@testable import EmberGuideCore
final class ParityDigestReviewLineTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestReviewLine.line(name:"", course:"", score:"", points:"", label:""), " - : / () - Needs review") }
    func testBoundary1() { XCTAssertEqual(DigestReviewLine.line(name:"Ada", course:"Math", score:"7", points:"10", label:"70%"), "Ada - Math: 7/10 (70%) - Needs review") }
}
