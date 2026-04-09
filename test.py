
def g(cont: tuple[Cont[int]]) -> int:
    return 7 + cont[0](5)

def f(cont: Cont[int]) -> Cont[int]:
    return cont

y = (callcc(f),)
print(g(y))
