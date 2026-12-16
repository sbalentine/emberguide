import XCTest
@testable import EmberGuideCore
final class GradingModeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradingMode.resolve([:],course:"1"),"points")
        XCTAssertNil(GradingMode.resolve(["2":"bad"],course:"2"))
        XCTAssertEqual(GradingMode.resolve(["2":"weighted"],course:"2"),"weighted")
    }
    func testEdgeCase() {
    XCTAssertEqual(GradingMode.resolve(["3": "points"], course: "3"), "points")
}
}
