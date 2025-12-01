-- Main.hs
module Main where

import DataTypes
import IOHandler

-- Example tax configuration:
-- VAT = 8% on total income.
-- Profit tax uses marginal slabs:
--   0 - 50,000     : 5%
--   50,000.01 - 150,000 : 10%
--   > 150,000      : 15%
defaultTaxConfig :: TaxConfig
defaultTaxConfig = TaxConfig
  { vatRate = 0.08
  , profitSlabs =
      [ TaxSlab (Just 50000) 0.05
      , TaxSlab (Just 150000) 0.10
      , TaxSlab Nothing 0.15
      ]
  }

main :: IO ()
main = do
  putStrLn "Grocery Shop Tax Calculator (Haskell FP)"
  putStrLn "Using default tax settings: VAT 8%, progressive profit tax (5%,10%,15%)."
  interactiveLoop defaultTaxConfig
