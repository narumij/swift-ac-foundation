import IOBase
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

  func testByteGridLineEndings() throws {
    try SolverRunner {
      XCTAssertEqual(UInt8.readLine(columns: 3), Array("abc".utf8))
      XCTAssertEqual(UInt8.readLine(columns: 0), [])
      XCTAssertEqual(UInt8.readLine(columns: 3), Array("def".utf8))
      XCTAssertEqual(UInt8.readLine(columns: 3), Array("ghi".utf8))
    }.exactInput("abc\r\n\ndef\rghi")
  }

  func testByteGridRequiresLineEndingAfterColumns() throws {
    for input in ["abcd\n", "abc \n"] {
      try SolverRunner {
        XCTAssertThrowsError(try _atob.readLine(columns: 3)) {
          XCTAssertEqual($0 as? IOReaderError, .expectedNewline)
        }
      }.exactInput(input)
    }
  }

  func testByteGridShortRow() throws {
    try SolverRunner {
      XCTAssertThrowsError(try _atob.readLine(columns: 3)) {
        XCTAssertEqual($0 as? IOReaderError, .unexpectedSpace)
      }
    }.exactInput("ab\n")
  }

  func testStringGridFollowedByLines() throws {
    try SolverRunner {
      XCTAssertEqual([String].stdin(rows: 2, columns: 3), ["..#", "#.."])
      XCTAssertEqual([String].stdin(rows: 2), ["#..", "..#"])
    }.inputOnly("..#\n#..\n#..\n..#\n")
  }
}
