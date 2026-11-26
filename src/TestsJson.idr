module TestsJson

import JSON.Derive

%language ElabReflection
%default total

public export
record TestData where
  constructor MkTestData
  test_id: Nat
  code: String

%runElab derive "TestData" [ToJSON]

public export
record Tests where
  constructor MkTests
  tests: List TestData

export
ToJSON Tests where
    toJSON t = object [ jpair "tests" t.tests ]
