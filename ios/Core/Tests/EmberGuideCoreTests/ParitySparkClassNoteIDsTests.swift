import XCTest
@testable import EmberGuideCore
final class ParitySparkClassNoteIDsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkClassNoteIDs.valid(ids:[]), true) }
    func testBoundary1() { XCTAssertEqual(SparkClassNoteIDs.valid(ids:["aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"]), true) }
}
