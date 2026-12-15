import XCTest
@testable import EmberGuideCore
final class GradeScaleTests: XCTestCase {
    func testContract() {
        XCTAssertNil(GradeScale.letter(nil))
        XCTAssertEqual(GradeScale.letter(96.99), "A")
        XCTAssertEqual(GradeScale.letter(97), "A+")
        XCTAssertEqual(GradeScale.letter(59.9), "F")
        XCTAssertEqual(GradeScale.letter(80), "B-")
    }
    func testEdgeCase() {
    XCTAssertNil(GradeScale.letter(nil))
    XCTAssertEqual(GradeScale.letter(96.99), "A")
    XCTAssertEqual(GradeScale.letter(97), "A+")
    XCTAssertEqual(GradeScale.letter(59.9), "F")
    XCTAssertEqual(GradeScale.letter(80), "B-")
    XCTAssertEqual(GradeScale.letter(63.999), "D-")
    XCTAssertEqual(GradeScale.letter(-0.5), "F")
    XCTAssertNotEqual(GradeScale.letter(93.999), "A")
}
}
