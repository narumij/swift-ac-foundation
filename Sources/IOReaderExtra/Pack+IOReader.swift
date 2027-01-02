import IOReader
import Pack

@available(macOS 14.0.0, *)
extension Pack: IOPackConversion, IOConversion, Group, RowGroup where repeat each T: Component {
  public typealias Input = IOPack<repeat each T>

  @inlinable
  public static func ioConvert(_ input: Input) -> Self {
    Self(rawValue: (repeat each input.rawValue))
  }
}

extension Pack2: IOPackConversion, IOConversion, Group, RowGroup where T: Component, U: Component {
  public typealias Input = IOPack<T, U>

  @inlinable
  public static func ioConvert(_ input: Input) -> Self {
    Self(rawValue: input.rawValue)
  }
}

extension Pack3: IOPackConversion, IOConversion, Group, RowGroup where T: Component, U: Component, V: Component {
  public typealias Input = IOPack<T, U, V>

  @inlinable
  public static func ioConvert(_ input: Input) -> Self {
    Self(rawValue: input.rawValue)
  }
}

extension Pack4: IOPackConversion, IOConversion, Group, RowGroup where T: Component, U: Component, V: Component, W: Component {
  public typealias Input = IOPack<T, U, V, W>

  @inlinable
  public static func ioConvert(_ input: Input) -> Self {
    Self(rawValue: input.rawValue)
  }
}
