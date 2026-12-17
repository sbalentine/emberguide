import XCTest
@testable import EmberGuideCore
final class ParitySparkConditionalScopeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkConditionalScope.indices(rows:[(true,false,true,140),(false,true,true,3),(false,false,true,3),(true,false,true,140)]), [0, 3]) }
    func testBoundary1() { XCTAssertEqual(SparkConditionalScope.indices(rows:[(false,false,true,139),(false,false,false,139),(true,true,true,140),(true,false,true,141),(false,false,true,140)]), [0, 4]) }
}
