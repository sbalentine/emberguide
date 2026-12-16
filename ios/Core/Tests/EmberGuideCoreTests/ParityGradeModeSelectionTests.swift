import XCTest
@testable import EmberGuideCore
final class ParityGradeModeSelectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeModeSelection.mode(course: "", modes: ["": "letter"]), "letter") }
    func testBoundary1() { XCTAssertEqual(GradeModeSelection.mode(course: "abc", modes: ["abc": ""]), "") }
}
