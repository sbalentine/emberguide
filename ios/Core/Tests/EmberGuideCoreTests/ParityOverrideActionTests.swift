import XCTest
@testable import EmberGuideCore
final class ParityOverrideActionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(OverrideAction.action(found: true, complete: false, before: ["7"], now: ["7"]), "baseline") }
    func testBoundary1() { XCTAssertEqual(OverrideAction.action(found: true, complete: true, before: ["8","9"], now: ["9","8"]), "remove") }
}
