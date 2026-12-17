import XCTest
@testable import EmberGuideCore
final class SparkConversationIdentityTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkConversationIdentity.valid(key:"a",id:"a",title:" Math ",legacy:false),true)
        XCTAssertEqual(SparkConversationIdentity.valid(key:"a",id:"b",title:"Math",legacy:false),false)
        XCTAssertEqual(SparkConversationIdentity.valid(key:"a",id:"a",title:" ",legacy:false),false)
    }
    func testEdgeCase() {
    let boundary = String(repeating: "a", count: 120)
    XCTAssertEqual(SparkConversationIdentity.valid(key: "k", id: "k", title: boundary, legacy: false), true)
    XCTAssertEqual(SparkConversationIdentity.valid(key: "k", id: "k", title: boundary + "a", legacy: false), false)
    XCTAssertEqual(SparkConversationIdentity.valid(key: "k", id: "k", title: "ok", legacy: true), false)
}
}
