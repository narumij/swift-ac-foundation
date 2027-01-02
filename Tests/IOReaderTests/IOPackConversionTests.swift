import IOReader
import IOReaderExtra
import Pack
import TestingUtil
import XCTest

private struct ConvertedEdge: IOPackConversion, Group, RowGroup {
  typealias RawValue = String
  let from: Int
  let to: Int
  let cost: Int

  static func convert(_ input: (Int, Int, Int)) -> Self {
    let (from, to, cost) = input
    return Self(from: from, to: to, cost: cost)
  }
}

private struct GroupOnly: IOPackConversion, Group {
  let value: Int
  static func convert(_ input: Int) -> Self {
    Self(value: input)
  }
}

private struct RowOnly: IOPackConversion, RowGroup {
  let value: Int
  static func convert(_ input: Int) -> Self {
    Self(value: input)
  }
}

private struct ConversionOnly: IOPackConversion {
  let value: String
  static func convert(_ input: String) -> Self {
    Self(value: input)
  }
}

final class IOPackConversionTests: IOReaderTestCase {
  func testIndependentConformances() throws {
    let originalRepresentation: ConvertedEdge.RawValue = "independent"
    XCTAssertEqual(originalRepresentation, "independent")
    XCTAssertFalse(GroupOnly.self is any RowGroup.Type)
    XCTAssertFalse(RowOnly.self is any Group.Type)
    XCTAssertFalse(ConversionOnly.self is any Group.Type)
    XCTAssertFalse(ConversionOnly.self is any RowGroup.Type)
    XCTAssertEqual(ConversionOnly.convert("text").value, "text")
    try SolverRunner {
      XCTAssertEqual(GroupOnly.stdin.value, 1)
      XCTAssertEqual(RowOnly.stdin().value, 2)
      XCTAssertEqual(Int.stdin, 3)
    }.inputOnly("1 2 3\n")
  }

  func testInferredInputAndMixedReadingModes() throws {
    try SolverRunner {
      let edge = ConvertedEdge.stdin
      XCTAssertEqual([edge.from, edge.to, edge.cost], [1, 2, 3])
      let row = ConvertedEdge.stdin()
      XCTAssertEqual([row.from, row.to, row.cost], [4, 5, 6])
      XCTAssertEqual(Int.stdin, 7)
    }.inputOnly("1\n2 3 4 5 6\r\n7\n")
  }

  func testFixedAndVariadicPacksPreserveFollowingInput() throws {
    try SolverRunner {
      XCTAssertEqual(Pack2<Int, Int>.stdin.rawValue.1, 2)
      XCTAssertEqual(Pack3<Int, Int, Int>.stdin().rawValue.2, 5)
      XCTAssertEqual(Pack4<Int, Int, Int, Int>.stdin.rawValue.3, 9)
      XCTAssertEqual(Pack<Int, Int>.stdin().rawValue.1, 11)
      XCTAssertEqual(Int.stdin, 12)
    }.inputOnly("1\n2 3 4 5\r\n6 7\n8 9 10 11 12\n")
  }
}
