import XCTest
@testable import EmberGuideCore
final class ParityCategoryAveragePreviewTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryAveragePreview.averages(totals:["a":[2,3]]), ["a":66.7]) }
    func testBoundary1() { XCTAssertEqual(CategoryAveragePreview.averages(totals:[:]), [:]) }
}
