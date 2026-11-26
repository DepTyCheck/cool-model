module Main

import System.Random.Pure.StdGen
import System.File
import JSON.Derive
import Data.String
import Data.List

import Deriving.DepTyCheck.Gen

import TestsJson
import Cool.Gen.Class
import Cool.Pretty.Class

%language ElabReflection
%default total

writeToFile: Tests -> IO ()
writeToFile toPrint = do
  let jsonStr = encode toPrint
  Right () <- writeFile "test_file.json" jsonStr
    | Left err => putStrLn $ "Error: " ++ show err
  pure ()

writeToScreen: Tests -> IO ()
writeToScreen toPrint = do
  Prelude.for_ (tests toPrint) $ \i => do
    putStrLn $ "========== " ++ show (test_id i) ++ " =========="
    putStr $ code i

main : IO ()
main = do
  result <- Prelude.for (the (List Nat) [1 .. 10000]) $ \i => do
    Just (MkSome n cl) <- pick (genSomeClasses (limit 5) 20)
      | Nothing => pure Nothing
    let str = toString cl
    pure $ Just $ MkTestData i str

  let toPrint = MkTests $ mapMaybe id result
  -- writeToScreen toPrint
  writeToFile toPrint
