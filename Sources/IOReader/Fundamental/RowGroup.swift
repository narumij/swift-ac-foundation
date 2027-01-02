//
//  RowGroup.swift
//  swift-ac-foundation
//
//  Created by narumij on 2027/01/02.
//

import IOBase

public protocol RowGroup {
  static func readRow() throws -> (value: Self, separator: UInt8?)
}

extension RowGroup {

  @inlinable
  public static func stdin() -> Self {
    consumeNewline(try! readRow())
  }

  @inlinable
  static func groups(rows: Int) -> AnyIterator<Self> {
    var count = rows
    return .init {
      guard count > 0 else { return nil }
      count -= 1
      let (value, separator) = try! readRow()
      precondition(
        isNilOrAsciiNewLine(separator),
        "each row must hold exactly one group: read \(value), next \(describeByte(separator))")
      return consumeNewline((value, separator))
    }
  }
}

public protocol RowGroups: ~Copyable {
  associatedtype Element: RowGroup
  init<S>(_ sequence: S) where S: Sequence, S.Element == Element
}

extension RowGroups where Self: ~Copyable {

  @inlinable
  public static func stdin(rows: Int) -> Self {
    .init(Element.groups(rows: rows))
  }
}

extension Array: RowGroups where Element: RowGroup {}
extension Set: RowGroups where Element: RowGroup {}
