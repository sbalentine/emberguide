import XCTest
@testable import EmberGuideCore
final class ParityCategoryBulkMatchTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryBulkMatch.matches(names:[3:"Homework",7:"homework extra",9:"Exam"],query:"homework",mapped:[9]), [3,7]) }
    func testBoundary1() { XCTAssertEqual(CategoryBulkMatch.matches(names:[6:"Lab Report",2:"Lab report final",8:"Notes"],query:"report",mapped:[6,2]), []) }
}
