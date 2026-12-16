import XCTest
@testable import EmberGuideCore
final class CanvasGradeInclusionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CanvasGradeInclusion.indices(rows:[(true,false,0,0,nil),(true,true,1,2,false),(true,false,1,3,true)]),[0])
        XCTAssertEqual(CanvasGradeInclusion.indices(rows:[(false,false,1,2,nil),(true,false,nil,3,nil)]),[])
    }
    func testEdgeCase() {
    let rows: [(Bool, Bool, Double?, Double?, Bool?)] = [
        (true, false, 0.0, 0.0, false),
        (true, false, 2.0, nil, false),
        (true, false, 3.0, 4.0, true)
    ]
    XCTAssertEqual(CanvasGradeInclusion.indices(rows: rows), [0])
}
}
