import XCTest
@testable import EmberGuideCore
final class ParityDailyOverviewStampTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyOverviewStamp.merge(overview:[:],generated:"2024-06-01T09:00:00Z",refreshed:"2024-06-01T09:30:00Z"), ["generated_at":"2024-06-01T09:00:00Z","canvas_updated_at":"2024-06-01T09:30:00Z"]) }
    func testBoundary1() { XCTAssertEqual(DailyOverviewStamp.merge(overview:["generated_at":"old","canvas_updated_at":"stale"],generated:"new",refreshed:nil), ["generated_at":"new"]) }
}
