
def g(cont: Cont[int]) -> int:
    return 7 + cont(5)

def f(cont: Cont[int]) -> Cont[int]:
    return cont

y = callcc(f)
print(g(y))
