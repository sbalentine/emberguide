import XCTest
@testable import EmberGuideCore
final class ParitySparkNotesCleanupTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkNotesCleanup.clean(notes:["a":"", "b":"x"]), ["b":"x"]) }
    func testBoundary1() { XCTAssertEqual(SparkNotesCleanup.clean(notes:["a":"  keep   it  "]), ["a":"keep   it"]) }
}
