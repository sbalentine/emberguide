import XCTest
@testable import EmberGuideCore
final class BadgeCatalogTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(BadgeCatalog.names("on_time"),[5:"On the Dot",10:"Clockwork Kid",25:"Deadline Ninja",50:"Time Lord"])
        XCTAssertEqual(BadgeCatalog.names("school_year"),[25:"Off to Adventure",50:"Halfway Hero",75:"Final Stretch",100:"School Year Conqueror"])
        XCTAssertEqual(BadgeCatalog.names("unknown"),[:])
    }
    func testEdgeCase() {
    let scores = BadgeCatalog.names("strong_scores")
    XCTAssertEqual(scores.count, 4)
    XCTAssertEqual(scores[30], "Supernova")
    XCTAssertEqual(scores[5], "Spark Starter")
    XCTAssertTrue(BadgeCatalog.names("").isEmpty)
    XCTAssertTrue(BadgeCatalog.names("ON_TIME").isEmpty)
}
}
