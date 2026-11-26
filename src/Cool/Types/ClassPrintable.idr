module Cool.Types.ClassPrintable

%default total

public export
record Class where
  constructor MkClass
  name: String
  isMain: Bool
  derive: Maybe String
