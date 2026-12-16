import XCTest
@testable import EmberGuideCore
final class ParitySparkContextVisibilityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkContextVisibility.include(student:"", visible:["a","b"], notes:["b":"Y"]), true) }
    func testBoundary1() { XCTAssertEqual(SparkContextVisibility.include(student:"S", visible:[], notes:["a":"X"]), true) }
}
