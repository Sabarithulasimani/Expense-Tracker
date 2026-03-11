module Main where
import Types
import Logic
import System.Environment (getArgs)
import Text.Read (readMaybe)
main :: IO ()
main = do
    args <- getArgs
    input <- getContents
    let expenses = case readMaybe input :: Maybe [Expense] of
                     Just exps -> exps
                     Nothing   -> []
    case args of
        ["all"] -> print expenses
        ["total"] -> print (totalExpense expenses)
        ["sortAmount"] -> print (sortByAmount expenses)
        ["sortAmountDesc"] -> print (sortByAmountDesc expenses)
        ["sortDate"] -> print (sortByDate expenses)
        ["sortDateDesc"] -> print (sortByDateDesc expenses)
        ["sortCategory"] -> print (sortByCategory expenses)
        ["sortCategoryDesc"] -> print (sortByCategoryDesc expenses)
        ["add", eid, t, amt, cat, y, m, d, tagsStr, favStr, notesStr, pmStr] -> do
            let newExp = Expense (read eid) t (read amt) (read cat) (Date (read y) (read m) (read d)) (read tagsStr) (read favStr) notesStr pmStr
            let updated = addExpense newExp expenses
            print updated
        ["delete", eid] -> do
            let updated = deleteExpense (read eid) expenses
            print updated
        ["nextId"] -> do
            let nid = if null expenses then 1 else maximum (map expenseId expenses) + 1
            print nid
        _ -> putStrLn "[]"
