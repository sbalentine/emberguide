import XCTest
@testable import EmberGuideCore
final class ParityDigestBulletLinesTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DigestBulletLines.lines(error:"E", bullets:[], source:"S"), ["E"]) }
    func testBoundary1() { XCTAssertEqual(DigestBulletLines.lines(error:nil, bullets:["A","B","C"], source:"Src"), ["- A","- B","- C","Src"]) }
}
