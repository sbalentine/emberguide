import XCTest
@testable import EmberGuideCore
final class BadgeGoalNamesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BadgeGoalNames.names(group:"a",goals:[1,2],titles:["First","Second"]),["a-1":"First","a-2":"Second"])
        XCTAssertEqual(BadgeGoalNames.names(group:"x",goals:[1],titles:[]),[:])
    }
    func testEdgeCase() {
    let mapped = BadgeGoalNames.names(group: "g", goals: [3, 1, 4], titles: ["Alpha", "Beta"])
    XCTAssertEqual(mapped, ["g-3": "Alpha", "g-1": "Beta"])
    XCTAssertEqual(mapped.count, 2)
}
}
