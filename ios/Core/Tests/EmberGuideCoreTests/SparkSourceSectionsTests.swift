import XCTest
@testable import EmberGuideCore
final class SparkSourceSectionsTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkSourceSections.sections(text:"Title: A\nURL: x\nTitle: B"),["Title: A\nURL: x","Title: B"])
        XCTAssertEqual(SparkSourceSections.sections(text:""),[])
    }
    func testEdgeCase() {
    let result = SparkSourceSections.sections(text: "  \nTitle: A\nURL: x\nBody\nTitle: B\nURL: y\nMore  ")
    XCTAssertEqual(result, ["Title: A\nURL: x\nBody", "Title: B\nURL: y\nMore"])
}
}
