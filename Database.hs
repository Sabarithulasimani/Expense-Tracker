module Database where
import Types
import System.Directory
fileName :: String
fileName = "expenses.db"
saveDB :: [Expense] -> IO ()
saveDB expenses = writeFile fileName (show expenses)
loadDB :: IO [Expense]
loadDB = do
    exists <- doesFileExist fileName
    if not exists
        then return []
        else do
            content <- readFile fileName
            return (read content)
