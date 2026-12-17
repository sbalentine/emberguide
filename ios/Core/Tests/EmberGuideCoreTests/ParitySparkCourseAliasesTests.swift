import XCTest
@testable import EmberGuideCore
final class ParitySparkCourseAliasesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkCourseAliases.merge(names:[:], aliases:[:]), [:]) }
    func testBoundary1() { XCTAssertEqual(SparkCourseAliases.merge(names:["a":"A"], aliases:["a":""]), ["a":""]) }
}
