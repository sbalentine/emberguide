import XCTest
@testable import EmberGuideCore
final class ParityRestoreRefreshMetadataTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(RestoreRefreshMetadata.patch(old:["last_refresh_error":"boom","theme":"dark"], included:true, parsed:nil), ["theme":"dark"]) }
    func testBoundary1() { XCTAssertEqual(RestoreRefreshMetadata.patch(old:[:], included:true, parsed:"2024-05-06T07:08:09Z"), ["last_successful_update":"2024-05-06T07:08:09Z"]) }
}
