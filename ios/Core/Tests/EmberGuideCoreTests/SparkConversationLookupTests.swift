import XCTest
@testable import EmberGuideCore
final class SparkConversationLookupTests: XCTestCase {
    func testContract() {
        XCTAssertEqual(SparkConversationLookup.index(id:"a",validFormat:true,keys:["b","a"]),1)
        XCTAssertNil(SparkConversationLookup.index(id:"a",validFormat:false,keys:["a"]))
        XCTAssertNil(SparkConversationLookup.index(id:nil,validFormat:true,keys:[]))
    }
    func testEdgeCase() {
    XCTAssertEqual(SparkConversationLookup.index(id: "a", validFormat: true, keys: ["a", "a", "b"]), 0)
    XCTAssertNil(SparkConversationLookup.index(id: "missing", validFormat: true, keys: ["a", "b"]))
}
}
