import XCTest
@testable import EmberGuideCore
final class ParityJournalAllocationTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(JournalAllocation.ids(next:5, count:-2)) }
    func testBoundary1() { XCTAssertEqual(JournalAllocation.ids(next:0, count:0), []) }
}
