import XCTest
@testable import EmberGuideCore
final class ParityDailyOverviewCommitTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyOverviewCommit.result(state:["overview":"stale","generated_at":"old","canvas_updated_at":"old","error":"boom"], error:nil, overview:"fresh", now:"2024-01-02T03:04:05Z", updated:"2024-01-02T03:04:06Z"), ["overview":"fresh","generated_at":"2024-01-02T03:04:05Z","canvas_updated_at":"2024-01-02T03:04:06Z"]) }
    func testBoundary1() { XCTAssertEqual(DailyOverviewCommit.result(state:["overview":"old","generated_at":"g","canvas_updated_at":"c"], error:"boom", overview:"fresh", now:"n", updated:"u"), ["overview":"old","generated_at":"g","canvas_updated_at":"c","error":"boom"]) }
}
