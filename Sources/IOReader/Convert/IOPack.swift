//
//  IOPack.swift
//  swift-ac-foundation
//
//  Created by narumij on 2027/01/02.
//

import IOBase

public protocol IOPackProtocol {
  associatedtype RawValue
  var rawValue: RawValue { get }
}

public struct IOPack<each T> {

  public typealias RawValue = (repeat each T)

  public var rawValue: RawValue

  @inlinable
  @inline(__always)
  public init(_ values: repeat each T) {
    self.rawValue = (repeat each values)
  }

  @inlinable
  @inline(__always)
  public init(rawValue: (repeat each T)) {
    self.rawValue = (repeat each rawValue)
  }
}

// Read the components here; conversion to an application type is independent.
extension IOPack: IOPackProtocol {}

extension IOPack: Group, RowGroup where repeat each T: Component {
  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    try readComponents(row: false)
  }

  @inlinable
  public static func readRow() throws -> (value: Self, separator: UInt8?) {
    try readComponents(row: true)
  }

  @inlinable
  static func readComponents(row: Bool) throws -> (value: Self, separator: UInt8?) {
    var separator: UInt8?
    var remaining = 0
    for _ in repeat (each T).self { remaining += 1 }
    func next<U: Component>(_: U.Type) throws -> U {
      remaining -= 1
      let item = try U.read()
      separator = item.separator
      if remaining > 0 {
        if row {
          while !isNilOrAsciiNewLine(separator), isASCIIWhitespace(separator!) {
            separator = __getchar_unlocked()
          }
          precondition(!isNilOrAsciiNewLine(separator),
            "the line ended before the group was complete")
        }
        _ = __ungetc(separator)
      }
      return item.value
    }
    return (Self(rawValue: (repeat try next((each T).self))), separator)
  }
}

public protocol IOPackConversion {
  associatedtype Input: IOPackProtocol
  static func ioConvert(_ input: Input) -> Self
}

extension IOPackConversion where Self: Group, Input: Group {
  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    let item = try Input.read()
    return (ioConvert(item.value), item.separator)
  }
}

extension IOPackConversion where Self: RowGroup, Input: RowGroup {
  @inlinable
  public static func readRow() throws -> (value: Self, separator: UInt8?) {
    let item = try Input.readRow()
    return (ioConvert(item.value), item.separator)
  }
}
