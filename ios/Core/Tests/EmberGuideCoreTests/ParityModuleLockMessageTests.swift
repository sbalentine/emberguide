import XCTest
@testable import EmberGuideCore
final class ParityModuleLockMessageTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleLockMessage.label(state:"closed",date:"Dec 25",time:"11 PM",reason:""), "Closed Dec 25") }
    func testBoundary1() { XCTAssertEqual(ModuleLockMessage.label(state:"locked",date:"Jan 5",time:"8 AM",reason:"Quiz"), "Locked: Quiz") }
}
