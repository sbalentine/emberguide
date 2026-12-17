import XCTest
@testable import EmberGuideCore
final class ParityOverrideRefreshDecisionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(OverrideRefreshDecision.action(hasSubmission:false, complete:false, changed:true), "keep") }
    func testBoundary1() { XCTAssertEqual(OverrideRefreshDecision.action(hasSubmission:false, complete:true, changed:false), "keep") }
}
