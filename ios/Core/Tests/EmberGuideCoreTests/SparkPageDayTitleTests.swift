import XCTest
@testable import EmberGuideCore
final class SparkPageDayTitleTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkPageDayTitle.title(page:"Lab",item:"Fri",parsed:""),"Fri")
        XCTAssertEqual(SparkPageDayTitle.title(page:"Quiz",item:"Lab",parsed:"past"),"Quiz")
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkPageDayTitle.title(page: "Alpha", item: "Beta", parsed: "Gamma"), "Alpha")
}
}
