import XCTest
@testable import EmberGuideCore
final class RecurrenceBoundTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(RecurrenceBound.additional(frequency:"DAILY",count:700,hasUntil:false),499)
        XCTAssertEqual(RecurrenceBound.additional(frequency:"MONTHLY",count:nil,hasUntil:false),1)
        XCTAssertEqual(RecurrenceBound.additional(frequency:"WEEKLY",count:4,hasUntil:true),0)
    }
    func testEdgeCase() {
    XCTAssertEqual(RecurrenceBound.additional(frequency: "DAILY", count: 0, hasUntil: false), 0)
    XCTAssertEqual(RecurrenceBound.additional(frequency: "MONTHLY", count: nil, hasUntil: true), 499)
    XCTAssertEqual(RecurrenceBound.additional(frequency: "DAILY", count: 1, hasUntil: false), 0)
}
}
