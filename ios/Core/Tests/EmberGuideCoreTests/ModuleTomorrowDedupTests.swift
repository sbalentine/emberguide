import XCTest
@testable import EmberGuideCore
final class ModuleTomorrowDedupTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleTomorrowDedup.ids(rows:[(1,"Lab"),(2,"Essay"),(3,"Quiz"),(4,"Quiz")],knownIds:[1],knownNames:["Essay"]),[3])
        XCTAssertEqual(ModuleTomorrowDedup.ids(rows:[],knownIds:[],knownNames:[]),[])
    }
    func testEdgeCase() {
        let rows = [(5, "  Quiz  "), (5, "quiz"), (6, "Lab")]
        let result = ModuleTomorrowDedup.ids(rows: rows, knownIds: [6], knownNames: [])
        XCTAssertEqual(result, [5])
    }
}
