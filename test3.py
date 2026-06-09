# def tst() -> int:
#     f: Callable[[DCont[int]], int] = lambda k: tst2(k) + k(5) + 10
#     print(100)
#     x = shift(f)
#     return x + 10

# def tst2(k1: DCont[int]) -> int:
#     x = 20
#     print(200)
#     g: Callable[[DCont[int]], int] = lambda k2: k1(5) + k2(10)
#     x = x + shift(g)
#     return x + 1

def tst() -> int:
    x = 10
    f: Callable[[DCont[int]], int] = lambda k: k(1) + k(5) + 10

    x = x + shift(f)
    print(100)
    # x = 2 + shift(f)
    return x


# def tst() -> int:
#     f: Callable[[DCont[int]], int] = lambda k:  5 + k(10)
#     x = 5
#     x = shift(f) + x
#     # print(100)
#     return x + 10

y = reset(tst) + 10
print(y)