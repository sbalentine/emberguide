import XCTest
@testable import EmberGuideCore
final class ParityBadgeAwardsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(BadgeAwards.updated(["g-3":"2019-05-05"], group: "g", goals: [3, 6], value: 6.0, today: "2024-12-31"), ["g-3":"2019-05-05","g-6":"2024-12-31"]) }
    func testBoundary1() { XCTAssertEqual(BadgeAwards.updated(["g-2":"2017-07-04"], group: "g", goals: [], value: 100.0, today: "2025-02-28"), ["g-2":"2017-07-04"]) }
}
