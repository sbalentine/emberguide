import XCTest
@testable import EmberGuideCore
final class ParityJournalEventOrderTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalEventOrder.combine(previous: true, missing: [], resolved: [], grades: ["g"], due: [], submissions: []), ["g"]) }
    func testBoundary1() { XCTAssertEqual(JournalEventOrder.combine(previous: false, missing: ["a"], resolved: ["b"], grades: ["c"], due: ["d"], submissions: ["e"]), []) }
}
