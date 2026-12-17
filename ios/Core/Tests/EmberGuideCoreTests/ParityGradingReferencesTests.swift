import XCTest
@testable import EmberGuideCore
final class ParityGradingReferencesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradingReferences.valid(categories:["unit-12"], assignments:[:]), true) }
    func testBoundary1() { XCTAssertEqual(GradingReferences.valid(categories:["A"], assignments:["CUSTOM-1":"A"]), false) }
}
