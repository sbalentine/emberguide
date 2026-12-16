import XCTest
@testable import EmberGuideCore
final class ParityFeedEventOverlayTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(FeedEventOverlay.fields(base:["type":"assignment","course_id":"7"],changes:[:]), ["type":"assignment","course_id":"7"]) }
    func testBoundary1() { XCTAssertEqual(FeedEventOverlay.fields(base:["type":"note"],changes:["course_id":nil,"assignment_id":"42"]), ["type":"note","assignment_id":"42"]) }
}
