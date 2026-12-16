import XCTest
@testable import EmberGuideCore
final class SparkNewConversationTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkNewConversation.metadata(id:"c",stamp:"t"),["id":"c","title":"New conversation","title_source":"pending","created_at":"t","updated_at":"t"])
        XCTAssertEqual(SparkNewConversation.metadata(id:"d",stamp:"u"),["id":"d","title":"New conversation","title_source":"pending","created_at":"u","updated_at":"u"])
    }
    func testEdgeCase() {
        let blank = SparkNewConversation.metadata(id: "", stamp: "")
        XCTAssertEqual(blank.count, 5)
        XCTAssertEqual(blank["id"], "")
        XCTAssertEqual(blank["created_at"], "")
        XCTAssertEqual(blank["updated_at"], "")
        XCTAssertEqual(blank["title"], "New conversation")
        XCTAssertEqual(blank["title_source"], "pending")
    }
}
