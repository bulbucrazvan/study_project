def t(m: tuple[int]) -> Generator[tuple[int], int]:
    a = 5
    print(a + 24)
    b = yield a
    m[0] = 3
    b[0] = m[0] + 500
    print(m[0])
    yield 10
    return 3

d = (1,)
a = t(d)
# print(a((1,)))
print(a(d))
b = a(d)
print(b)

print(d[0])
print(a((1,)))
print(a((1,)))
print(a((1,)))