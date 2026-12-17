import XCTest
@testable import EmberGuideCore
final class ParityModuleBodyFieldTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(ModuleBodyField.key(kind: "")) }
    func testBoundary1() { XCTAssertNil(ModuleBodyField.key(kind: "page")) }
}
