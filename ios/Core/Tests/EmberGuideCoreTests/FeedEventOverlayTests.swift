import XCTest
@testable import EmberGuideCore
final class FeedEventOverlayTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(FeedEventOverlay.fields(base:["a":"1","b":"2"],changes:["a":nil,"b":"3"]),["b":"3"])
        XCTAssertEqual(FeedEventOverlay.fields(base:[:],changes:["type":"x"]),["type":"x"])
    }
    func testEdgeCase() {
    let merged = FeedEventOverlay.fields(base: ["a": "1", "b": "2"], changes: ["b": nil, "c": "3"])
    XCTAssertEqual(merged, ["a": "1", "c": "3"])
    XCTAssertTrue(FeedEventOverlay.fields(base: ["a": "1"], changes: ["a": nil]).isEmpty)
}
}
