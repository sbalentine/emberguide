import XCTest
@testable import EmberGuideCore
final class ParityCustomGradeSelectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CustomGradeSelection.indices(courses:["a","b","c","b"], visible:["b"]), [1,3]) }
    func testBoundary1() { XCTAssertEqual(CustomGradeSelection.indices(courses:["a","b"], visible:["b","a","b"]), [0,1]) }
}
