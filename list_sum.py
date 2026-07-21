def tail(lst: list[int]) -> list[int]:
    res: list[int] = []
    i = 1
    while i < len(lst):
        res = res + [lst[i]]
        i = i + 1
    return res


def times0(lst: list[int]) -> int:
    if len(lst) == 0:
        return 0
    cdr = tail(lst)
    car = lst[0]
    if car == 0:
        f: Callable[[Callable[[int], int]], int] = lambda k: 0
        return shift(f)
    return car + times0(cdr)

def times(lst: list[int]) -> int:
    f: Callable[[], int] = lambda: times0(lst)
    return reset(f)

print(times([1, 2, 3, 4, 0, 5]))
print(times([1, 2, 3, 4, 5, 6]))