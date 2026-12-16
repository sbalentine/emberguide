import XCTest
@testable import EmberGuideCore
final class ParityInstructionSourceTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(InstructionSource.text(saved:"", nested:"b", description:"x", event:"y"), "") }
    func testBoundary1() { XCTAssertEqual(InstructionSource.text(saved:nil, nested:nil, description:"x", event:"y"), "x") }
}
