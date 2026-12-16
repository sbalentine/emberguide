import XCTest
@testable import EmberGuideCore
final class ParityGradeScaleTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeScale.letter(87), "B+") }
    func testBoundary1() { XCTAssertEqual(GradeScale.letter(66.999), "D") }
}
