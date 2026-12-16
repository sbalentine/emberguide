import XCTest
@testable import EmberGuideCore
final class RestoreRefreshMetadataTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(RestoreRefreshMetadata.patch(old:["last_refresh_error":"x"],included:true,parsed:"d"),["last_successful_update":"d"])
        XCTAssertEqual(RestoreRefreshMetadata.patch(old:["other":"1"],included:false,parsed:"d"),["other":"1"])
    }
    func testEdgeCase() {
    let result = RestoreRefreshMetadata.patch(old: ["last_successful_update": "old", "keep": "yes"], included: true, parsed: nil)
    XCTAssertEqual(result, ["keep": "yes"])
}
}
