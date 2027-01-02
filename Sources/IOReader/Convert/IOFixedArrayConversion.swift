import IOBase

public protocol IOFixedArrayConversion {
  associatedtype Element: Component
  static var columns: Int { get }
  static func read(_ next: () throws -> Element) rethrows -> Self
}

extension IOFixedArrayConversion where Self: Numeric {
  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    try _readFixedComponents(
      count: columns,
      separatorPolicy: _rowComponent,
      build: Self.read)
  }
}

extension IOFixedArrayConversion where Self: Group {
  @inlinable
  public static func read() throws -> (value: Self, separator: UInt8?) {
    try _readFixedComponents(
      count: columns,
      separatorPolicy: _group,
      build: Self.read)
  }
}

extension IOFixedArrayConversion where Self: RowGroup {
  @inlinable
  public static func readRow() throws -> (value: Self, separator: UInt8?) {
    try _readFixedComponents(
      count: columns,
      separatorPolicy: _rowGroup,
      build: Self.read)
  }
}

@inlinable
func _readFixedComponents<Element: Component, Value>(
  count: Int,
  separatorPolicy: @escaping (inout ReaderItem<Element>) -> Void,
  build: (() throws -> Element) throws -> Value
) throws -> (value: Value, separator: UInt8?) {
  var remaining = count
  var separator: UInt8?
  let value = try build {
    var item = try Element.read()
    remaining -= 1
    if remaining > 0 {
      separatorPolicy(&item)
      _ = __ungetc(item.separator)
    }
    separator = item.separator
    return item.value
  }
  return (value, separator)
}

@inlinable
func _group<Value>(_ result: inout ReaderItem<Value>) {}

@inlinable
func _rowComponent<Value>(_ item: inout ReaderItem<Value>) {
  _nonNewLine(&item)
}

@inlinable
func _rowGroup<Value>(_ item: inout ReaderItem<Value>) {
  _nonNewLine(&item)
}

@inlinable
func _nonNewLine<Value>(_ result: inout ReaderItem<Value>) {
  while !isNilOrAsciiNewLine(result.separator), isASCIIWhitespace(result.separator!) {
    result.separator = __getchar_unlocked()
  }
  precondition(!isNilOrAsciiNewLine(result.separator),
    "the line ended before the group was complete")
}
