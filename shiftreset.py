def escape(f: Callable[[Callable[[int], int]], int]) -> int:
    g: Callable[[Cont[int]], int] = lambda k: f(lambda x: k(x))
    r = callcc(g)
    return r


def test(f: Callable[[int], int]) -> int:
    res = 6 + f(1)
    return res

x = escape(test)
print(x)