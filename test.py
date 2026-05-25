def g(a: int, b: int) -> Generator[int, int]:
    c = yield 5
    a = 59 + b + c
    r = yield (a + 2)
    return r

def p(a: int, b: bool) -> Generator[int, int]:
    if b:
        i = 0
        while True:
            k = yield i
            print(k)
            i = i + a
    else:
        r = yield -1
        return 20
    return 5

def tst(a: int) -> Generator[int, int]:
    i = 0
    while i < 1000:
        yield i
        i = i + a
    return 0

m = g(8, 21)
n = p(5, True)
# n = tst(5)
print(m(n(10)))
print(m(5))
print(m(n(9)))
print(n(9))
i = 0
while i < 500:
    print(n(0))
    i = i + 1