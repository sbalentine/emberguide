import XCTest
@testable import EmberGuideCore
final class ParityGradeBadgeTextTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeBadgeText.text(percent:"100", letter:"A", label:nil), "100% · A") }
    func testBoundary1() { XCTAssertEqual(GradeBadgeText.text(percent:"0", letter:"F", label:"Score"), "Score · F") }
}
