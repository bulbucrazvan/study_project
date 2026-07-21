def tst() -> int:
    x = 10
    f: Callable[[DCont[int, int]], int] = tst2
    y = shift(tst2)
    x = x + y + 5
    y = shift(tst3)
    x = x + y + 10
    return x

def tst2(k: DCont[int, int]) -> int:
    x = 0
    y = k(1)
    x = x + y + 20
    y = k(5)
    x = x + y + 30
    return x

def tst3(k: Callable[[int], int]) -> int:
    x = 0
    y = k(1)
    x = x + y + 20
    y = k(5)
    x = x + y + 30
    return x

y = reset(tst)
print(y)