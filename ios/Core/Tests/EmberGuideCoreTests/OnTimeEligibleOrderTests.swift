import XCTest
@testable import EmberGuideCore
final class OnTimeEligibleOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(OnTimeEligibleOrder.ids(rows:[(1,3,false,true),(2,nil,false,true),(3,4,false,true)]),[3,1])
        XCTAssertEqual(OnTimeEligibleOrder.ids(rows:[]),[])
    }
    func testEdgeCase() {
        let rows = [(7, 9, false, true), (3, 9, false, true), (5, 9, true, true), (2, 9, false, false)]
        XCTAssertEqual(OnTimeEligibleOrder.ids(rows: rows), [3, 7])
    }
}
