def gen_a(m: tuple[int]) -> Generator[tuple[int], tuple[int]]:
    a = 5
    print(a + 24)
    b = yield (a,)
    m[0] = 3
    b[0] = m[0] + 500
    print(m[0])
    yield (10,)
    return m

tup = (1,)
a = gen_a(tup)
print(a(tup)[0])
b = a(tup)
print(b[0])

print(tup[0])
tup[0] = 15
print(a((1,))[0])
