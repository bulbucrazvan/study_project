def tail(lst: list[int]) -> list[int]:
    res: list[int] = []
    i = 1
    while i < len(lst):
        res = res + [lst[i]]
        i = i + 1
    return res

def visit(lst: list[int]) -> list[int]:
    if len(lst) == 0:
        r: list[int] = []
        return r
    car = lst[0]
    cdr = tail(lst)
    f: Callable[[Callable[[list[int]], list[int]]], list[int]] = lambda k: [car] + k(visit(cdr))#helper(k, car, cdr)
    return shift(f)

def reverse(lst: list[int]) -> list[int]:
    f: Callable[[], list[int]] = lambda: visit(lst)
    return reset(f)

def mirror(lst: list[int]) -> list[int]:
    if len(lst) == 0:
        r: list[int] = []
        return r
    car = lst[0]
    cdr = tail(lst)
    f: Callable[[Callable[[list[int]], list[int]]], list[int]] = lambda k: [car] + k([car] + mirror(cdr))#mirror_helper(k, car, cdr)
    return shift(f)

def palindrome(lst: list[int]) -> list[int]:
    f: Callable[[], list[int]] = lambda: mirror(lst)
    return reset(f)

x: list[int] = [1, 2, 3, 4, 5]
print(x)
print(reverse(x))
print(palindrome(x))