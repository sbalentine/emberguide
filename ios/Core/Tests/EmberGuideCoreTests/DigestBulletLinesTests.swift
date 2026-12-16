import XCTest
@testable import EmberGuideCore
final class DigestBulletLinesTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(DigestBulletLines.lines(error:nil,bullets:["A","B"],source:"S"),["- A","- B","S"])
        XCTAssertEqual(DigestBulletLines.lines(error:"No data",bullets:["A"],source:"S"),["No data"])
    }
    func testEdgeCase() {
    XCTAssertEqual(DigestBulletLines.lines(error: nil, bullets: [], source: "S"), ["S"])
}
}
