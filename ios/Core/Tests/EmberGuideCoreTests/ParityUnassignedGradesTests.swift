import XCTest
@testable import EmberGuideCore
final class ParityUnassignedGradesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(UnassignedGrades.indices(categories:["a",nil,"b"],known:["a","b"]), [1]) }
    func testBoundary1() { XCTAssertEqual(UnassignedGrades.indices(categories:[nil,"a"],known:["b"]), [0,1]) }
}
