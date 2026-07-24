def test() -> int:
    x = shift(test2)
    return x + 10

def test2(k1: DCont[int, int]) -> int:
    return test3(k1) + k1(5) + 10

def test3(k1: DCont[int, int]) -> int:
    x = 20
    g: Callable[[DCont[int, int]], int] = lambda k2: test4(k1, k2)
    return x + shift(g) + 1

def test4(k1: DCont[int, int], k2: DCont[int, int]) -> int:
    f: Callable[[], int] = lambda : test5(k2)
    return k1(5) + k2(10) + reset(f)

def test5(k2: DCont[int, int]) -> int:
    f: Callable[[DCont[int, int]], int] = lambda k:  5 + k(10)
    return shift(f) + k2(10)

y = reset(test)
print(y)