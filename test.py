
def g(cont: Cont[int]) -> int:
    return 7 + 5

a = 10
f: Callable[[Cont[int]], int] = lambda y: 2 if a > 11 else 5 + y(a)
x = 7 + callcc(f)
# y = callcc(g)
print(x)


