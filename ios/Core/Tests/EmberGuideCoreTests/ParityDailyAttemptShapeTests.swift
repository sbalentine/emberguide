import XCTest
@testable import EmberGuideCore
final class ParityDailyAttemptShapeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(DailyAttemptShape.valid(dateValid:true, attempts:nil, attemptTimeValid:true, error:nil), false) }
    func testBoundary1() { XCTAssertEqual(DailyAttemptShape.valid(dateValid:true, attempts:3, attemptTimeValid:true, error:""), false) }
}
