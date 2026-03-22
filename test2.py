
def tst(cont: Cont[int]) -> int:
    a = 10
    f: Callable[[Cont[int]], int] = lambda y: 2 if a > 11 else 5 + y(a)
    x = 7 + callcc(f) + 5
    cont(1)
    print(x)
    return x


x = 3 + callcc(tst)
print(x)
