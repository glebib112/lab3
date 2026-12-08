-- Завдання 1
updateAt :: Int -> a -> [a] -> [a]
updateAt i v xs
  | i < 0     = xs
  | otherwise = go i xs
  where
    go _ []     = []
    go 0 (_:ys) = v : ys
    go n (y:ys) = y : go (n - 1) ys

-- Завдання 4
data Person = Person { name :: String, age :: Int } deriving Show

incrementAge :: Person -> Person
incrementAge p = p { age = age p + 1 }

-- Завдання 6
removeAt :: Int -> [a] -> [a]
removeAt i xs
  | i < 0     = xs
  | otherwise = go i xs
  where
    go _ []     = []
    go 0 (_:ys) = ys
    go n (y:ys) = y : go (n - 1) ys

main :: IO ()
main = do
  print (updateAt 1 99 [10, 20, 30])
  print (updateAt 0 42 ([] :: [Int]))
  print (updateAt 5 7 [1, 2, 3])

  let p = Person "Anna" 25
  print (incrementAge p)
  print p

  print (removeAt 1 [10, 20, 30])
  print (removeAt 5 [1, 2, 3])
