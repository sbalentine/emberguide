import XCTest
@testable import EmberGuideCore
final class FeedDeadlinePayloadTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(FeedDeadlinePayload.fields(known:true,old:"d",new:nil),["previous_due_at":"d"])
        XCTAssertNil(FeedDeadlinePayload.fields(known:false,old:nil,new:"d"))
        XCTAssertEqual(FeedDeadlinePayload.fields(known:true,old:nil,new:"d"),["due_at":"d"])
    }
    func testEdgeCase() {
    XCTAssertNil(FeedDeadlinePayload.fields(known: true, old: "d", new: "d"))
    XCTAssertNil(FeedDeadlinePayload.fields(known: true, old: nil, new: nil))
    XCTAssertEqual(FeedDeadlinePayload.fields(known: true, old: "a", new: "b")?.count, 2)
}
}
