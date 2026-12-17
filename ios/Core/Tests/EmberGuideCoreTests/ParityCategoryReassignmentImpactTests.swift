import XCTest
@testable import EmberGuideCore
final class ParityCategoryReassignmentImpactTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryReassignmentImpact.affected(mapping:[10:"math",20:"science"],removed:["science"],graded:[20,10,20,30]), [20]) }
    func testBoundary1() { XCTAssertEqual(CategoryReassignmentImpact.affected(mapping:[5:"history"],removed:[],graded:[5,5,7]), []) }
}
