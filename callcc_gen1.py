def gen_a(a: int) -> Generator[int, bool]:
    while a > 0:
        a = a - 1
        yield True
    return False
    
def gen_b(gen_given: Generator[int, bool]) -> Generator[int, int]:
    gen_inner = gen_c()
    fst = 0
    snd = 1
    gen_inner((fst, snd))
    while True:
        curr = gen_inner((fst, snd))
        if not gen_given(0):
            return 0
        yield curr
        fst = snd
        snd = curr
    return 5

def gen_c() -> Generator[tuple[int, int], int]:
    tup = yield 0
    while True:
        tup = yield tup[0] + tup[1]
    return 0

limit = gen_a(30)
n = gen_b(limit)
i = 0
while i < 40:
    print(n(i))
    i = i + 1
print(5)