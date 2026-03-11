module Types where
data Category =
      Food
    | Transport
    | Entertainment
    | Bills
    | Shopping
    | Health
    | Education
    | Travel
    | Investment
    | Subscription
    | Other
    deriving (Show, Read, Eq, Ord)
data Date = Date
    { year  :: Int
    , month :: Int
    , day   :: Int
    } deriving (Show, Read, Eq, Ord)
data Expense = Expense
    { expenseId :: Int
    , title     :: String
    , amount    :: Double
    , category  :: Category
    , date      :: Date
    , tags      :: [String]
    , isFavorite:: Bool
    , notes     :: String
    , paymentMethod :: String
    } deriving (Show, Read, Eq)
