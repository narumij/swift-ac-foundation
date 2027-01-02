import IOBase

public protocol IOConversion {
  associatedtype Input
  static func convert(_ input: Input) -> Self
}

extension IOConversion where Self: Numeric {
  @inlinable
  public static func read<each T: Component>() throws -> (value: Self, separator: UInt8?)
  where Input == (repeat each T) {
    try readComponents(row: true)
  }
}

extension IOConversion where Self: Group {
  @inlinable
  public static func read<each T: Component>() throws -> (value: Self, separator: UInt8?)
  where Input == (repeat each T) {
    try readComponents(row: false)
  }
}

extension IOConversion where Self: RowGroup {
  @inlinable
  public static func readRow<each T: Component>() throws -> (value: Self, separator: UInt8?)
  where Input == (repeat each T) {
    try readComponents(row: true)
  }
}

extension IOConversion {
  @inlinable
  static func readComponents<each T: Component>(row: Bool) throws -> (value: Self, separator: UInt8?)
  where Input == (repeat each T) {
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
    return (convert((repeat try next((each T).self))), separator)
  }
}
