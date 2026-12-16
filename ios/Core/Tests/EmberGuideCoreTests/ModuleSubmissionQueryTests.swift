import XCTest
@testable import EmberGuideCore
final class ModuleSubmissionQueryTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(ModuleSubmissionQuery.query(ids:["3"]),"student_ids%5B%5D=self&assignment_ids%5B%5D=3&per_page=100")
        XCTAssertEqual(ModuleSubmissionQuery.query(ids:["a","b"]),"student_ids%5B%5D=self&assignment_ids%5B%5D=a&assignment_ids%5B%5D=b&per_page=100")
    }
    func testEdgeCase() {
    let result = ModuleSubmissionQuery.query(ids: ["x"])
    XCTAssertTrue(result.hasPrefix("student_ids%5B%5D=self&"))
    XCTAssertTrue(result.hasSuffix("&per_page=100"))
    XCTAssertTrue(result.contains("assignment_ids%5B%5D=x"))
}
}
