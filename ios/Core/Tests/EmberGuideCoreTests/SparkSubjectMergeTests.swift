import XCTest
@testable import EmberGuideCore
final class SparkSubjectMergeTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSubjectMerge.update(saved:["title_error":"old"],title:"Quiz",failure:"x"),["title":"Quiz","title_source":"ai"])
        XCTAssertEqual(SparkSubjectMerge.update(saved:["title":"T"],title:nil,failure:"retry"),["title":"T","title_error":"retry"])
        XCTAssertEqual(SparkSubjectMerge.update(saved:["title_source":"manual"],title:"x",failure:"e"),["title_source":"manual"])
    }
    func testEdgeCase() {
    let merged = SparkSubjectMerge.update(saved: ["title": "Old", "title_error": "boom", "title_source": "ai"], title: "New", failure: "nope")
    XCTAssertEqual(merged["title"], "Old")
    XCTAssertEqual(merged["title_error"], "boom")
    XCTAssertEqual(merged["title_source"], "ai")
}
}
