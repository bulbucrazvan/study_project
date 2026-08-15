# h: Callable[[int], int] = lambda k: k + 10
g = lambda k: 10 + k(5)
f = lambda: 1 + shift(g)

def h() -> int:
    return reset(lambda: f(-12))

def f(a: int) -> int:
    return 1 + shift(g) if a > 0 else a + shift(g)

def g(k: Callable[[int], int]) -> int:
    return 10 + k(5)

res = 5 + h()
print(res)
