import XCTest
@testable import EmberGuideCore
final class ParitySparkContextNoticeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkContextNotice.error(valid:false, perNote:0, total:0), "Spark context allows up to 0 characters per note and 0 in total.") }
    func testBoundary1() { XCTAssertNil(SparkContextNotice.error(valid:true, perNote:0, total:0)) }
}
