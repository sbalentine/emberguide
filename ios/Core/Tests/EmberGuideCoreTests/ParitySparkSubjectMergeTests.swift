import XCTest
@testable import EmberGuideCore
final class ParitySparkSubjectMergeTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkSubjectMerge.update(saved:["title_source":"pending"],title:"Alpha",failure:"boom"), ["title":"Alpha","title_source":"ai"]) }
    func testBoundary1() { XCTAssertEqual(SparkSubjectMerge.update(saved:["title_source":"pending","title_error":"old"],title:nil,failure:"retry"), ["title_error":"retry","title_source":"pending"]) }
}
