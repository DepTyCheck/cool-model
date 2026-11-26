module Cool.Pretty.Class

import Text.PrettyPrint.Bernardy
import Data.Fin

import Cool.Types.Class
import Cool.Types.ClassPrintable
import Cool.Gen.ClassPrintable

%default total

toDoc: {opts: _} -> Class -> Doc opts
toDoc (MkClass name isMain derive) =
  vsep
  [ text "class " <+> text name <+> deriveText derive <+> text " {"
  , bodyText isMain
  ]
  where
    deriveText: Maybe String -> Doc opts
    deriveText Nothing = empty
    deriveText (Just d) = text " inherits " <+> text d

    mainBody: Doc opts
    mainBody = vsep
      [ "main(): Object {"
      , indent 2 "new IO.out_string(\"Hello, World!\\n\")"
      , "};"
      ]

    bodyText: Bool -> Doc opts
    bodyText False = text "};"
    bodyText True = vsep
      [ indent 2 mainBody
      , text "};"
      ]


toDocAll: {opts: _} -> List Class -> Doc opts
toDocAll [] = empty
toDocAll (x :: Nil) = toDoc x
toDocAll (x :: xs) = vsep
  [ toDoc x
  , empty
  , toDocAll xs
  ]

export
toString: {n: Nat} ->  ClassesWithMain n -> String
toString = render (Opts 80) .  toDocAll . toPrintable {n=n}
