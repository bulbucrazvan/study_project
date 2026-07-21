def tst() -> int:
    x = shift(tst3)
    return x + 10

def tst2(k1: DCont[int, int]) -> int:
    x = 20
    g: Callable[[DCont[int, int]], int] = lambda k2: tst4(k1, k2)
    x = x + shift(g)
    return x + 1

def tst3(k1: DCont[int, int]) -> int:
    x = tst2(k1)
    y = k1(5)
    return x + y + 10

def tst4(k1: DCont[int, int], k2: DCont[int, int]) -> int:
    x = k1(5)
    y = k2(10)
    f: Callable[[], int] = lambda : tst5(k2)
    z = reset(f)
    return x + y + z

def tst5(k2: DCont[int, int]) -> int:
    f: Callable[[DCont[int, int]], int] = lambda k:  5 + k(10)
    x = 5
    x = shift(f) + x
    x = x + k2(10)
    return x + 10

y = reset(tst)
print(y)