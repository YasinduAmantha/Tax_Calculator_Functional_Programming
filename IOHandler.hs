-- IOHandler.hs
module IOHandler
  ( interactiveLoop
  , promptForAmounts
  ) where

import DataTypes
import Processing
import Utils

import Control.Monad (when)
import System.IO (hFlush, stdout)

-- Prompt the user to enter comma-separated amounts for incomes or expenses,
-- returns the parsed [Double]. This handles retries on parse error.
promptForAmounts :: String -> IO [Double]
promptForAmounts prompt = do
  putStrLn prompt
  putStrLn "(Enter values separated by commas, or leave empty for none. e.g. 1200.50, 450.00)"
  putStr "> "
  hFlush stdout
  line <- getLine
  case readPositiveDoublesFromLine line of
    Left err -> do
      putStrLn $ "Error: " ++ err
      putStrLn "Please try again."
      promptForAmounts prompt
    Right xs -> return xs

-- Print the TaxReport in a nice readable manner
printTaxReport :: TaxReport -> IO ()
printTaxReport r = do
  putStrLn "\n---- TAX REPORT ----"
  putStrLn $ "Total Income:        " ++ formatMoney (totalIncome r)
  putStrLn $ "Total Expenses:      " ++ formatMoney (totalExpenses r)
  putStrLn $ "Profit (before tax): " ++ formatMoney (profitBeforeTax r)
  putStrLn $ "VAT (on income):     " ++ formatMoney (vatAmount r)
  putStrLn $ "Profit Tax:          " ++ formatMoney (profitTaxAmount r)
  putStrLn $ "Total Tax:           " ++ formatMoney (totalTax r)
  putStrLn $ "Net Profit (after tax): " ++ formatMoney (netProfitAfterTax r)
  putStrLn "---------------------\n"

-- Interactive loop: asks for incomes and expenses, runs calculation using provided TaxConfig,
-- prints the report, and offers to repeat.
interactiveLoop :: TaxConfig -> IO ()
interactiveLoop config = do
  putStrLn "\n=== Grocery Shop Tax Calculator ==="
  incomes <- promptForAmounts "Enter income amounts (sales):"
  expenses <- promptForAmounts "Enter expense amounts (purchases, rent, salaries, utilities, ...):"
  let report = generateTaxReport config incomes expenses
  printTaxReport report
  putStrLn "Would you like to run another simulation? (y/n)"
  putStr "> "
  hFlush stdout
  resp <- getLine
  when (not (null resp) && (head resp `elem` "yY")) (interactiveLoop config)
  putStrLn "Exiting. Thank you!"
