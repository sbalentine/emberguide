import XCTest
@testable import EmberGuideCore
final class ParityReviewCourseCountsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewCourseCounts.counts(rows:[(7,1,false),(7,2,false),(8,3,false)], hidden:[8]), [7:2]) }
    func testBoundary1() { XCTAssertEqual(ReviewCourseCounts.counts(rows:[(4,5,true),(4,6,true)], hidden:[]), [:]) }
}
