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

# k1(x) = 10 + x + shift(test3) + 7
# k1(1)(I) + k1(5)(II) + 50
# (I): 10 + 1 + 7 + shift(k2. k2(1) + k2(5) + 50) -> k2(x) = 18 + x
# (I): k2(1) + k2(5) + 50 = 19 + 23 + 50 = 92
# (II): 10 + 5 + 7 + shift(k2. k2(1) + k2(5) + 50) -> k2(x) = 22 + x
# (II): k2(1) + k2(5) + 50 = 23 + 27 + 50 = 100
# (I) + (II) + 50 = 92 + 100 + 50 = 242  