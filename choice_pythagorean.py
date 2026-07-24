def flip_handler(k: DCont[int, int]) -> int:
    k(1)
    k(0)
    return fail()

def flip() -> int:
    return shift(flip_handler)

def fail() -> int:
    f: Callable[[DCont[int, int]], int] = lambda k: -1
    return shift(f)

def choice(n: int) -> int:
    if n < 1:
        return fail()
    fl = flip()
    if fl == 1:
        return choice(n - 1)
    return n

def pythagorean(max: int) -> list[int]:
    x = choice(max)
    y = choice(max)
    z = choice(max)
    if times(x, x) + times(y, y) == times(z, z):
        res = [x, y, z]
        return res
    return [fail()]

def times(a: int, b: int) -> int:
    i = 0
    res = 0
    while i < a:
        res = res + b
        i = i + 1
    return res

def reset_handler() -> None:
    r = pythagorean(19)
    print(r)
    return

reset(reset_handler)

