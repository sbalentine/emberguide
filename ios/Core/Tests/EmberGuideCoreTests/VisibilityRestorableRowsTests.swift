import XCTest
@testable import EmberGuideCore
final class VisibilityRestorableRowsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(VisibilityRestorableRows.ids(active:[3,1,2],saved:[2,3,7],names:[3:"Art",2:"Math"]),[3,2])
        XCTAssertEqual(VisibilityRestorableRows.ids(active:[],saved:[1],names:[:]),[])
    }
    func testEdgeCase() {
        let result = VisibilityRestorableRows.ids(active: [5, 4], saved: [4, 5], names: [:])
        XCTAssertEqual(result, [4, 5])
    }
}
