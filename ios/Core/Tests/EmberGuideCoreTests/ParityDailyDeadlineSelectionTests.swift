import XCTest
@testable import EmberGuideCore
final class ParityDailyDeadlineSelectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyDeadlineSelection.indices(rows:[("a",nil,"B",3,false),("a",nil,"A",3,false)]), [1,0]) }
    func testBoundary1() { XCTAssertEqual(DailyDeadlineSelection.indices(rows:[("a","1","A",2,true),("a","1","B",5,false),("b","2","C",3,false)]), [2,1]) }
}
