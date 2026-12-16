import XCTest
@testable import EmberGuideCore
final class ParityGradeDateLabelTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeDateLabel.text(Date(timeIntervalSince1970: 1705622400), zone: .gmt), "Jan 19") }
    func testBoundary1() { XCTAssertEqual(GradeDateLabel.text(Date(timeIntervalSince1970: 1706659200), zone: TimeZone(secondsFromGMT: -3600)!), "Jan 30") }
}
