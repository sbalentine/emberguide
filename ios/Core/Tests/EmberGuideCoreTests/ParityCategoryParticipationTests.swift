import XCTest
@testable import EmberGuideCore
final class ParityCategoryParticipationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CategoryParticipation.inactive(weights:["b":12.5, "a":3.0, "c":0.0], possible:["b":-2.0, "a":0.0]), ["a", "b"]) }
    func testBoundary1() { XCTAssertEqual(CategoryParticipation.inactive(weights:["m":7.0, "n":0.0, "o":-2.0], possible:["m":0.0, "o":4.0, "n":0.0]), ["m"]) }
}
