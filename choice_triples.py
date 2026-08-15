def flip_handler(k: Callable[[int], int]) -> int:
    k(1)
    k(0)
    return fail()

def flip() -> int:
    return shift(flip_handler)

def fail() -> int:
    f: Callable[[Callable[[int], int]], int] = lambda k: -1
    return shift(f)

def choice(n: int) -> int:
    if n < 1:
        return fail()
    fl = flip()
    if fl == 1:
        return choice(n - 1)
    return n

def triple(n: int, s: int) -> list[int]:
    i = choice(n)
    j = choice(i - 1)
    k = choice(j - 1)
    if i + j + k == s:
        lst = [i, j, k]
        return lst
    lst = [fail()]
    return lst

def reset_handler() -> int:
    r = triple(9, 15)
    print(r)
    return 0

reset(reset_handler)
