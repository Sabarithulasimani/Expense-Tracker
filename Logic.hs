module Logic where
import Types
import Data.List (sortOn)
addExpense :: Expense -> [Expense] -> [Expense]
addExpense exp expenses = expenses ++ [exp]
deleteExpense :: Int -> [Expense] -> [Expense]
deleteExpense eid =
    filter (\e -> expenseId e /= eid)
totalExpense :: [Expense] -> Double
totalExpense =
    foldr (\e acc -> amount e + acc) 0
sortByAmount :: [Expense] -> [Expense]
sortByAmount = sortOn amount
sortByAmountDesc :: [Expense] -> [Expense]
sortByAmountDesc = reverse . sortByAmount
sortByDate :: [Expense] -> [Expense]
sortByDate = sortOn date
sortByDateDesc :: [Expense] -> [Expense]
sortByDateDesc = reverse . sortByDate
sortByCategory :: [Expense] -> [Expense]
sortByCategory = sortOn (show . category)
sortByCategoryDesc :: [Expense] -> [Expense]
sortByCategoryDesc = reverse . sortByCategory
