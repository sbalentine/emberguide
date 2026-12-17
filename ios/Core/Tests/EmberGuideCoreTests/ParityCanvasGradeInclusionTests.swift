import XCTest
@testable import EmberGuideCore
final class ParityCanvasGradeInclusionTests: XCTestCase {
    func testBoundary0() { XCTAssertEqual(CanvasGradeInclusion.indices(rows:[(true,false,0.0,0.0,nil),(true,true,5.0,2.0,false),(true,false,7.5,2.5,nil)]), [0, 2]) }
    func testBoundary1() { XCTAssertEqual(CanvasGradeInclusion.indices(rows:[(true,false,2.0,4.0,nil),(true,false,2.0,4.0,false),(true,false,nil,4.0,nil)]), [0, 1]) }
}
