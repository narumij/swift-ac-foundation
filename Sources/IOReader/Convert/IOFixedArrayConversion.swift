import IOBase

public protocol IOFixedArrayConversion {
  associatedtype Element: Component
  static var columns: Int { get }
  static func read(_ next: () throws -> Element) rethrows -> Self
}

extension IOFixedArrayConversion where Self: Numeric {
  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    try _readFixedComponents(count: columns, between: _numericNonNewLine, build: Self.read)
  }
}

extension IOFixedArrayConversion where Self: Group {
  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    try _readFixedComponents(count: columns, between: _uncheckedSeparator, build: Self.read)
  }
}

extension IOFixedArrayConversion where Self: RowGroup {
  @inlinable
  public static func readRow() throws -> (value: Self, separator: UInt8?) {
    try _readFixedComponents(count: columns, between: _nonNewLine, build: Self.read)
  }
}

@inlinable
func _readFixedComponents<Element: Component, Value>(
  count: Int,
  between: @escaping (inout ReaderItem<Element>) -> Void,
  build: (() throws -> Element) throws -> Value
) throws -> (value: Value, separator: UInt8?) {
  var remaining = count
  var separator: UInt8?
  let value = try build {
    var item = try Element.read()
    remaining -= 1
    if remaining > 0 {
      between(&item)
      _ = __ungetc(item.separator)
    }
    separator = item.separator
    return item.value
  }
  return (value, separator)
}

@inlinable
func _uncheckedSeparator<Value>(_ result: inout ReaderItem<Value>) {}

@inlinable
func _nonNewLine<Value>(_ result: inout ReaderItem<Value>) {
  while !isNilOrAsciiNewLine(result.separator), isASCIIWhitespace(result.separator!) {
    result.separator = __getchar_unlocked()
  }
  precondition(!isNilOrAsciiNewLine(result.separator),
    "the line ended before the group was complete")
}

// (codex sol) Preserve the existing Numeric component-boundary check until its line policy is decided.
@inlinable
func _numericNonNewLine<Value>(_ result: inout ReaderItem<Value>) {
  precondition(!isNilOrAsciiNewLine(result.separator),
    "the line ended before the group was complete: read \(result.value), next \(describeByte(result.separator))")
}
