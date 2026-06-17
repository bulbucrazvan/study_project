def tst() -> int:
    x = 10
    f: Callable[[DCont[int]], int] = lambda k: tst2(k)
    y = shift(f)
    x = x + y + 5
    y = shift(f)
    x = x + y + 10
    return x

def tst2(k: DCont[int]) -> int:
    x = 0
    y = k(1)
    x = x + y + 20
    y = k(5)
    x = x + y + 30
    return x

y = reset(tst)
print(y)