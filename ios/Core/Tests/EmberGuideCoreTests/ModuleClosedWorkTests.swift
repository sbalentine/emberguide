import XCTest
@testable import EmberGuideCore
final class ModuleClosedWorkTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleClosedWork.ids(rows:[(1,true,false,nil,3),(2,true,true,nil,1),(3,true,false,5,1)],now:3),[1])
        XCTAssertEqual(ModuleClosedWork.ids(rows:[],now:0),[])
    }
    func testEdgeCase() {
    let rows: [(Int, Bool, Bool, Int?, Int?)] = [
        (1, true, false, 2, 3),
        (2, true, false, nil, 2),
        (3, true, true, nil, 1)
    ]
    XCTAssertEqual(ModuleClosedWork.ids(rows: rows, now: 2), [2])
}
}
