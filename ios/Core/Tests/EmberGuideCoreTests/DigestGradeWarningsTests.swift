import XCTest
@testable import EmberGuideCore
final class DigestGradeWarningsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestGradeWarnings.ids(rows:[(1,false,true),(2,true,true),(3,false,false)]),[2,1])
        XCTAssertEqual(DigestGradeWarnings.ids(rows:[]),[])
    }
    func testEdgeCase() {
    let rows = [(7, true, false), (8, false, true), (9, false, false), (10, true, false)]
    XCTAssertEqual(DigestGradeWarnings.ids(rows: rows), [7, 10, 8])
}
}
