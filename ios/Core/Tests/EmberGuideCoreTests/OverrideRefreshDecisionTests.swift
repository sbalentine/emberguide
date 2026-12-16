import XCTest
@testable import EmberGuideCore
final class OverrideRefreshDecisionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(OverrideRefreshDecision.action(hasSubmission:true,complete:false,changed:true),"capture")
        XCTAssertEqual(OverrideRefreshDecision.action(hasSubmission:true,complete:true,changed:true),"remove")
        XCTAssertEqual(OverrideRefreshDecision.action(hasSubmission:false,complete:true,changed:true),"keep")
    }
    func testEdgeCase() {
    XCTAssertEqual(OverrideRefreshDecision.action(hasSubmission: true, complete: true, changed: false), "keep")
}
}
