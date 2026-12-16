import XCTest
@testable import EmberGuideCore
final class DigestCourseRankOrderTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestCourseRankOrder.ids(rows:[(1,"A",89.6,false),(2,"B",90.2,false),(3,"C",nil,true),(4,"D",nil,false)]),[1,2,3])
        XCTAssertEqual(DigestCourseRankOrder.ids(rows:[]),[])
    }
    func testEdgeCase() {
    let rows: [(Int, String, Double?, Bool)] = [
        (7, "Zeta", 90.0, false),
        (8, "Alpha", 90.0, false),
        (9, "Gamma", nil, true),
        (10, "Delta", nil, false)
    ]
    XCTAssertEqual(DigestCourseRankOrder.ids(rows: rows), [8, 7, 9])
    XCTAssertEqual(DigestCourseRankOrder.ids(rows: [(21, "Solo", 42.5, false)]), [21])
    XCTAssertEqual(DigestCourseRankOrder.ids(rows: [(22, "NoGrade", nil, false)]), [])
}
}
