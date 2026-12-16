import XCTest
@testable import EmberGuideCore
final class ParityGradingFormSelectionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradingFormSelections.apply(existing: ["a": "x", "b": "y"], categories: ["y"], updates: ["a": "y"]), ["a": "y", "b": "y"]) }
    func testBoundary1() { XCTAssertEqual(GradingFormSelections.apply(existing: ["a": "b", "c": "d"], categories: ["b"], updates: [:]), ["a": "b"]) }
}
