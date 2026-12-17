import XCTest
@testable import EmberGuideCore
final class SparkModelChoiceTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkModelChoice.index([("sleeping",999),("loaded",10),("loaded",30),("loaded",30)]),2)
        XCTAssertNil(SparkModelChoice.index([]))
        XCTAssertEqual(SparkModelChoice.index([("other",300),("sleeping",10)]),1)
    }
    func testEdgeCase() {
    let mixed = [("sleeping", 50), ("other", 100), ("loaded", 30)]
    XCTAssertEqual(SparkModelChoice.index(mixed), 2)

    let unknownOnly = [("other", 10), ("other", 20), ("other", 20)]
    XCTAssertEqual(SparkModelChoice.index(unknownOnly), 1)

    let single = [("sleeping", 7)]
    XCTAssertEqual(SparkModelChoice.index(single), 0)

    let negativeContext = [("loaded", -5), ("loaded", -5)]
    XCTAssertEqual(SparkModelChoice.index(negativeContext), 0)

    let empty: [(state: String, context: Int)] = []
    XCTAssertNil(SparkModelChoice.index(empty))
}
}
