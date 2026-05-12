f: Callable[[Cont[int]], int] = lambda k: k(5)
x = 1 + callcc(f)
print(x)
