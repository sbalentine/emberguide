import XCTest
@testable import EmberGuideCore
final class ParityClassificationPartitionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(ClassificationPartition.groups(keys:["b","a","b","c"], assigned:["a":"A","z":"Z"]), [["a"],["b","c"]]) }
    func testBoundary1() { XCTAssertEqual(ClassificationPartition.groups(keys:["a","b"], assigned:["a":""]), [["a"],["b"]]) }
}
