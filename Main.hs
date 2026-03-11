module Main where
import Types
import Logic
import Database
import Text.Read (readMaybe)
main :: IO ()
main = do
    putStrLn "Loading database..."
    expenses <- loadDB
    menu expenses
menu :: [Expense] -> IO ()
menu expenses = do
    putStrLn "\n=== Professional Expense Manager ==="
    putStrLn "1. Add Expense"
    putStrLn "2. View Expenses"
    putStrLn "3. Delete by ID"
    putStrLn "4. Total Expense"
    putStrLn "5. Sort by Amount"
    putStrLn "6. Sort by Date"
    putStrLn "7. Exit"
    choice <- getLine
    case choice of
        "1" -> do
            newExp <- inputExpense (nextId expenses)
            let updated = addExpense newExp expenses
            saveDB updated
            menu updated
        "2" -> do
            mapM_ print expenses
            menu expenses
        "3" -> do
            putStrLn "Enter ID:"
            idStr <- getLine
            case readMaybe idStr of
                Just eid -> do
                    let updated = deleteExpense eid expenses
                    saveDB updated
                    menu updated
                Nothing -> do
                    putStrLn "Invalid ID!"
                    menu expenses
        "4" -> do
            print (totalExpense expenses)
            menu expenses
        "5" -> do
            mapM_ print (sortByAmount expenses)
            menu expenses
        "6" -> do
            mapM_ print (sortByDate expenses)
            menu expenses
        "7" -> putStrLn "Goodbye!"
        _ -> menu expenses
nextId :: [Expense] -> Int
nextId [] = 1
nextId xs = maximum (map expenseId xs) + 1
inputExpense :: Int -> IO Expense
inputExpense eid = do
    putStrLn "Title:"
    t <- getLine
    putStrLn "Amount:"
    amtStr <- getLine
    let amt = maybe 0 id (readMaybe amtStr)
    putStrLn "Category (Food, Transport, Entertainment, Bills, Other):"
    catStr <- getLine
    let cat = maybe Other id (readMaybe catStr)
    putStrLn "Year:"
    y <- readLn
    putStrLn "Month:"
    m <- readLn
    putStrLn "Day:"
    d <- readLn
    return (Expense eid t amt cat (Date y m d))
