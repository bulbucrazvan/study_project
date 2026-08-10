# h: Callable[[int], int] = lambda k: k + 10
g = lambda k: 10 + k(5)
f = lambda: 1 + shift(g)

def g(k: Callable[[int], int]) -> int:
    return 10 + k(5)

def f() -> int:
    return 1 + shift(g)
res = reset(f)
print(res)
