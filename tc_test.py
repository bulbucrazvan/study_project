def test(x: int, y: int) -> int:
    x = 5 + 10 + x
    return x + y if x > 10 else 5

x = 10
y = 5 + x + test(x, x + 10)
print(y)