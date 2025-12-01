-- Processing.hs
module Processing
  ( sumAmounts
  , calcProfit
  , calcVAT
  , calcProfitTax
  , generateTaxReport
  ) where

import DataTypes

-- Sum a list of amounts (pure)
sumAmounts :: [Amount] -> Amount
sumAmounts = foldr (+) 0.0

-- Profit = total income - total expenses
calcProfit :: Amount -> Amount -> Amount
calcProfit = (-)

-- VAT applied on total income (not on profit here)
-- vatRate is fractional: 0.08 = 8%
calcVAT :: Double -> Amount -> Amount
calcVAT vatRate totalIncome = vatRate * totalIncome

-- Calculate profit tax using marginal slabs (progressive taxation).
-- slabs must be ordered ascending by upTo. For slabs where upTo == Nothing, it's the final slab (unbounded).
-- Example slab list:
--   [TaxSlab (Just 50000) 0.05, TaxSlab (Just 150000) 0.10, TaxSlab Nothing 0.15]
calcProfitTax :: [TaxSlab] -> Amount -> Amount
calcProfitTax slabs profit
  | profit <= 0 = 0
  | otherwise = go slabs 0 profit
  where
    -- go through slabs accumulating taxed parts; prevTop is bottom boundary for current slab
    go :: [TaxSlab] -> Amount -> Amount -> Amount
    go [] _ _ = 0
    go (TaxSlab upToM r : rest) prevTop remainingProfit =
      case upToM of
        Just upToVal ->
          let taxableInThisSlab = max 0 (min remainingProfit (upToVal - prevTop))
              taxHere = taxableInThisSlab * r
          in taxHere + if remainingProfit > (upToVal - prevTop)
                       then go rest upToVal (remainingProfit - (upToVal - prevTop))
                       else 0
        Nothing -> -- final unbounded slab
          remainingProfit * r

-- Generate the full tax report using the TaxConfig
generateTaxReport :: TaxConfig -> [Amount] -> [Amount] -> TaxReport
generateTaxReport (TaxConfig vatR slabs) incomes expenses =
  let ti = sumAmounts incomes
      te = sumAmounts expenses
      profit = calcProfit ti te
      vat = calcVAT vatR ti
      profitTax = if profit > 0 then calcProfitTax slabs profit else 0
      totalTax = vat + profitTax
      netProfit = profit - totalTax
  in TaxReport
       { totalIncome = ti
       , totalExpenses = te
       , profitBeforeTax = profit
       , vatAmount = vat
       , profitTaxAmount = profitTax
       , totalTax = totalTax
       , netProfitAfterTax = netProfit
       }
