import XCTest
@testable import EmberGuideCore
final class ReviewScoreConflictTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewScoreConflict.changed(oldScore:1,oldPoints:2,score:1,points:3),true)
        XCTAssertEqual(ReviewScoreConflict.changed(oldScore:1,oldPoints:2,score:1,points:2),false)
    }
    func testEdgeCase() {
    XCTAssertTrue(ReviewScoreConflict.changed(oldScore: 2.0, oldPoints: 2.0, score: 3.0, points: 2.0))
}
}
