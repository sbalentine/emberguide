import XCTest
@testable import EmberGuideCore
final class ParityCatalogProjectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CatalogProjection.fields(record:["course_id":"9","name":"Essay","points_possible":"20","description":"dropped","graded_at":"dropped"]), ["course_id":"9","name":"Essay","points_possible":"20"]) }
    func testBoundary1() { XCTAssertEqual(CatalogProjection.fields(record:["quiz_id":"7","quiz_ids":"3","lock_at":"2021-09-02T00:00:00Z","locked_for_user":"false","locked":"true","updated_at":"2021-08-20T00:00:00Z","notes":"dropped"]), ["quiz_id":"7","lock_at":"2021-09-02T00:00:00Z","locked_for_user":"false","updated_at":"2021-08-20T00:00:00Z"]) }
}
