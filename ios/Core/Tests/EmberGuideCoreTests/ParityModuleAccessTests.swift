import XCTest
@testable import EmberGuideCore
final class ParityModuleAccessTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleAccess.allowed("", locked: nil), true) }
    func testBoundary1() { XCTAssertEqual(ModuleAccess.allowed(nil, locked: true), false) }
}
