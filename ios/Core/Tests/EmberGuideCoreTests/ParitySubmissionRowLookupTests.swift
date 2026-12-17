import XCTest
@testable import EmberGuideCore
final class ParitySubmissionRowLookupTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SubmissionRowLookup.indices(rows:[(4,9),(nil,4)]), ["4":1]) }
    func testBoundary1() { XCTAssertEqual(SubmissionRowLookup.indices(rows:[(nil,nil),(6,6),(6,nil)]), ["6":2]) }
}
