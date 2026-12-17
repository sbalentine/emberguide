import XCTest
@testable import EmberGuideCore
final class ParityGradeCategoryProgressTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradeCategoryProgress.counts(ids:["math","science"], graded:[1,2,2,3], mapping:[1:"math", 2:"science", 3:"math"]), ["math":2,"science":1]) }
    func testBoundary1() { XCTAssertEqual(GradeCategoryProgress.counts(ids:["a"], graded:[], mapping:[:]), ["a":0]) }
}
