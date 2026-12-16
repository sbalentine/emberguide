import XCTest
@testable import EmberGuideCore
final class SchoolYearExclusionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolYearExclusions.indices(rows:[(true,true,"school"),(true,false,"no_school"),(false,true,nil),(true,true,nil)]),[1,3])
        XCTAssertEqual(SchoolYearExclusions.indices(rows:[]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(SchoolYearExclusions.indices(rows: [(true, true, "school"), (true, true, "holiday")]), [1])
}
}
