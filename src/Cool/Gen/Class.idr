module Cool.Gen.Class

import Data.Fin
import Deriving.DepTyCheck.Gen

import public Cool.Types.Class

%default total

public export
data SomeClasses: Nat -> Type where
  MkSome: (x: Fin (S n)) -> ClassesWithMain (finToNat x) -> SomeClasses n

export
genSomeClasses: Fuel -> (max: Nat) -> Gen0 (SomeClasses max)
genSomeClasses = deriveGen

export
genNClasses: Fuel -> (n: Nat) -> Gen0 (ClassesWithMain n)
genNClasses = deriveGen
