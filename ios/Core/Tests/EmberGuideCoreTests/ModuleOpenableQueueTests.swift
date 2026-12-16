import XCTest
@testable import EmberGuideCore
final class ModuleOpenableQueueTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleOpenableQueue.ids(rows:[(1,false,true,nil,nil),(2,false,false,nil,nil)],now:5),[2])
        XCTAssertEqual(ModuleOpenableQueue.ids(rows:[(1,true,false,nil,nil)],now:2),[])
    }
    func testEdgeCase() {
    let rows: [(Int, Bool, Bool, Int?, Int?)] = [
        (7, false, false, nil, nil),
        (8, true, false, nil, nil),
        (9, false, true, nil, nil)
    ]
    XCTAssertEqual(ModuleOpenableQueue.ids(rows: rows, now: 1), [7])
    XCTAssertEqual(ModuleOpenableQueue.ids(rows: [], now: 0), [])
}
}
