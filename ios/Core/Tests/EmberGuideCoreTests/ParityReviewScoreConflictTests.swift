import XCTest
@testable import EmberGuideCore
final class ParityReviewScoreConflictTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewScoreConflict.changed(oldScore:0.0,oldPoints:2.0,score:0.0,points:2.0), false) }
    func testBoundary1() { XCTAssertEqual(ReviewScoreConflict.changed(oldScore:0.0,oldPoints:2.0,score:0.1,points:2.0), true) }
}
