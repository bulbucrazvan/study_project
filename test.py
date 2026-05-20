def g(a: int, b: int) -> Generator[int, int]:
    c = yield 5
    a = 59 + b + c
    r = yield (a + 2)
    return r

def p(a: int, b: bool) -> Generator[int, int]:
    if b:
        i = 0
        while True:
            yield i
            i = i + a
    else:
        r = yield -1
        return 20
    return 5

m = g(8, 21)
n = p(5, True)
# print(m(n(10)))
print(m(5))
print(m(n(9)))
print(n(9))
i = 0
while i < 10:
    print(n(0))
    i = i + 1