import XCTest
@testable import EmberGuideCore
final class UnassignedGradesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(UnassignedGrades.indices(categories:[nil,"a","b"],known:["a"]),[0,2])
        XCTAssertEqual(UnassignedGrades.indices(categories:["a"],known:["a"]),[])
    }
    func testEdgeCase() {
    XCTAssertEqual(UnassignedGrades.indices(categories: ["b", "a", nil], known: ["a", "b"]), [2])
}
}
