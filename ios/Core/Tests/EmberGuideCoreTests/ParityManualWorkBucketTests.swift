import XCTest
@testable import EmberGuideCore
final class ParityManualWorkBucketTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ManualWorkBucket.bucket(Date(timeIntervalSince1970: 10), now: Date(timeIntervalSince1970: 50), completed: true, knownClass: true), "submitted") }
    func testBoundary1() { XCTAssertNil(ManualWorkBucket.bucket(Date(timeIntervalSince1970: 100), now: Date(timeIntervalSince1970: 50), completed: false, knownClass: false)) }
}
