import XCTest
@testable import EmberGuideCore
final class ParityGradeNumberTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeNumber.text(7.04), "7.0") }
    func testBoundary1() { XCTAssertEqual(GradeNumber.text(-2.5), "-2.5") }
}
