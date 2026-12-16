import XCTest
@testable import EmberGuideCore
final class DailyOverviewCommitTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyOverviewCommit.result(state:["error":"x"],error:nil,overview:"ok",now:"t",updated:nil),["overview":"ok","generated_at":"t"])
        XCTAssertEqual(DailyOverviewCommit.result(state:["overview":"old"],error:"oops",overview:"",now:"x",updated:nil),["overview":"old","error":"oops"])
    }
    func testEdgeCase() {
    let failed = DailyOverviewCommit.result(state: ["error": "boom", "overview": "old"], error: "nope", overview: "fresh", now: "2024", updated: "stamp")
    XCTAssertEqual(failed["error"], "nope")
    XCTAssertEqual(failed["overview"], "old")
    XCTAssertNil(failed["generated_at"])
    let cleared = DailyOverviewCommit.result(state: ["error": "x", "canvas_updated_at": "stale"], error: nil, overview: "ok", now: "t", updated: "u")
    XCTAssertEqual(cleared, ["overview": "ok", "generated_at": "t", "canvas_updated_at": "u"])
}
}
