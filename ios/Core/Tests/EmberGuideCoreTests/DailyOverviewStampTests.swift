import XCTest
@testable import EmberGuideCore
final class DailyOverviewStampTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DailyOverviewStamp.merge(overview:["title":"T"],generated:"a",refreshed:"b"),["title":"T","generated_at":"a","canvas_updated_at":"b"])
        XCTAssertEqual(DailyOverviewStamp.merge(overview:["canvas_updated_at":"bad"],generated:"t",refreshed:nil),["generated_at":"t"])
    }
    func testEdgeCase() {
    let result = DailyOverviewStamp.merge(overview: ["canvas_updated_at": "stale", "note": "keep"], generated: "g", refreshed: nil)
    XCTAssertEqual(result, ["generated_at": "g", "note": "keep"])
}
}
