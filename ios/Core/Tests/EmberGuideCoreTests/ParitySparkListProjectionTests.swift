import XCTest
@testable import EmberGuideCore
final class ParitySparkListProjectionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkListProjection.fields(record:["id":"B","title":"T","created_at":"2024-01-01","updated_at":"2024-01-02","answer":"secret"],count:5), ["id":"B","title":"T","created_at":"2024-01-01","updated_at":"2024-01-02","turn_count":"5"]) }
    func testBoundary1() { XCTAssertEqual(SparkListProjection.fields(record:["title":"OnlyTitle","updated_at":"2024-02-01"],count:1), ["title":"OnlyTitle","updated_at":"2024-02-01","turn_count":"1"]) }
}
