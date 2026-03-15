# Haskell 数据类型演示

## 启动和使用

```bash
ghc -o data_types Main.hs
./data_types
```

或直接运行：

```bash
runhaskell Main.hs
```

## 代码说明

### Maybe 类型
```haskell
data Maybe a = Nothing | Just a
```
- 用于处理可能不存在的值
- `Just` 表示有值，`Nothing` 表示无值
- 避免空指针异常

### Either 类型
```haskell
data Either a b = Left a | Right b
```
- 用于处理错误
- `Left` 通常表示错误，`Right` 表示成功
- `Left "error message"` 或 `Right 42`

### Tuple 元组
```haskell
(1, "hello")
(1, 2, 3)
```
- 固定长度的异构集合
- `fst` 获取第一个元素，`snd` 获取第二个

### 自定义数据类型
```haskell
data Person = Person
    { name :: String
    , age  :: Int
    } deriving (Show)
```
- 使用 `data` 关键字定义
- 使用 `deriving` 自动派生 `Show`, `Eq` 等类型类

### 代数数据类型
```haskell
data Shape = Circle Double | Rectangle Double Double | Triangle Double Double Double
```
- 多个构造器，每个可以有不同的参数
- 用于建模不同的变体

## 简介

Haskell 拥有强大的类型系统，包括代数数据类型、类型类等特性，可以精确地建模数据。
