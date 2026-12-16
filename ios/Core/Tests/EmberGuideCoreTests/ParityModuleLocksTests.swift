import XCTest
@testable import EmberGuideCore
final class ParityModuleLocksTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleLocks.state(true, unlock: 2, close: 1, now: 2, done: false), "closed") }
    func testBoundary1() { XCTAssertEqual(ModuleLocks.state(true, unlock: 1, close: nil, now: 2, done: false), "locked") }
}
