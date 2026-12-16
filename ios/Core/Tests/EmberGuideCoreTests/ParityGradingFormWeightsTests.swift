import XCTest
@testable import EmberGuideCore
final class ParityGradingFormWeightsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(GradingFormWeights.weights(rows:[("p","", "0")]), ["p":0.0]) }
    func testBoundary1() { XCTAssertNil(GradingFormWeights.weights(rows:[("q","Quiz","Infinity")])) }
}
