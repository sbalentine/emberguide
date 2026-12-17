import XCTest
@testable import EmberGuideCore
final class ParityReviewScoreChangesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewScoreChanges.invalidated(saved:["b":[1.0,2.0],"a":[3.0,4.0]], current:["b":[1.5,2.0],"a":[3.0,4.0]]), ["b"]) }
    func testBoundary1() { XCTAssertEqual(ReviewScoreChanges.invalidated(saved:["k1":[2.0,5.0],"k2":[3.0,5.0]], current:["k2":[3.0,4.0],"k3":[1.0,2.0]]), ["k2"]) }
}
