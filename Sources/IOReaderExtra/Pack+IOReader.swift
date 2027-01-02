import IOReader
import Pack

@available(macOS 14.0.0, *)
extension Pack: IOConversion, Group, RowGroup where repeat each T: Component {
  @inlinable
  public static func convert(_ input: RawValue) -> Self {
    Self(rawValue: (repeat each input))
  }
}

extension Pack2: IOConversion, Group, RowGroup where T: Component, U: Component {
  @inlinable
  public static func convert(_ input: RawValue) -> Self {
    Self(rawValue: input)
  }
}

extension Pack3: IOConversion, Group, RowGroup where T: Component, U: Component, V: Component {
  @inlinable
  public static func convert(_ input: RawValue) -> Self {
    Self(rawValue: input)
  }
}

extension Pack4: IOConversion, Group, RowGroup where T: Component, U: Component, V: Component, W: Component {
  @inlinable
  public static func convert(_ input: RawValue) -> Self {
    Self(rawValue: input)
  }
}
