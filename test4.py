def tst() -> int:
    x = 10
    f: Callable[[DCont[int]], int] = lambda k: tst2(k)

    y = shift(f)
    x = x + y + 5
    # print(100)
    # print(x)
    # print(y)
    y = shift(f)
    x = x + y + 10
    # print(100)
    # print(x)
    # print(y)
    return x

def tst2(k: DCont[int]) -> int:
    x = 0
    y = k(1)
    x = x + y + 20
    # print(200)
    # print(x)
    # print(y)
    y = k(5)
    x = x + y + 30
    # print(300)
    # print(x)
    # print(y)
    return x

y = reset(tst)
print(y)