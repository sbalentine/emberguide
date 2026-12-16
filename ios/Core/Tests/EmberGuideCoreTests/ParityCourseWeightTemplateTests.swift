import XCTest
@testable import EmberGuideCore
final class ParityCourseWeightTemplateTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(CourseWeightTemplate.copy(rows:[], ids:["z"])) }
    func testBoundary1() { XCTAssertEqual(CourseWeightTemplate.copy(rows:[("a","Alpha",10.0),("b","Beta",20.0),("c","Gamma",30.0)], ids:["z","y","x"]), ["z":"Alpha","y":"Beta","x":"Gamma"]) }
}
