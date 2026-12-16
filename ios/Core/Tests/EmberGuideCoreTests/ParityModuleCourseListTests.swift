import XCTest
@testable import EmberGuideCore
final class ParityModuleCourseListTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ModuleCourseList.visible([]), []) }
    func testBoundary1() { XCTAssertEqual(ModuleCourseList.visible(["Manual-a","manual-b","MANUAL-c"]), ["Manual-a","MANUAL-c"]) }
}
