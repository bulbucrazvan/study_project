def print_list(l: list[int]):
    i = 0
    while i < len(l):
        print(l[i])
        i = i + 1
    return

def print_list_list(l: list[list[int]]):
    i = 0
    while i < len(l):
        print_list(l[i])
        i = i + 1
    return

def tail(lst: list[int]) -> list[int]:
    res: list[int] = []
    i = 1
    while i < len(lst):
        res = res + [lst[i]]
        i = i + 1
    return res

def prefix(lst: list[int]) -> list[list[int]]:
    f: Callable[[], list[list[int]]] = lambda: visit(lst)
    res = reset(f)
    return res

def helper1(k: Callable[[list[int]],], car: int, cdr: list[int]) -> list[list[int]]:
    a = [car]
    new_head = k(a)
    f: Callable[[], list[list[int]]] = helper2(k, a, cdr)
    new_tail = reset(f)
    res = [new_head] + new_tail
    return res

def helper2(k: Callable[[list[int]],], car: int, cdr: list[int]) -> list[list[int]]:
    tail = visit(rest)
    

def visit(lst: list[int]) -> list[list[int]]:
    if len(lst) == 0:
        res: list[list[int]] = []
        f: Callable[[DCont[None]], list[list[int]]] = lambda k: res
        r = shift(f)
        return r
    car = lst[0]
    cdr = tail(lst)
    f: Callable[[Callable[[list[int]], ]], list[list[int]]] = lambda k: helper1(k, car, cdr)
    res = shift(f)
    return res

x = [[1, 2, 3], [10, 9, 8]]
print_list_list(x)