import XCTest
@testable import EmberGuideCore
final class CategoryReassignmentImpactTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CategoryReassignmentImpact.affected(mapping:[2:"a",3:"b"],removed:["a"],graded:[3,2,2,4]),[2])
        XCTAssertEqual(CategoryReassignmentImpact.affected(mapping:[:],removed:["a"],graded:[1]),[])
    }
    func testEdgeCase() {
    let result = CategoryReassignmentImpact.affected(mapping: [1: "b", 2: "a"], removed: ["a", "b"], graded: [2, 2, 1, 1])
    XCTAssertEqual(result, [2, 1])
}
}
