import XCTest
@testable import EmberGuideCore
final class SparkManualSubjectTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkManualSubject.update(record:["id":"c","title_error":"x"],title:"Lab",stamp:"t"),["id":"c","title":"Lab","title_source":"manual","updated_at":"t"])
        XCTAssertEqual(SparkManualSubject.update(record:[:],title:"A",stamp:"B"),["title":"A","title_source":"manual","updated_at":"B"])
    }
    func testEdgeCase() {
    let result = SparkManualSubject.update(record: ["id": "c", "title_error": "x"], title: "  Hi  ", stamp: "t")
    XCTAssertEqual(result["title"], "Hi")
    XCTAssertNil(result["title_error"])
    XCTAssertEqual(result["title_source"], "manual")
    XCTAssertEqual(result["updated_at"], "t")
}
}
