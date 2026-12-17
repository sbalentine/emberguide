import XCTest
@testable import EmberGuideCore
final class ParityModuleStatusTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleStatus.label("submitted", false, true, true, false), "Missing") }
    func testBoundary1() { XCTAssertEqual(ModuleStatus.label("graded", false, true, false, false), "Graded") }
}
