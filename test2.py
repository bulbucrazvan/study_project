
def tst(cont: Cont[int]) -> int:
    a = 12
    f: Callable[[Cont[int]], int] = lambda y: y(a + 2) if a > 11 else 5 + cont(23) + y(a + 100) + 100 + cont(23)
    x = 7 + callcc(f) + 5
    print(x)
    cont(1)
    print(x)
    return x


x = 3 + callcc(tst)
print(x)

y = x + 567
f: Callable[[int], int] = lambda l: l + y
print(f(256))