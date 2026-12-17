import XCTest
@testable import EmberGuideCore

final class SparkConditionalScopeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkConditionalScope.indices(rows:[(false,true,false,1),(false,false,true,2),(true,false,true,140),(false,false,true,141)]),[2])
        XCTAssertEqual(SparkConditionalScope.indices(rows:[]),[])
    }
    func testEdgeCase() {
        XCTAssertEqual(SparkConditionalScope.indices(rows:[(true,true,true,10),(false,false,true,20),(true,false,false,1),(false,false,true,140)]),[3])
    }
}
