import XCTest
@testable import EmberGuideCore
final class ParityInstructionFooterTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(InstructionFooter.labels(hasURL: true, date: nil, time: nil), ["Open in Canvas"]) }
    func testBoundary1() { XCTAssertEqual(InstructionFooter.labels(hasURL: true, date: "Fri", time: "12 PM"), ["Open in Canvas","Saved Fri · 12 PM"]) }
}
