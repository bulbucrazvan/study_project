def f(g: Callable[[int], int]) -> int:
    x = 5 + g(5)
    return x

lam: Callable[[int], int] = lambda x: x + 2
res = f(lam)
print(res)
res = callcc(f)
print(res)