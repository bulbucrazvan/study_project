def test() -> int:
    x = 10
    y = shift(test2)
    x = x + y
    y = shift(test3)
    x = x + y + 7
    return x

def test2(k: Callable[[int], int]) -> int:
    return k(1) + k(5) + 50

def test3(k: Callable[[int], int]) -> int:
    return k(1) + k(5) + 50

y = reset(test)
print(y)