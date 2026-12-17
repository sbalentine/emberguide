import XCTest
@testable import EmberGuideCore
final class DigestMissingOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestMissingOrder.indices(rows:[(nil,"A",false),(1,"X",true),(0,"B",false),(-1,"Y",false)]),[3,0,2])
        XCTAssertEqual(DigestMissingOrder.indices(rows:[]),[])
    }
    func testEdgeCase() {
    let rows = [(0, "B", false), (0, "A", false), (0, "A", false)]
    XCTAssertEqual(DigestMissingOrder.indices(rows: rows), [1, 2, 0])
}
}
