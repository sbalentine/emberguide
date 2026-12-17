import XCTest
@testable import EmberGuideCore
final class ParityOnTimeEligibleOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(OnTimeEligibleOrder.ids(rows:[(4,10,false,true),(2,10,false,true),(9,10,true,true),(1,10,false,false)]), [2,4]) }
    func testBoundary1() { XCTAssertEqual(OnTimeEligibleOrder.ids(rows:[(5,7,false,true),(6,nil,false,true),(8,7,false,false),(3,12,false,true)]), [3,5]) }
}
