import XCTest
@testable import EmberGuideCore
final class ParityModuleProgressTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleProgress.summary([false, true, nil, false]), "1 of 3 requirements complete") }
    func testBoundary1() { XCTAssertNil(ModuleProgress.summary([nil])) }
}
