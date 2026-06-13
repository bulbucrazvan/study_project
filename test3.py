def tst() -> int:
    # f: Callable[[DCont[int]], int] = lambda k: tst2(k) + k(5) + 10
    print(100)
    x = shift(tst3)
    print(200)
    print(x)
    return x + 10

def tst2(k1: DCont[int]) -> int:
    x = 20
    print(300)
    print(x)
    g: Callable[[DCont[int]], int] = lambda k2: tst4(k1, k2)
    x = x + shift(g)
    print(400)
    print(x)
    return x + 1

def tst3(k1: DCont[int]) -> int:
    x = tst2(k1)
    print(500)
    print(x)
    y = k1(5)
    print(600)
    print(y)
    return x + y + 10

def tst4(k1: DCont[int], k2: DCont[int]) -> int:
    x = k1(5)
    print(700)
    print(x)
    y = k2(10)
    f: Callable[[], int] = lambda : tst5(k2)
    z = reset(f)
    print(800)
    print(y)
    print(z)
    return x + y + z

# def tst() -> int:
#     x = 10
#     f: Callable[[DCont[int]], int] = lambda k: tst2(k)

#     y = shift(f)
#     x = x + y + 5
#     # print(100)
#     # print(x)
#     # print(y)
#     y = shift(f)
#     x = x + y + 10
#     # print(100)
#     # print(x)
#     # print(y)
#     return x

# def tst2(k: DCont[int]) -> int:
#     x = 0
#     y = k(1)
#     x = x + y + 20
#     # print(200)
#     # print(x)
#     # print(y)
#     y = k(5)
#     x = x + y + 30
#     # print(300)
#     # print(x)
#     # print(y)
#     return x

def tst5(k2: DCont[int]) -> int:
    f: Callable[[DCont[int]], int] = lambda k:  5 + k(10)
    x = 5
    print(1000)
    x = shift(f) + x
    print(1001)
    x = x + k2(10)
    # print(100)
    return x + 10

y = reset(tst)
print(y)