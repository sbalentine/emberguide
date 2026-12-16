import XCTest
@testable import EmberGuideCore
final class OverrideVisibleAssignmentsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(OverrideVisibleAssignments.ids(rows:[(1,2),(2,4),(3,1)],hiddenClasses:[2],hiddenItems:[1]),[2])
        XCTAssertEqual(OverrideVisibleAssignments.ids(rows:[],hiddenClasses:[],hiddenItems:[]),[])
    }
    func testEdgeCase() {
    let rows = [(7, 3), (7, 3), (8, 5)]
    XCTAssertEqual(OverrideVisibleAssignments.ids(rows: rows, hiddenClasses: [7], hiddenItems: []), [5])
}
}
