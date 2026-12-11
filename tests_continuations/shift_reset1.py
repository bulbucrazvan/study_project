def test() -> int:
    x = shift(test2)
    return x + 10

def test2(k1: Callable[[int], int]) -> int:
    return test3(k1) + k1(5) + 10

def test3(k1: Callable[[int], int]) -> int:
    x = 20
    g = lambda k2: test4(k1, k2)
    return x + shift(g) + 1

def test4(k1: Callable[[int], int], k2: Callable[[int], int]) -> int:
    return k1(5) + k2(10) + reset(lambda: test5(k2))

def test5(k2: Callable[[int], int]) -> int:
    f = lambda k:  5 + k(10)
    return shift(f) + k2(10)

y = reset(test)
print(y)

## k1(x) = 10 + x
## k2(x) = k1(5) + 10 + 20 + 1 + x = 15 + 31 + x = 46 + x
## k3(x) = k2(10) + x = 46 + 10 + x = 56 + x
# y = k1(5) + k2(10) + 5 + k3(10) = 15 + 56 + 5 + 66 = 142 