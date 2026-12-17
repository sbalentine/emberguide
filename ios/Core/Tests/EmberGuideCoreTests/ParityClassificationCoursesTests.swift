import XCTest
@testable import EmberGuideCore
final class ParityClassificationCoursesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClassificationCourses.indices(ids:["bio", "chem"], visible:["bio", "chem", "phys"], weighted:["phys", "chem"]), [1]) }
    func testBoundary1() { XCTAssertEqual(ClassificationCourses.indices(ids:["a", "b", "c"], visible:[], weighted:["a", "b", "c"]), []) }
}
