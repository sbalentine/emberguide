import XCTest
@testable import EmberGuideCore
final class ParitySparkManualSubjectTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkManualSubject.update(record:["title":"","title_source":"auto","title_error":"old"],title:"  ",stamp:"2024-01-02T03:04:05.000000"), ["title":"","title_source":"manual","updated_at":"2024-01-02T03:04:05.000000"]) }
    func testBoundary1() { XCTAssertEqual(SparkManualSubject.update(record:["id":"c1","notes":"keep"],title:"  Math  Science  ",stamp:"2024-12-31T23:59:59.000000"), ["id":"c1","notes":"keep","title":"Math  Science","title_source":"manual","updated_at":"2024-12-31T23:59:59.000000"]) }
}
