import XCTest
@testable import EmberGuideCore
final class DigestStudentHeadingTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestStudentHeading.lines(name:"Alex",date:"July 2, 2026"),["Daily Digest for Alex for July 2, 2026",""])
        XCTAssertEqual(DigestStudentHeading.lines(name:"A",date:"D"),["Daily Digest for A for D",""])
    }
    func testEdgeCase() {
    let result = DigestStudentHeading.lines(name: "", date: "")
    XCTAssertEqual(result.count, 2)
    XCTAssertEqual(result[0], "Daily Digest for  for ")
    XCTAssertEqual(result[1], "")
}
}
