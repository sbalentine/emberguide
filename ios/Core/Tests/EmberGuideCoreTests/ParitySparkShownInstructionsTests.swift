import XCTest
@testable import EmberGuideCore
final class ParitySparkShownInstructionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkShownInstructions.keys(course:"b", rows:[("3",""),("3","hi")]), ["b:3"]) }
    func testBoundary1() { XCTAssertEqual(SparkShownInstructions.keys(course:"e", rows:[("2","b"),("1","a")]), ["e:2","e:1"]) }
}
