def store_continuation(k1: Callable[[int], int], k2: list[Callable[[int], int]]) -> int:
    k2[0] = k1
    return k1(3) - 5

def call_stack_padding(n: int, f_shift: Callable[[Callable[[int], int]], int]) -> int:
    # if n == 0:
    #     return shift(f_shift)
    # return times(n, call_stack_padding(n - 1, f_shift))
    return shift(f_shift) if n == 0 else times(n, call_stack_padding(n - 1, f_shift))

def times(x: int, y: int) -> int:
    sum = 0
    while x > 0:
        sum = sum + y
        x = x - 1
    return sum


k: list[Callable[[int], int]] = [lambda k: 0]
f_shift = lambda p: 5 + store_continuation(p, k)
f_reset = lambda: call_stack_padding(5, f_shift) - 18
y = reset(f_reset)
print(y)
z = k[0](3)
print(z)