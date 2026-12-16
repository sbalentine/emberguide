import XCTest
@testable import EmberGuideCore
final class SparkContextNoticeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkContextNotice.error(valid:false,perNote:4000,total:24000),"Spark context allows up to 4000 characters per note and 24000 in total.")
        XCTAssertNil(SparkContextNotice.error(valid:true,perNote:10,total:20))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkContextNotice.error(valid: false, perNote: 1, total: 1), "Spark context allows up to 1 characters per note and 1 in total.")
}
}
