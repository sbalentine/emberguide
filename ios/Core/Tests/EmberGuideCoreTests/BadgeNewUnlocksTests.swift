import XCTest
@testable import EmberGuideCore
final class BadgeNewUnlocksTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BadgeNewUnlocks.ids(group:"a",goals:[2,3,3,4],value:3.5,previous:["a-2"]),["a-3"])
        XCTAssertEqual(BadgeNewUnlocks.ids(group:"b",goals:[1],value:0,previous:[]),[])
    }
    func testEdgeCase() {
    let result = BadgeNewUnlocks.ids(group: "c", goals: [2, 2, 3], value: 3.0, previous: [])
    XCTAssertEqual(result, ["c-2", "c-3"])
}
}
