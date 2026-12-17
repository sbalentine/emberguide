import XCTest
@testable import EmberGuideCore
final class ParityReviewIdentityTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ReviewIdentity.key(course:"a,b", assignment:"c"), "[\"a,b\",\"c\"]") }
    func testBoundary1() { XCTAssertEqual(ReviewIdentity.key(course:"café", assignment:"日本語"), "[\"café\",\"日本語\"]") }
}
