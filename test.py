
def g(cont: Cont[int]) -> int:
    print(7)
    return 7 + cont(5)

def f(cont: Cont[int]) -> Cont[int]:
    print(5)
    return cont

y: Cont[int] = callcc(f)
print(6)
print(g(y))
