import XCTest
@testable import EmberGuideCore
final class ParityDailyOverviewShapeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyOverviewShape.valid(present: true, bulletsValid: true, generatedDay: nil, day: "2026-01-01", canvasType: nil), false) }
    func testBoundary1() { XCTAssertEqual(DailyOverviewShape.valid(present: false, bulletsValid: false, generatedDay: "2026-01-01", day: "2026-01-01", canvasType: "string"), true) }
}
