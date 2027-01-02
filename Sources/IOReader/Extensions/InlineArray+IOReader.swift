import IOBase

@available(macOS 26.0, *)
extension InlineArray: IOFixedArrayConversion, Group, RowGroup where Element: Component {

  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    var separator: UInt8?
    let value = try Self { index in
      let item = try Element.read()
      separator = item.separator
      if index + 1 < count {
        _ = __ungetc(separator)
      }
      return item.value
    }
    return (value, separator)
  }

  @inlinable
  public static func readRow() throws -> (value: Self, separator: UInt8?) {
    var separator: UInt8?
    let value = try Self { index in
      let item = try Element.read()
      separator = item.separator
      if index + 1 < count {
        while !isNilOrAsciiNewLine(separator), isASCIIWhitespace(separator!) {
          separator = __getchar_unlocked()
        }
        precondition(!isNilOrAsciiNewLine(separator),
          "the line ended before the group was complete")
        _ = __ungetc(separator)
      }
      return item.value
    }
    return (value, separator)
  }

  @inlinable
  public static var columns: Int { count }

  @inlinable
  public static func read(_ elements: ColumnsIterator<Element>) -> Self {
    var elements = elements
    return Self { _ in elements.next()! }
  }
}
