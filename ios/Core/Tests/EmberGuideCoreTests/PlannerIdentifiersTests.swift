import XCTest
@testable import EmberGuideCore
final class PlannerIdentifiersTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(PlannerIdentifiers.values("1","2","3",nil,"4","5"),["1","4"])
        XCTAssertEqual(PlannerIdentifiers.values(nil,nil,nil,"a","b","c"),[nil,"a"])
    }
    func testEdgeCase() {
    let result = PlannerIdentifiers.values(nil, "b", "c", "d", "e", "f")
    XCTAssertEqual(result, ["b", "d"])
}
}
