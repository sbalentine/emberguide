import XCTest
@testable import EmberGuideCore
final class ParityJournalAssignmentIndexTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(JournalAssignmentIndex.index([("c1",""),("","c2")]), ["c1:":0, ":c2":1]) }
    func testBoundary1() { XCTAssertEqual(JournalAssignmentIndex.index([("k1","k2"),(nil,nil),("k1","k2")]), ["k1:k2":2]) }
}
