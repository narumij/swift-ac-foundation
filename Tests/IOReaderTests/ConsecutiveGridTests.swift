import IOReader
import TestingUtil
import XCTest

final class ConsecutiveGridTests: IOReaderTestCase {
  func testCharacterGridFollowedByLines() throws {
    try SolverRunner {
      XCTAssertEqual([[Character]].stdin(rows: 2, columns: 3), [Array("..#"), Array("#..")])
      XCTAssertEqual([[Character]].stdin(rows: 2), [Array("#.."), Array("..#")])
    }.inputOnly("..#\n#..\n#..\n..#\n")
  }

  func testByteGridFollowedByLines() throws {
    try SolverRunner {
      XCTAssertEqual([[UInt8]].stdin(rows: 2, columns: 3), [Array("..#".utf8), Array("#..".utf8)])
      XCTAssertEqual([[UInt8]].stdin(rows: 2), [Array("#..".utf8), Array("..#".utf8)])
    }.inputOnly("..#\n#..\n#..\n..#\n")
  }

  func testStringGridFollowedByLines() throws {
    try SolverRunner {
      XCTAssertEqual([String].stdin(rows: 2, columns: 3), ["..#", "#.."])
      XCTAssertEqual([String].stdin(rows: 2), ["#..", "..#"])
    }.inputOnly("..#\n#..\n#..\n..#\n")
  }
}
