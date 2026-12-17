import XCTest
@testable import EmberGuideCore
final class ParityRecurrenceBoundTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(RecurrenceBound.additional(frequency:"DAILY", count:nil, hasUntil:true), 499) }
    func testBoundary1() { XCTAssertEqual(RecurrenceBound.additional(frequency:"MONTHLY", count:2, hasUntil:false), 1) }
}
