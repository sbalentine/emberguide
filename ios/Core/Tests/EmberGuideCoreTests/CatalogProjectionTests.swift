import XCTest
@testable import EmberGuideCore
final class CatalogProjectionTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(CatalogProjection.fields(record:["id":"1","description":"x","quiz_id":"3"]),["id":"1","quiz_id":"3"])
        XCTAssertEqual(CatalogProjection.fields(record:["other":"a"]),[:])
    }
    func testEdgeCase() {
    let projected = CatalogProjection.fields(record: [
        "submission_types": "online_text_entry",
        "graded_at": "2020-01-01T00:00:00Z",
        "notes": "ignored"
    ])
    XCTAssertEqual(projected, ["submission_types": "online_text_entry"])
    XCTAssertTrue(CatalogProjection.fields(record: [:]).isEmpty)
}
}
