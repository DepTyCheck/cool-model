module Cool.Gen.ClassPrintable

import Data.Fin
import Control.Monad.Reader
import Control.Monad.Identity

import Cool.Types.Class
import Cool.Types.ClassPrintable

%default total

record Env where
  constructor MkEnv
  mainIndex: Nat

isMain: (n: Nat) -> Reader Env Bool
isMain n = do
  idx <- asks mainIndex
  pure $ idx == n

name: (n: Nat) -> Reader Env String
name n = do
  main <- isMain n
  if main
    then pure "Main"
    else pure $ "T" ++ show n

toPrintableDerive: (n: Nat) -> Derive n -> Reader Env Class
toPrintableDerive n d = MkClass <$> name n <*> isMain n <*> derive d
  where
    derive: Derive k -> Reader Env (Maybe String)
    derive NoDerive = pure Nothing
    derive (BuildinDerive IODerive) = pure $ Just "IO"
    derive (BuildinDerive ObjectDerive) = pure $ Just "Object"
    derive (UserDerive x) = Just <$> name (finToNat x)

toPrintableClasses: (n: Nat) -> Classes n -> Reader Env (List Class)
toPrintableClasses _ NoClass = pure []
toPrintableClasses (S n) (Class d xs) = (::) <$> toPrintableDerive n d <*> toPrintableClasses n xs

export
toPrintable: {n: Nat} -> ClassesWithMain n -> List Class
toPrintable {n} (MkClassesWithMain mainIndex classes) = runReader (MkEnv $ finToNat mainIndex) $ do
  classes <- toPrintableClasses n classes
  pure $ reverse classes
