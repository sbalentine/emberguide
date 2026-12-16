import XCTest
@testable import EmberGuideCore
final class ParityCategoryAvailableWeightTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryAvailableWeight.available(weights:["math":40.0, "science":35.5, "art":24.5], editing:"science"), 35.5) }
    func testBoundary1() { XCTAssertEqual(CategoryAvailableWeight.available(weights:["a":60.0, "b":40.0], editing:"c"), 0.0) }
}
