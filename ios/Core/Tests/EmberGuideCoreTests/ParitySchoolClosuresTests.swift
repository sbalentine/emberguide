import XCTest
@testable import EmberGuideCore
final class ParitySchoolClosuresTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SchoolClosures.matches(""), false) }
    func testBoundary1() { XCTAssertEqual(SchoolClosures.matches("non-student day"), true) }
}
