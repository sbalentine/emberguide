import XCTest
@testable import EmberGuideCore
final class ParityClassificationFailuresTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClassificationFailures.summary(errors:[("3","x"),("1","y"),("2","z")]), "Course 3: x Course 1: y Course 2: z") }
    func testBoundary1() { XCTAssertEqual(ClassificationFailures.summary(errors:[("7","")]), "Course 7: ") }
}
