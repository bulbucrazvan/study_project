def f(x: Callable[[int], int]) -> int:
    return 10 + x(10)

def fkk(k1: DCont[int], k2: tuple[DCont[int]]) -> int:
    print(20)
    print(k1)
    k2[0] = k1
    return 10 + k1(5)

def resfn() -> int:
    print(500)
    return 0

def shift2(f: Callable[[DCont[int]], int]) -> int:
    x = 0
    res = f(x)
    return res

k: tuple[DCont[int]] = (0,)
fk: Callable[[DCont[int]], int] = lambda p: 5 + fkk(p, k)
fr: Callable[[], int] = lambda: 10 + resfn() + shift(fk)
y = reset(fr)
print(y)
print(k[0])
z = k[0](5)
print(z)