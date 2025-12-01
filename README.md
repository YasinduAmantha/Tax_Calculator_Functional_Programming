# Grocery Shop Tax Calculator (Functional Programming Project in Haskell)

## 📌 Project Overview
This project is a functional programming mini-project implemented entirely in **Haskell**.  
It simulates a **tax estimation system for grocery shops**, allowing shop owners to:

- Enter **income** values (e.g., daily sales)
- Enter **expense** values (e.g., stock purchases, rent, salaries)
- Automatically compute:
  - **Profit**
  - **VAT based on income**
  - **Profit-based tax** using progressive tax slabs
  - **Total tax payable**
  - **Net profit after tax**

The project demonstrates **pure functional design**, immutability, recursion, higher-order functions, and strong type safety through user-defined ADTs.

---

## 📁 Project Structure

```
├── Main.hs
├── DataTypes.hs
├── Processing.hs
├── IOHandler.hs
└── Utils.hs
```

### **Main.hs**
- Entry point of the program.
- Initializes tax configuration.
- Calls the interactive program loop.

### **DataTypes.hs**
- Defines custom types:
  - `IncomeSource`, `ExpenseItem`
  - `TaxSlab`, `TaxConfig`, `TaxReport`
- Ensures type-safety and clean data modeling.

### **Processing.hs**
- Pure functions for:
  - Summing amounts  
  - Profit calculation  
  - VAT calculation  
  - Profit tax calculation with marginal slabs  
  - Generating the final tax report  

### **IOHandler.hs**
- Handles user input/output.
- Provides the main interactive simulation loop.

### **Utils.hs**
- Helper functions:
  - Parsing comma-separated numeric values
  - Money formatting

---

## 🚀 Running the Program

### **Using GHCi**
```
ghci Main.hs
main
```

### **Compiling**
```
ghc Main.hs -o taxcalc
./taxcalc            # Linux/Mac
taxcalc.exe          # Windows
```

---

## 📊 Sample Input
```
Enter income amounts (sales):
> 120000, 45000, 30000

Enter expense amounts:
> 50000, 20000, 8000
```

### Sample Output (formatted):
```
---- TAX REPORT ----
Total Income:            195000.0
Total Expenses:          78000.0
Profit (before tax):     117000.0
VAT (on income):         15600.0
Profit Tax:              8900.0
Total Tax:               24500.0
Net Profit (after tax):  92500.0
---------------------
```

---

## 🧠 Functional Programming Concepts Used

### ✔ Pure Functions
All calculations (profit, taxes) are pure and deterministic.

### ✔ Immutability
All data structures are immutable, ensuring predictable behavior.

### ✔ Higher-Order Functions
`map`, `foldr`, recursion used to process lists.

### ✔ Algebraic Data Types (ADTs)
Custom types like `TaxSlab`, `TaxReport` enforce correctness.

### ✔ Modular Design
Clear separation:
- **IO** in `IOHandler.hs`
- **Pure Logic** in `Processing.hs`

### ✔ Recursion
Used in the marginal tax calculation across slabs.

---

## 🔮 Possible Extensions
- Import income/expense data from CSV
- Export report as PDF or JSON
- Support multiple tax regimes
- Add categories for items
- Graphical interface for reports

---

## 👥 Group Members
- *Add your group members here*

---

## 📝 License
This project is for academic/educational use.
