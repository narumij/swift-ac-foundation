public enum IOReaderError: Swift.Error, Equatable {

  case unexpectedNil
  case unexpectedSpace
  case expectedNewline
  case unexpectedEOF
  case unexpectedEmpty
  case invalidInteger
  case integerOutOfRange
  case invalidFloatingPoint
  case floatingPointOutOfRange
  case elementCountMismatch(expected: Int, actual: Int)
}

extension IOReaderError: CustomStringConvertible {

  @inlinable
  public var description: String {
    switch self {
    case .unexpectedNil: "the input could not be converted to the requested type"
    case .unexpectedSpace: "found a space or line end where a value was expected"
    case .expectedNewline: "expected a line ending or end of input"
    case .unexpectedEOF: "input ended before a value was read"
    case .unexpectedEmpty: "found an empty value"
    case .invalidInteger: "the input is not an integer"
    case .integerOutOfRange: "the integer is out of range"
    case .invalidFloatingPoint: "the input is not a number"
    case .floatingPointOutOfRange: "the number is out of range"
    case .elementCountMismatch(let expected, let actual):
      "expected \(expected) values, but read \(actual)"
    }
  }
}
