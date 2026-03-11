module Functions where
import Expense
import System.IO
import System.Directory
import Text.Read (readMaybe)
import Data.Maybe (catMaybes)
fileName :: String
fileName = "expenses.txt"
toCSV :: Expense -> String
toCSV (Expense n a c d) =
    n ++ "," ++ show a ++ "," ++ c ++ "," ++ d
fromCSV :: String -> Maybe Expense
fromCSV line =
    case wordsWhen (== ',') line of
        [n,a,c,d] ->
            case readMaybe a of
                Just amt -> Just (Expense n amt c d)
                Nothing -> Nothing
        _ -> Nothing
wordsWhen :: (Char -> Bool) -> String -> [String]
wordsWhen p s =
    case dropWhile p s of
        "" -> []
        s' -> w : wordsWhen p s''
              where (w, s'') = break p s'
loadExpenses :: IO [Expense]
loadExpenses = do
    exists <- doesFileExist fileName
    if not exists
        then return []
        else do
            content <- readFile fileName
            return (catMaybes (map fromCSV (lines content)))
saveExpenses :: [Expense] -> IO ()
saveExpenses expenses =
    writeFile fileName (unlines (map toCSV expenses))
getSafeFloat :: IO Float
getSafeFloat = do
    input <- getLine
    case readMaybe input of
        Just val -> return val
        Nothing -> do
            putStrLn "Invalid number. Try again:"
            getSafeFloat
addExpense :: [Expense] -> IO [Expense]
addExpense expenses = do
    putStrLn "Enter expense name:"
    n <- getLine
    putStrLn "Enter amount:"
    amt <- getSafeFloat
    putStrLn "Enter category:"
    c <- getLine
    putStrLn "Enter month (YYYY-MM):"
    d <- getLine
    let newExpense = Expense n amt c d
    let updated = expenses ++ [newExpense]
    saveExpenses updated
    putStrLn "Expense added successfully!"
    return updated
viewExpenses :: [Expense] -> IO ()
viewExpenses = mapM_ print
deleteExpense :: [Expense] -> String -> [Expense]
deleteExpense expenses keyword =
    filter (\(Expense n _ _ _) -> n /= keyword) expenses
filterByCategory :: [Expense] -> String -> [Expense]
filterByCategory expenses cat =
    filter (\(Expense _ _ c _) -> c == cat) expenses
monthlySummary :: [Expense] -> String -> Float
monthlySummary expenses month =
    foldl (\acc (Expense _ amt _ d) ->
        if d == month then acc + amt else acc) 0 expenses
totalExpense :: [Expense] -> Float
totalExpense =
    foldl (\acc (Expense _ amt _ _) -> acc + amt) 0
