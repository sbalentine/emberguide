import XCTest
@testable import EmberGuideCore
final class DailyDeadlineSelectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyDeadlineSelection.indices(rows:[("a",nil,"B",5,false),("a",nil,"B",1,false),("b","2","A",5,false)]),[2,0])
        XCTAssertEqual(DailyDeadlineSelection.indices(rows:[("a","1","A",nil,false),("b","1","B",3,true)]),[])
    }
    func testEdgeCase() {
    let rows: [(String, String?, String, Int?, Bool)] = [
        ("c", "3", "C", 2, false),
        ("c", "3", "C", 9, false),
        ("a", "1", "A", 4, false)
    ]
    XCTAssertEqual(DailyDeadlineSelection.indices(rows: rows), [0, 2])
}
}
