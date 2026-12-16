import XCTest
@testable import EmberGuideCore
final class ModuleDayPageCountTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleDayPageCount.count(titles:[" Monday reading","tuesday","Sunday","Mondayish"]),2)
        XCTAssertEqual(ModuleDayPageCount.count(titles:[]),0)
    }
    func testEdgeCase() {
        XCTAssertEqual(ModuleDayPageCount.count(titles: ["  Friday", "saturday", "Wednesday notes", "mondayish"]), 2)
    }
}
