import XCTest
@testable import EmberGuideCore
final class ParityReviewPriorityOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewPriorityOrder.ids(rows:[(3,0,"B","a"),(1,0,"A","b"),(2,nil,"A","a")]), [2,1,3]) }
    func testBoundary1() { XCTAssertEqual(ReviewPriorityOrder.ids(rows:[(8,7,"C","m"),(5,7,"C","m"),(6,7,"C","m")]), [5,6,8]) }
}
