import XCTest
@testable import EmberGuideCore
final class ParityFeedDeadlinePayloadTests: XCTestCase {
    func testBoundary0() { XCTAssertNil(FeedDeadlinePayload.fields(known:false, old:"2024-01-01T00:00:00Z", new:"2024-12-31T23:59:59Z")) }
    func testBoundary1() { XCTAssertEqual(FeedDeadlinePayload.fields(known:true, old:"2024-02-29T12:00:00Z", new:"2024-03-01T12:00:00Z"), ["previous_due_at":"2024-02-29T12:00:00Z","due_at":"2024-03-01T12:00:00Z"]) }
}
