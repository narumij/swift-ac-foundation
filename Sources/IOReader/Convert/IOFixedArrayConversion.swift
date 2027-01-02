import IOBase

public protocol IOFixedArrayConversion {
  associatedtype Element: Component
  static var columns: Int { get }
  static func read(_ next: () throws -> Element) rethrows -> Self
}

extension IOFixedArrayConversion where Self: Group {
  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    try readComponents(row: false)
  }
}

extension IOFixedArrayConversion where Self: RowGroup {
  @inlinable
  public static func readRow() throws -> (value: Self, separator: UInt8?) {
    try readComponents(row: true)
  }
}

extension IOFixedArrayConversion {
  @inlinable
  static func readComponents(row: Bool) throws -> (value: Self, separator: UInt8?) {
    var remaining = columns
    var separator: UInt8?
    let value = try read {
      let item = try Element.read()
      separator = item.separator
      remaining -= 1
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
    return (value, separator)
  }
}
