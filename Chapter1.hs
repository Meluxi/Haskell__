import Data.List (sortBy)
import Data.Ord (comparing)

-- HC1T1 - Function Composition
double :: Int -> Int
double x = x * 2

increment :: Int -> Int
increment x = x + 1

doubleThenIncrement :: Int -> Int
doubleThenIncrement = increment . double

-- HC1T2 - Pure Function Example
circleArea :: Floating a => a -> a
circleArea r = pi * r * r

-- HC1T3 - Checking if a Number is Greater than 18
greaterThan18 :: Int -> Bool
greaterThan18 x = x > 18

-- HC1T4 - Composing Functions to Process Player Data
extractPlayers :: [(String, Int)] -> [String]
extractPlayers players = map fst players

sortByScore :: [(String, Int)] -> [(String, Int)]
sortByScore = sortBy (flip (comparing snd))

topThree :: [(String, Int)] -> [(String, Int)]
topThree = take 3

getTopThreePlayers :: [(String, Int)] -> [String]
getTopThreePlayers = extractPlayers . topThree . sortByScore

-- HC1T5 - Laziness in Haskell
infiniteNumbers :: [Int]
infiniteNumbers = [1..]

firstN :: Int -> [Int]
firstN n = take n infiniteNumbers

-- HC1T6 - Using Type Signatures
addNumbers :: Int -> Int -> Int
addNumbers x y = x + y

-- HC1T7 - Fahrenheit to Celsius
fToC :: Floating a => a -> a
fToC f = (f - 32) * 5 / 9

-- HC1T8 - Higher-Order Function
applyTwice :: (a -> a) -> a -> a
applyTwice f x = f (f x)

-- Main function to demonstrate all tasks
main :: IO ()
main = do
    putStrLn "HC1T1 - doubleThenIncrement of 3:"
    print (doubleThenIncrement 3)  -- Should print 7

    putStrLn "\nHC1T2 - Area of circle with radius 5:"
    print (circleArea 5)  -- Should print approx 78.54

    putStrLn "\nHC1T3 - Is 20 greater than 18?"
    print (greaterThan18 20)  -- Should print True

    putStrLn "\nHC1T4 - Top 3 players by score:"
    let players = [("Alice", 50), ("Bob", 70), ("Charlie", 65), ("Diana", 80)]
    print (getTopThreePlayers players)  -- Should print ["Diana", "Bob", "Charlie"]

    putStrLn "\nHC1T5 - First 10 numbers from infinite list:"
    print (firstN 10)  -- Should print [1..10]

    putStrLn "\nHC1T6 - Sum of 7 and 8:"
    print (addNumbers 7 8)  -- Should print 15

    putStrLn "\nHC1T7 - Convert 98.6 Fahrenheit to Celsius:"
    print (fToC 98.6)  -- Should print approx 37.0

    putStrLn "\nHC1T8 - Applying (\\x -> x + 1) twice to 5:"
    print (applyTwice (\x -> x + 1) 5)  -- Should print 7
