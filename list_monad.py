def map(f: Callable[[int], list[int]], l: list[int]) -> list[list[int]]:
    res: list[list[int]] = []
    i = 0
    while i < len(l):
        x = f(l[i])
        res = res + [x]
        i = i + 1
    return res

def flatten(l: list[list[int]]) -> list[int]:
    res: list[int] = []
    i = 0 
    while i < len(l):
        res = res + l[i]
        i = i + 1
    return res

def eta(x: int) -> list[int]:
    return [x]

def extend(f: Callable[[int], list[int]], l: list[int]) -> list[int]:
    return flatten(map(f,l))

def reflect(meaning: list[int]) -> int:
    f: Callable[[Callable[[int], list[int]]], list[int]] = lambda k: extend(k, meaning)
    return shift(f)

def reify(thunk: Callable[[], int]) -> list[int]:
    f: Callable[[], list[int]] = lambda: eta(thunk())
    return reset(f)

def test_handler() -> int:
    x = reflect([1, 2, 3, 4, 5, 6, 7, 8])
    y = reflect([1, 2, 3, 4, 5, 6, 7, 8])
    z = reflect([1, 2, 3, 4, 5, 6, 7])
    r = x + y + z
    print([x, y, z])

    return r

sums = reify(test_handler)
print(sums)