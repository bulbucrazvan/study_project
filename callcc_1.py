# def f(g: Callable[[int], int]) -> int:
#     x = 5 + g(5)
#     return x
f = lambda k: 5 + k(5)
lam: Callable[[int], int] = lambda x: x + 5
print(f(lam))
r = callcc(f)
print(r)