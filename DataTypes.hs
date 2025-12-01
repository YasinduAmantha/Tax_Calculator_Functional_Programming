-- DataTypes.hs
module DataTypes
  ( Amount
  , IncomeSource(..)
  , ExpenseItem(..)
  , TaxSlab(..)
  , TaxConfig(..)
  , TaxReport(..)
  ) where

-- Use a simple alias for money amounts
type Amount = Double

-- Represent an income entry (category + amount)
data IncomeSource = IncomeSource
  { incLabel :: String
  , incAmount :: Amount
  } deriving (Show, Eq)

-- Represent an expense entry (category + amount)
data ExpenseItem = ExpenseItem
  { expLabel :: String
  , expAmount :: Amount
  } deriving (Show, Eq)

-- A marginal tax slab: upTo is inclusive upper limit for the slab; rate is fractional (e.g., 0.05)
-- If upTo is Nothing, that slab is unbounded above (the final slab).
data TaxSlab = TaxSlab
  { upTo :: Maybe Amount
  , rate :: Double
  } deriving (Show, Eq)

-- Tax configuration that contains VAT rate and profit-tax slabs
data TaxConfig = TaxConfig
  { vatRate :: Double       -- e.g., 0.08 for 8%
  , profitSlabs :: [TaxSlab] -- ordered ascending by upTo
  } deriving (Show, Eq)

-- Resulting tax report after calculations
data TaxReport = TaxReport
  { totalIncome :: Amount
  , totalExpenses :: Amount
  , profitBeforeTax :: Amount
  , vatAmount :: Amount
  , profitTaxAmount :: Amount
  , totalTax :: Amount
  , netProfitAfterTax :: Amount
  } deriving (Show, Eq)
