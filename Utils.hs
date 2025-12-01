-- Utils.hs
module Utils
  ( parseCommaDoubles
  , readPositiveDoublesFromLine
  , formatMoney
  ) where

import Text.Read (readMaybe)
import Data.List (intercalate)

-- Parse comma-separated Double values from a string.
-- Accepts things like: "100.50, 200,300" or "100"
-- Returns Either an error message or the list of parsed Doubles.
parseCommaDoubles :: String -> Either String [Double]
parseCommaDoubles raw =
  let parts = splitCommas raw
      trim s = f (f s)
        where f = reverse . dropWhile (== ' ')
      parsed = map (\s -> readMaybe (trim s) :: Maybe Double) parts
  in if null parts || all (== "") parts
       then Right []
       else if any (== Nothing) parsed
         then Left $ "Unable to parse numbers from input: " ++ raw
         else Right $ map (\(Just x) -> x) parsed

-- Split a string by commas
splitCommas :: String -> [String]
splitCommas = splitBy ','
  where
    splitBy :: Char -> String -> [String]
    splitBy _ "" = []
    splitBy delim s =
      let (h, rest) = span (/= delim) s
          next = case rest of
                   [] -> []
                   (_:t) -> splitBy delim t
      in h : next

-- Read a line of comma-separated positive doubles; returns Either error or list of non-negative doubles.
readPositiveDoublesFromLine :: String -> Either String [Double]
readPositiveDoublesFromLine line =
  case parseCommaDoubles line of
    Left err -> Left err
    Right xs ->
      if any (< 0) xs
        then Left "Negative amounts are not allowed. Please enter non-negative numbers."
        else Right xs

-- Format money amounts to two decimal places
formatMoney :: Double -> String
formatMoney amt = show (fromInteger (round (amt * 100)) / 100.0)
