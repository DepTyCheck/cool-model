module Cool.Types.Class

import Data.Fin

%default total

public export
data BuildinDeriveType: Type where
  IODerive: BuildinDeriveType
  ObjectDerive: BuildinDeriveType

public export
data Derive: Nat -> Type where
  NoDerive: Derive n
  BuildinDerive: BuildinDeriveType -> Derive n
  UserDerive: Fin n -> Derive n

public export
data Classes: Nat -> Type where
  NoClass: Classes 0
  Class: Derive n -> Classes n -> Classes (S n)

public export
data ClassesWithMain: Nat -> Type where
  MkClassesWithMain: Fin n -> Classes n -> ClassesWithMain n
