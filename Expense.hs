module Expense (Expense(..)) where
data Expense = Expense
    { name :: String
    , amount :: Float
    , category :: String
    , date :: String
    } deriving (Read)
instance Show Expense where
    show (Expense n a c d) =
        n ++ "," ++ show a ++ "," ++ c ++ "," ++ d
