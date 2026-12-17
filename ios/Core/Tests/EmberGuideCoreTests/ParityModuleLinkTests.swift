import XCTest
@testable import EmberGuideCore
final class ParityModuleLinkTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(ModuleLink.assignment("assignment", 23, 1)) }
    func testBoundary1() { XCTAssertEqual(ModuleLink.assignment("Quiz", nil, 7), 7) }
}
