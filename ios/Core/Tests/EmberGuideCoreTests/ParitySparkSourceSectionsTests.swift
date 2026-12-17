import XCTest
@testable import EmberGuideCore
final class ParitySparkSourceSectionsTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(SparkSourceSections.sections(text:"Title: Alpha\nURL: http://a\nOne\r\nTitle: Beta\nURL: http://b\nTwo"), ["Title: Alpha\nURL: http://a\nOne","Title: Beta\nURL: http://b\nTwo"]) }
    func testBoundary1() { XCTAssertEqual(SparkSourceSections.sections(text:"Title: A\nURL: x\n\n   \nTitle: B\nURL: y"), ["Title: A\nURL: x","Title: B\nURL: y"]) }
}
