import XCTest
@testable import EmberGuideCore
final class JournalAllocationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(JournalAllocation.ids(next:4,count:3),[4,5,6])
        XCTAssertEqual(JournalAllocation.ids(next:1,count:0),[])
        XCTAssertNil(JournalAllocation.ids(next:Int.max,count:1))
    }
    func testEdgeCase() {
    XCTAssertEqual(JournalAllocation.ids(next: 10, count: 3), [10, 11, 12])
    XCTAssertEqual(JournalAllocation.ids(next: -1, count: 2), [-1, 0])
    XCTAssertNil(JournalAllocation.ids(next: Int.max - 1, count: 2))
    XCTAssertNil(JournalAllocation.ids(next: 0, count: 10_001))
}
}
