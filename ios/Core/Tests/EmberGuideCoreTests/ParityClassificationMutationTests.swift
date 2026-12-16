import XCTest
@testable import EmberGuideCore
final class ParityClassificationMutationTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClassificationMutation.approved(choices:["a":"A","b":"B"], assigned:[:], sent:["a":"A","b":"B"], eligible:["a":"A"]), ["a":"A"]) }
    func testBoundary1() { XCTAssertEqual(ClassificationMutation.approved(choices:["x":"Y","z":"W"], assigned:["z":"W"], sent:["x":"Y","z":"W"], eligible:["x":"Y","z":"W"]), ["x":"Y"]) }
}
