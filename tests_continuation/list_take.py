def tail(lst: list[int]) -> list[int]:
    res: list[int] = []
    i = 1
    while i < len(lst):
        res = res + [lst[i]]
        i = i + 1
    return res

def flatten(l: list[list[int]]) -> list[int]:
    res: list[int] = []
    i = 0 
    while i < len(l):
        res = res + l[i]
        i = i + 1
    return res

def loop(l: list[int], n: int) -> list[int]:
    if len(l) == 0:
        res: list[int] = []
        return res
    first = l[0]
    rest = tail(l)
    if n == 0:
        f: Callable[[Callable[[list[int]], list[int]]], list[int]] = lambda k: [first] + k(rest)
        return shift(f)
    return [first] + loop(rest, n-1)

def take(l: list[int], n: int) -> list[int]:
    f: Callable[[], list[int]] = lambda: loop(l, n)
    return reset(f)

x = [0, 1, 2, 3, 4]
y = take(x, 3)
print(y)


        