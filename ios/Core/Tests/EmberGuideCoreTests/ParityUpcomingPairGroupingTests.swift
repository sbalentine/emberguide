import XCTest
@testable import EmberGuideCore
final class ParityUpcomingPairGroupingTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(UpcomingPairGrouping.groups(rows:[(0,5),(0,9),(5,0)]), [0:[5,9],5:[0]]) }
    func testBoundary1() { XCTAssertEqual(UpcomingPairGrouping.groups(rows:[(nil,3),(nil,4)]), [:]) }
}
