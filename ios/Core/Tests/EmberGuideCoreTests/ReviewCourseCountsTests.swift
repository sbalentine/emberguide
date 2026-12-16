import XCTest
@testable import EmberGuideCore
final class ReviewCourseCountsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ReviewCourseCounts.counts(rows:[(1,2,false),(1,3,true),(2,4,false)],hidden:[2]),[1:1])
        XCTAssertEqual(ReviewCourseCounts.counts(rows:[],hidden:[]),[:])
    }
    func testEdgeCase() {
    let result = ReviewCourseCounts.counts(rows: [(5, 1, false), (5, 2, false), (6, 3, true)], hidden: [])
    XCTAssertEqual(result[5], 2)
    XCTAssertNil(result[6])
}
}
