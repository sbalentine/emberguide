import XCTest
@testable import EmberGuideCore
final class SchoolDayRosterTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SchoolDayRoster.days(weekdays:[true,true,false],closures:[1],overrides:[2:true]),[0,2])
        XCTAssertEqual(SchoolDayRoster.days(weekdays:[true],closures:[],overrides:[0:false]),[])
    }
    func testEdgeCase() {
        let result = SchoolDayRoster.days(weekdays: [false, true, true], closures: [0, 1], overrides: [1: false, 2: true])
        XCTAssertEqual(result, [2])
        XCTAssertTrue(SchoolDayRoster.days(weekdays: [], closures: [3], overrides: [3: true]).isEmpty)
    }
}
