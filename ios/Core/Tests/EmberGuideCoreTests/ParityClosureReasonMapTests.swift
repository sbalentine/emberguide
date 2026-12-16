import XCTest
@testable import EmberGuideCore
final class ParityClosureReasonMapTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClosureReasonMap.reasons(days:[2,6,10], closures:[(1,3,"Winter"),(5,7,"Break"),(2,2,"Snow")]), [2:["Winter","Snow"],6:["Break"]]) }
    func testBoundary1() { XCTAssertEqual(ClosureReasonMap.reasons(days:[5,7], closures:[(4,6,"A"),(6,8,"B")]), [5:["A"],7:["B"]]) }
}
