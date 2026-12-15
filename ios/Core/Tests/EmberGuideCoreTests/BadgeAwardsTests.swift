import XCTest
@testable import EmberGuideCore
final class BadgeAwardsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BadgeAwards.updated(["g-1":"old"],group:"g",goals:[1,2,3],value:2,today:"new"),["g-1":"old","g-2":"new"])
        XCTAssertEqual(BadgeAwards.updated([:],group:"s",goals:[50],value:49.99,today:"x"),[:])
    }
    func testEdgeCase() {
    let earned = ["g-5": "2021-01-01", "x-1": "keep"]
    let result = BadgeAwards.updated(earned, group: "g", goals: [5], value: 10, today: "2024-01-01")
    XCTAssertEqual(result["g-5"], "2021-01-01")
    XCTAssertEqual(result["x-1"], "keep")
}
}
