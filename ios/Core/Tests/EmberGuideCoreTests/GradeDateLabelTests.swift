import XCTest
@testable import EmberGuideCore
final class GradeDateLabelTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(GradeDateLabel.text(nil,zone:.gmt),"No date")
        XCTAssertEqual(GradeDateLabel.text(Date(timeIntervalSince1970:0),zone:.gmt),"Jan 1")
        XCTAssertEqual(GradeDateLabel.text(Date(timeIntervalSince1970:0),zone:TimeZone(secondsFromGMT:-3600)!),"Dec 31")
    }
    func testEdgeCase() {
    let date = Date(timeIntervalSince1970: -3600)
    XCTAssertEqual(GradeDateLabel.text(date, zone: TimeZone(secondsFromGMT: 32400)!), "Jan 1")
}
}
