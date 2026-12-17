import XCTest
@testable import EmberGuideCore
final class ParityManualClassNameTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualClassName.validated("  Chorus\nPractice  "), "Chorus\nPractice") }
    func testBoundary1() { XCTAssertNil(ManualClassName.validated("\t\n \r")) }
}
