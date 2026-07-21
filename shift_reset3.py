def f_test(k1: DCont[int, int], k2: list[DCont[int, int]]) -> int:
    k2[0] = k1
    return 10 + k1(5)

def resfn() -> int:
    return 5


k: list[DCont[int, int]] = [0,]
f_shift: Callable[[DCont[int, int]], int] = lambda p: 5 + f_test(p, k)
f_reset: Callable[[], int] = lambda: 10 + resfn() + shift(f_shift)
y = reset(f_reset)
print(y)
z = k[0](5)
print(z)