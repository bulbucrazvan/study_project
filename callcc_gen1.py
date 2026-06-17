def gen_a(a: int, b: int) -> Generator[int, int]:
    c = yield 5
    a = 59 + b + c
    r = yield (a + 2)
    return r

def gen_b(a: int, b: bool) -> Generator[int, int]:
    gen_inner = gen_c()
    if b:
        i = 0
        while True:
            k = yield i
            print(k)
            i = i + a + gen_inner(0)
    else:
        r = yield -1
        return 20
    return 5

def gen_c() -> Generator[int, int]:
    i = 0
    while True:
        yield i
        i = i + 1
    return 0

m = gen_a(8, 21)
n = gen_b(5, True)
print(m(n(10)))
print(m(5))
print(m(n(9)))
print(n(9))
i = 0
while i < 500:
    print(n(i))
    i = i + 1