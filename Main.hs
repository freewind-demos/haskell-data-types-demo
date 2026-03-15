-- Haskell 数据类型演示
-- 展示 Maybe, Either, Tuple, 自定义类型等

import Data.Maybe (isJust, fromJust)
import Data.Either (isRight, fromRight)

-- 自定义数据类型
data Person = Person
    { name :: String
    , age  :: Int
    } deriving (Show)

-- 枚举类型
data Color = Red | Green | Blue | Yellow deriving (Show)

-- 代数数据类型
data Shape = Circle Double | Rectangle Double Double | Triangle Double Double Double
    deriving (Show)

-- 计算圆形面积
area :: Shape -> Double
area (Circle r) = pi * r * r
area (Rectangle w h) = w * h
area (Triangle a b c) = sqrt (s * (s - a) * (s - b) * (s - c))
  where
    s = (a + b + c) / 2

main :: IO ()
main = do
    -- Maybe 类型 - 处理可能不存在的值
    putStrLn "=== Maybe 类型 ==="
    let maybeValue :: Maybe Int
        maybeValue = Just 42
        nothingValue :: Maybe Int
        nothingValue = Nothing

    putStrLn $ "Just 42: " ++ show maybeValue
    putStrLn $ "Nothing: " ++ show nothingValue
    putStrLn $ "isJust Just 42: " ++ show (isJust maybeValue)
    putStrLn $ "isJust Nothing: " ++ show (isJust nothingValue)

    -- 使用 fromMaybe 提供默认值
    let value = fromMaybe 0 nothingValue
    putStrLn $ "fromMaybe 0 Nothing: " ++ show value

    -- Either 类型 - 处理错误
    putStrLn "\n=== Either 类型 ==="
    let success :: Either String Int
        success = Right 42
        failure :: Either String Int
        failure = Left "Error message"

    putStrLn $ "Right 42: " ++ show success
    putStrLn $ "Left 'Error message': " ++ show failure
    putStrLn $ "isRight Right 42: " ++ show (isRight success)
    putStrLn $ "isRight Left 'Error': " ++ show (isRight failure)

    -- Tuple 元组
    putStrLn "\n=== Tuple 元组 ==="
    let pair = (1, "hello")
        triple = (1, 2, 3)
    putStrLn $ "(1, \"hello\"): " ++ show pair
    putStrLn $ "fst (1, \"hello\"): " ++ show (fst pair)
    putStrLn $ "snd (1, \"hello\"): " ++ show (snd pair)
    putStrLn $ "swap (1, \"hello\"): " ++ show (swap pair)

    -- 使用模式匹配解构元组
    let (a, b, c) = triple
    putStrLn $ "解构 (1,2,3): a=" ++ show a ++ ", b=" ++ show b ++ ", c=" ++ show c

    -- 自定义类型
    putStrLn "\n=== 自定义类型 ==="
    let person = Person "Alice" 30
    putStrLn $ "Person: " ++ show person
    putStrLn $ "name: " ++ name person
    putStrLn $ "age: " ++ show (age person)

    -- 枚举类型
    putStrLn "\n=== 枚举类型 ==="
    let color = Red
    putStrLn $ "Color: " ++ show color

    -- 代数数据类型
    putStrLn "\n=== 代数数据类型 ==="
    let circle = Circle 5.0
        rectangle = Rectangle 4.0 6.0
        triangle = Triangle 3.0 4.0 5.0
    putStrLn $ "Circle 5.0 面积: " ++ show (area circle)
    putStrLn $ "Rectangle 4.0x6.0 面积: " ++ show (area rectangle)
    putStrLn $ "Triangle 3x4x5 面积: " ++ show (area triangle)

    putStrLn "\n数据类型演示完成!"

-- 辅助函数
swap :: (a, b) -> (b, a)
swap (a, b) = (b, a)

fromMaybe :: a -> Maybe a -> a
fromMaybe _ (Just x) = x
fromMaybe d Nothing = d
