import IOBase

// MARK: -

extension Character: WordCharacter {

  @inlinable
  public static func read() throws -> (value: [Character], separator: UInt8?) {
    try _atoc.instance.read()
  }
}

// MARK: -

extension Character {

  @inlinable
  public static var stdin: Self {
    try! _atoc.read(count: 1).first!
  }

  @inlinable
  public static func read() throws -> (value: Character, separator: UInt8?) {
    (try _atoc.read(count: 1).first!, __getchar_unlocked())
  }

  @inlinable
  public static func readLine() -> [Character] {
    try! withUnsafeReadLineBytes(strippingNewline: true) { $0.map { Character(UnicodeScalar($0)) } }
  }

  @inlinable
  public static func read(count: Int) -> [Character] {
    try! _atoc.read(count: count)
  }
  
  @inlinable
  public static func readLine(columns: Int) -> [Character] {
    try! _atoc.readLine(columns: columns)
  }
}

extension Character: Component {}
extension Character: LineCharacter {}
